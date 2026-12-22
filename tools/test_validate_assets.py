import json
import struct
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from validate_assets import validate


def fixture(root: Path) -> tuple[Path, Path]:
    root.mkdir(parents=True, exist_ok=True)
    profile_path = root / "profile.json"
    geometry_path = root / "geometry.bin"
    # Three uint16 indices followed by three interleaved (position + padding) vertices.
    data = bytearray(struct.pack("<3H", 0, 1, 2))
    for x, y, z in ((0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (0.0, 1.0, 0.0)):
        data += struct.pack("<3f3b", x, y, z, 0, 0, 127) + b"\0"
    geometry_path.write_bytes(data)
    (root / "map0.png").write_bytes(b"\x89PNG\r\n\x1a\n")
    profile = {
        "id": "fixture", "version": 2, "maps": 1, "motions": [],
        "meshes": [{"name": "mesh", "type": 5123, "first": 0, "count": 3,
                    "compact": 3, "stride": 16, "pos": 6, "norm": 18,
                    "uv": 6, "uvType": 0, "tex": 0, "offset": [0, 0, 0]}],
    }
    profile_path.write_text(json.dumps(profile), encoding="utf-8")
    return profile_path, geometry_path


class ValidateAssetsTests(unittest.TestCase):
    def test_valid_geometry_and_map(self):
        with tempfile.TemporaryDirectory() as tmp:
            profile, geometry = fixture(Path(tmp))
            self.assertEqual(validate(profile, geometry)["mesh_count"], 1)

    def test_rejects_vertex_index_outside_mesh_block(self):
        with tempfile.TemporaryDirectory() as tmp:
            profile, geometry = fixture(Path(tmp))
            data = bytearray(geometry.read_bytes())
            struct.pack_into("<H", data, 2, 3)
            geometry.write_bytes(data)
            with self.assertRaisesRegex(ValueError, "exceeds vertex count"):
                validate(profile, geometry)

    def test_rejects_map_index_out_of_range(self):
        with tempfile.TemporaryDirectory() as tmp:
            profile, geometry = fixture(Path(tmp))
            doc = json.loads(profile.read_text())
            doc["meshes"][0]["tex"] = 1
            profile.write_text(json.dumps(doc), encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "texture/map index"):
                validate(profile, geometry)

    def test_rejects_motion_slice_out_of_range(self):
        with tempfile.TemporaryDirectory() as tmp:
            profile, geometry = fixture(Path(tmp))
            doc = json.loads(profile.read_text())
            doc["motions"] = [{"key": "door", "slices": [{"mesh": 0, "start": 2, "count": 2}]}]
            profile.write_text(json.dumps(doc), encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "exceeds mesh"):
                validate(profile, geometry)


if __name__ == "__main__":
    unittest.main()
