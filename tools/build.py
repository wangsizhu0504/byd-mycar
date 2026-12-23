#!/usr/bin/env python3
"""Reproducible Apktool + Java-override build for com.kriszu / 小迪桌面."""
from __future__ import annotations

import argparse
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
from sync_version import load_version

VERSION_NAME, VERSION_CODE = load_version()
APK_NAME = f"kriszu-{VERSION_NAME}.apk"


def sdk_root() -> Path:
    for value in (os.environ.get("ANDROID_HOME"), os.environ.get("ANDROID_SDK_ROOT"),
                  str(Path.home() / "Library" / "Android" / "sdk"), str(Path.home() / "Android" / "Sdk")):
        if value and (Path(value) / "platforms").is_dir():
            return Path(value)
    raise SystemExit("Android SDK not found")


def tools_dir(sdk: Path) -> Path:
    versions = [p for p in (sdk / "build-tools").iterdir() if (p / "zipalign").is_file() and (p / "apksigner").is_file()]
    if not versions:
        raise SystemExit("build-tools with zipalign/apksigner not found")
    return sorted(versions, key=lambda p: [int(x) if x.isdigit() else x for x in p.name.replace("-", ".").split(".")])[-1]


def load_signing() -> dict[str, str] | None:
    env = {k: os.environ[k] for k in ("KEYSTORE_FILE", "KEYSTORE_PASSWORD", "KEY_ALIAS", "KEY_PASSWORD") if os.environ.get(k)}
    if env:
        if not {"KEYSTORE_FILE", "KEYSTORE_PASSWORD", "KEY_ALIAS"}.issubset(env):
            raise SystemExit("Set KEYSTORE_FILE, KEYSTORE_PASSWORD and KEY_ALIAS for signing")
        env.setdefault("KEY_PASSWORD", env["KEYSTORE_PASSWORD"])
        return env
    props = ROOT / "signing" / "keystore.properties"
    if not props.is_file():
        return None
    values: dict[str, str] = {}
    for line in props.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        values[key.strip()] = value.strip()
    required = {"storeFile", "storePassword", "keyAlias"}
    if not required.issubset(values):
        raise SystemExit("signing/keystore.properties is missing storeFile/storePassword/keyAlias")
    values.setdefault("keyPassword", values["storePassword"])
    return values


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--skip-sync", action="store_true", help="use current smali without recompiling maintained Java")
    parser.add_argument("--unsigned", action="store_true", help="skip signing even if a keystore is configured")
    parser.add_argument("--out", type=Path, default=ROOT / "release" / APK_NAME)
    args = parser.parse_args()
    sdk = sdk_root()
    tools = tools_dir(sdk)
    subprocess.run([sys.executable, str(ROOT / "tools" / "sync_version.py")], check=True)
    if not args.skip_sync:
        subprocess.run([sys.executable, str(ROOT / "tools" / "sync_java_overrides.py")], check=True)
    build = ROOT / "build" / "apk"
    build.mkdir(parents=True, exist_ok=True)
    unsigned = build / "kriszu-unsigned.apk"
    aligned = build / "kriszu-aligned.apk"
    subprocess.run(["apktool", "b", str(ROOT / "apktool-source"), "-o", str(unsigned)], check=True)
    subprocess.run([str(tools / "zipalign"), "-f", "-p", "4", str(unsigned), str(aligned)], check=True)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    signing = None if args.unsigned else load_signing()
    if signing is None:
        out = args.out.with_name(args.out.stem + "-unsigned.apk") if args.unsigned else args.out
        shutil.copyfile(aligned, out)
        print(f"Built unsigned APK: {out}")
        return 0
    ks = signing.get("KEYSTORE_FILE") or signing["storeFile"]
    ks_path = Path(ks)
    if not ks_path.is_absolute():
        ks_path = ROOT / ks_path
    alias = signing.get("KEY_ALIAS") or signing["keyAlias"]
    pw = signing.get("KEYSTORE_PASSWORD") or signing["storePassword"]
    keypw = signing.get("KEY_PASSWORD") or signing["keyPassword"]
    subprocess.run([
        str(tools / "apksigner"), "sign", "--ks", str(ks_path), "--ks-key-alias", alias,
        "--ks-pass", f"pass:{pw}", "--key-pass", f"pass:{keypw}",
        "--out", str(args.out), str(aligned),
    ], check=True)
    print(f"Built signed APK: {args.out}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except subprocess.CalledProcessError as exc:
        print(f"command failed: {exc}", file=sys.stderr)
        sys.exit(exc.returncode)
