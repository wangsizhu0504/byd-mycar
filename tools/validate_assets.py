#!/usr/bin/env python3
"""Validate a Song PLUS EV v2 profile against its geometry and texture assets."""

from __future__ import annotations

import argparse
import json
import math
import struct
from pathlib import Path
from typing import Any

INDEX_FORMATS = {5121: ("B", 1), 5123: ("H", 2), 5125: ("I", 4)}
UV_SIZES = {5121: 2, 5122: 4, 5123: 4, 5126: 8}


def validate(profile_path: Path, geometry_path: Path | None = None) -> dict[str, Any]:
    profile = json.loads(profile_path.read_text(encoding="utf-8"))
    geometry_path = geometry_path or profile_path.with_name("geometry.bin")
    geometry = geometry_path.read_bytes()
    meshes = profile["meshes"]
    maps = int(profile["maps"])
    if profile.get("version") != 2:
        raise ValueError(f"expected profile version 2, got {profile.get('version')!r}")
    if not meshes:
        raise ValueError("profile contains no meshes")
    if maps <= 0:
        raise ValueError("maps must be positive")

    vertex_starts = sorted({int(mesh["pos"]) for mesh in meshes})
    bounds_min = [math.inf, math.inf, math.inf]
    bounds_max = [-math.inf, -math.inf, -math.inf]
    raw_min = [math.inf, math.inf, math.inf]
    raw_max = [-math.inf, -math.inf, -math.inf]
    total_indices = 0
    total_motion_slices = 0
    view = memoryview(geometry)

    for mesh_index, mesh in enumerate(meshes):
        name = mesh.get("name", f"mesh[{mesh_index}]")
        kind = int(mesh["type"])
        if kind not in INDEX_FORMATS:
            raise ValueError(f"{name}: unsupported index type {kind}")
        fmt, index_width = INDEX_FORMATS[kind]
        first, count, compact = int(mesh["first"]), int(mesh["count"]), int(mesh["compact"])
        stride, position = int(mesh["stride"]), int(mesh["pos"])
        normal, uv, uv_type = int(mesh["norm"]), int(mesh["uv"]), int(mesh["uvType"])
        tex = int(mesh["tex"])
        if first < 0 or count < 0 or compact < 0 or compact > count:
            raise ValueError(f"{name}: invalid index range/count")
        if first % index_width:
            raise ValueError(f"{name}: unaligned index offset")
        if stride <= 0 or position < 0:
            raise ValueError(f"{name}: invalid vertex layout")
        if tex != -1 and not 0 <= tex < maps:
            raise ValueError(f"{name}: texture/map index {tex} outside -1 or [0,{maps})")
        if uv_type not in UV_SIZES and uv_type != 0:
            raise ValueError(f"{name}: unsupported UV type {uv_type}")
        if normal - position < 0 or normal - position + 3 > stride:
            raise ValueError(f"{name}: normal attribute exceeds vertex stride")
        if uv_type and (uv - position < 0 or uv - position + UV_SIZES[uv_type] > stride):
            raise ValueError(f"{name}: UV attribute exceeds vertex stride")

        index_count = count + (compact if compact != count else 0)
        end = first + index_count * index_width
        if end > len(geometry):
            raise ValueError(f"{name}: index range [{first},{end}) exceeds geometry ({len(geometry)} bytes)")
        block_end = next((start for start in vertex_starts if start > position), len(geometry))
        if block_end < position or position + 12 > block_end:
            raise ValueError(f"{name}: position block is outside geometry")
        vertex_count = (block_end - position) // stride
        if vertex_count <= 0:
            raise ValueError(f"{name}: empty vertex block")

        if index_count:
            indices = struct.unpack_from(f"<{index_count}{fmt}", view, first)
            max_index = max(indices)
            min_index = min(indices)
            if min_index < 0 or max_index >= vertex_count:
                raise ValueError(f"{name}: index [{min_index},{max_index}] exceeds vertex count {vertex_count}")
            for index in set(indices):
                vertex = position + index * stride
                if vertex + 12 > block_end or vertex + (normal - position) + 3 > block_end:
                    raise ValueError(f"{name}: vertex {index} position/normal read exceeds geometry")
                if uv_type and vertex + (uv - position) + UV_SIZES[uv_type] > block_end:
                    raise ValueError(f"{name}: vertex {index} UV read exceeds geometry")
                x, y, z = struct.unpack_from("<3f", view, vertex)
                offset = mesh["offset"]
                # car.vert performs vec3(position.z,position.y,-position.x)+offset.
                for axis, value in enumerate((z + float(offset[0]), y + float(offset[1]), -x + float(offset[2]))):
                    if not math.isfinite(value):
                        raise ValueError(f"{name}: non-finite position at vertex {index}")
                    bounds_min[axis] = min(bounds_min[axis], value)
                    bounds_max[axis] = max(bounds_max[axis], value)
                for axis, value in enumerate((x, y, z)):
                    raw_min[axis] = min(raw_min[axis], value)
                    raw_max[axis] = max(raw_max[axis], value)
        total_indices += count

    slices_by_mesh: dict[int, list[tuple[int, int]]] = {}
    for motion in profile.get("motions", []):
        for slice_ in motion["slices"]:
            mesh_index, start, count = int(slice_["mesh"]), int(slice_["start"]), int(slice_["count"])
            if not 0 <= mesh_index < len(meshes):
                raise ValueError(f"{motion['key']}: mesh index {mesh_index} out of range")
            if start < 0 or count <= 0 or start + count > int(meshes[mesh_index]["count"]):
                raise ValueError(f"{motion['key']}: slice [{start},{start + count}) exceeds mesh {mesh_index}")
            slices_by_mesh.setdefault(mesh_index, []).append((start, count))
            total_motion_slices += 1
    for mesh_index, slices in slices_by_mesh.items():
        previous_end = 0
        for start, count in sorted(slices):
            if start < previous_end:
                raise ValueError(f"mesh {mesh_index}: overlapping motion slices")
            previous_end = start + count

    map_files = [profile_path.parent / f"map{i}.png" for i in range(maps)]
    for path in map_files:
        if not path.is_file():
            raise ValueError(f"missing map asset: {path.name}")
        if path.read_bytes()[:8] != b"\x89PNG\r\n\x1a\n":
            raise ValueError(f"invalid PNG signature: {path.name}")

    return {
        "profile": profile_path,
        "geometry_bytes": len(geometry),
        "mesh_count": len(meshes),
        "map_count": maps,
        "motion_count": len(profile.get("motions", [])),
        "motion_slice_count": total_motion_slices,
        "index_count": total_indices,
        "bounds_min": bounds_min,
        "bounds_max": bounds_max,
        "raw_bounds_min": raw_min,
        "raw_bounds_max": raw_max,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("profile", type=Path, help="path to profile.json")
    parser.add_argument("--geometry", type=Path, help="override geometry.bin path")
    args = parser.parse_args()
    result = validate(args.profile, args.geometry)
    print(f"profile={result['profile']}")
    print(f"geometry_bytes={result['geometry_bytes']}")
    print(f"meshes={result['mesh_count']} maps={result['map_count']} motions={result['motion_count']} slices={result['motion_slice_count']}")
    print(f"indices={result['index_count']}")
    print("bounds_min=" + ",".join(f"{v:.6f}" for v in result["bounds_min"]))
    print("bounds_max=" + ",".join(f"{v:.6f}" for v in result["bounds_max"]))
    print("bounds_space=car.vert neutral world (z,y,-x)+offset; units=metres")
    print("VALIDATION=PASS")


if __name__ == "__main__":
    main()
