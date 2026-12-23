#!/usr/bin/env python3
"""Static release verification for the rebuilt com.kriszu APK."""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
from sync_version import load_version



def sdk_root() -> Path:
    for value in (os.environ.get("ANDROID_HOME"), os.environ.get("ANDROID_SDK_ROOT"),
                  str(Path.home() / "Library" / "Android" / "sdk"), str(Path.home() / "Android" / "Sdk")):
        if value and (Path(value) / "platforms").is_dir():
            return Path(value)
    raise SystemExit("Android SDK not found")


def build_tools(sdk: Path) -> Path:
    versions = [p for p in (sdk / "build-tools").iterdir() if (p / "aapt").is_file() and (p / "apksigner").is_file()]
    return sorted(versions, key=lambda p: [int(x) if x.isdigit() else x for x in p.name.replace("-", ".").split(".")])[-1]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("apk", type=Path)
    parser.add_argument("--json", type=Path, help="write verification summary JSON")
    args = parser.parse_args()
    apk = args.apk.resolve()
    tools = build_tools(sdk_root())
    try:
        apk_label = str(apk.relative_to(ROOT))
    except ValueError:
        apk_label = apk.name
    checks: dict[str, object] = {"apk": apk_label}
    raw = apk.read_bytes()
    checks["size_bytes"] = len(raw)
    checks["sha256"] = hashlib.sha256(raw).hexdigest()

    badging = subprocess.check_output([str(tools / "aapt"), "dump", "badging", str(apk)], text=True)
    pkg = re.search(r"package: name='([^']+)'", badging)
    label = re.search(r"application-label:'([^']*)'", badging)
    version_code = re.search(r"versionCode='(\d+)'", badging)
    version_name = re.search(r"versionName='([^']+)'", badging)
    checks["package"] = pkg.group(1) if pkg else None
    checks["label"] = label.group(1) if label else None
    checks["version_name"] = version_name.group(1) if version_name else None
    checks["version_code"] = int(version_code.group(1)) if version_code else None
    assert checks["package"] == "com.kriszu", checks["package"]
    assert checks["label"] == "小迪桌面", checks["label"]
    expected_name, expected_code = load_version()
    assert checks["version_name"] == expected_name, (checks["version_name"], expected_name)
    assert checks["version_code"] == expected_code, (checks["version_code"], expected_code)

    aligned = subprocess.run([str(tools / "zipalign"), "-c", "-P", "16", "4", str(apk)], text=True,
                             capture_output=True)
    assert aligned.returncode == 0, aligned.stdout + aligned.stderr
    checks["zipalign"] = "pass"

    sig = subprocess.run([str(tools / "apksigner"), "verify", "--verbose", "--print-certs", str(apk)],
                         text=True, capture_output=True)
    assert sig.returncode == 0, sig.stdout + sig.stderr
    out = sig.stdout + sig.stderr
    assert "Verified using v2 scheme (APK Signature Scheme v2): true" in out
    assert "Verified using v3 scheme (APK Signature Scheme v3): true" in out
    cert = re.search(r"Signer #1 certificate SHA-256 digest: ([0-9a-f]+)", out)
    checks["signature_v2_v3"] = "pass"
    checks["certificate_sha256"] = cert.group(1) if cert else None

    with zipfile.ZipFile(apk) as archive:
        names = archive.namelist()
        dex_names = [n for n in names if n.endswith(".dex")]
        assets = sorted(n for n in names if n.startswith("assets/"))
        assert dex_names == ["classes.dex"], dex_names
        assert "assets/support.png" not in names
        assert len(assets) == 45, len(assets)
        assert "assets/songplusev2023/profile.json" in names
        assert "assets/songplusev2023/geometry.bin" in names
        dex = archive.read("classes.dex")
        forbidden = ["作者：vino", "支持作者", "官网：https://car.vinoz.tech", "VinoScape 仅供", "car.vinoz.tech", "support.png"]
        for text in forbidden:
            assert text.encode("utf-8") not in dex, f"forbidden string remains in dex: {text}"
        for required in ["壁纸与桌面", "设为动态壁纸", "帧率策略", "雨雪粒子", "Dock 排序",
                         "自定义车漆", "项目主页：byd-mycar", "小迪桌面 · v" + expected_name, "com.kriszu",
                         "胎压标注", "显示桌面组件", "剩余续航", "可用续航", "总续航", "READY"]:
            assert required.encode("utf-8") in dex, f"expected semantic patch missing: {required}"
        checks["asset_count"] = len(assets)
        checks["author_ui_removed"] = True
        checks["dex_count"] = len(dex_names)
        asset_hashes = {n: hashlib.sha256(archive.read(n)).hexdigest() for n in assets}

    manifest = ROOT / "verification" / "asset-hashes.sha256"
    if manifest.is_file():
        expected = {}
        for line in manifest.read_text(encoding="utf-8").splitlines():
            if not line.strip():
                continue
            digest, name = line.split(None, 1)
            expected[name.strip()] = digest
        assert set(expected) == set(asset_hashes), "asset set differs from verification/asset-hashes.sha256"
        assert all(expected[n] == asset_hashes[n] for n in expected), "asset bytes changed"
        checks["retained_assets_match_manifest"] = True

    print(json.dumps(checks, ensure_ascii=False, indent=2))
    if args.json:
        args.json.parent.mkdir(parents=True, exist_ok=True)
        args.json.write_text(json.dumps(checks, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
