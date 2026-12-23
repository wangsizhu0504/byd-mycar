#!/usr/bin/env python3
"""Fail-fast repository hygiene checks for CI and local pre-commit use."""
from __future__ import annotations

import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
from sync_version import load_version


def git_lines(*args: str) -> list[str]:
    out = subprocess.check_output(["git", "-C", str(ROOT), *args], text=True)
    return [line for line in out.splitlines() if line.strip()]


def main() -> int:
    name, code = load_version()
    tracked = git_lines("ls-files")
    forbidden_prefixes = ("release/", "reference-source/", "maintained/generated/", "signing/", "build/", "dist/")
    forbidden_names = {"verification/release-check.json", "keystore.properties"}
    bad: list[str] = []
    for path in tracked:
        if path.startswith(forbidden_prefixes) or path in forbidden_names:
            bad.append(path)
        elif path.endswith((".apk", ".aab", ".idsig", ".jks", ".keystore")):
            bad.append(path)
    if bad:
        raise SystemExit("tracked build/release/generated/secret artifacts:\n  " + "\n  ".join(sorted(set(bad))))

    yml = (ROOT / "apktool-source" / "apktool.yml").read_text(encoding="utf-8")
    if f"versionName: {name}" not in yml or f"versionCode: {code}" not in yml:
        raise SystemExit("apktool.yml is out of sync with version.properties; run tools/sync_version.py")
    manifest = (ROOT / "apktool-source" / "AndroidManifest.xml").read_text(encoding="utf-8")
    if f'android:versionName="{name}"' not in manifest or f'android:versionCode="{code}"' not in manifest:
        raise SystemExit("AndroidManifest.xml is out of sync with version.properties; run tools/sync_version.py")
    api = (ROOT / "apktool-source" / "smali" / "com" / "vino" / "car3dwall" / "DriveApi.smali").read_text(encoding="utf-8")
    if f'.field static final VERSION:Ljava/lang/String; = "{name}"' not in api:
        raise SystemExit("DriveApi.smali VERSION is out of sync; run tools/sync_version.py")
    if f'.field static final BUILD:I = 0x{code:X}' not in api:
        raise SystemExit("DriveApi.smali BUILD is out of sync; run tools/sync_version.py")

    manifest_assets = ROOT / "verification" / "asset-hashes.sha256"
    if not manifest_assets.is_file() or len(manifest_assets.read_text(encoding="utf-8").splitlines()) != 45:
        raise SystemExit("verification/asset-hashes.sha256 must list exactly 45 retained assets")
    for required in ["README.md", "CHANGELOG.md", "CONTRIBUTING.md", "version.properties",
                     "docs/ARCHITECTURE.md", "docs/DEVELOPMENT.md", "docs/RELEASE.md", "tools/sync_version.py"]:
        if not (ROOT / required).is_file():
            raise SystemExit(f"missing required project file: {required}")
    print(f"CI_HYGIENE=PASS (version {name}/{code}, {len(tracked)} tracked files)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
