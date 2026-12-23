#!/usr/bin/env python3
"""Repository hygiene checks for the standard Gradle project."""
from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def git_lines(*args: str) -> list[str]:
    return [x for x in subprocess.check_output(["git", "-C", str(ROOT), *args], text=True).splitlines() if x.strip()]


def read_version() -> tuple[str, int]:
    values = {}
    for line in (ROOT / "version.properties").read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if line and not line.startswith("#") and "=" in line:
            k, v = line.split("=", 1)
            values[k.strip()] = v.strip()
    name = values["versionName"]
    m = re.fullmatch(r"(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)", name)
    if not m:
        raise SystemExit(f"invalid versionName: {name}")
    code = int(values["versionCode"])
    expected = int(m.group(1)) * 10000 + int(m.group(2)) * 100 + int(m.group(3))
    if code != expected:
        raise SystemExit(f"versionCode must be {expected} for {name}, got {code}")
    return name, code


def main() -> int:
    name, code = read_version()
    tracked = git_lines("ls-files")
    forbidden_prefixes = ("release/", "dist/", "build/", "reference-source/", "signing/", "app/build/", ".gradle/")
    forbidden_names = {"verification/release-check.json", "keystore.properties", "local.properties"}
    bad = []
    for path in tracked:
        if path.startswith(forbidden_prefixes) or path in forbidden_names:
            bad.append(path)
        elif path.endswith((".apk", ".aab", ".idsig", ".jks", ".keystore", ".smali")):
            bad.append(path)
    if bad:
        raise SystemExit("tracked build/release/generated/secret artifacts:\n  " + "\n  ".join(sorted(set(bad))))

    for required in ["settings.gradle.kts", "build.gradle.kts", "gradlew", "gradle/wrapper/gradle-wrapper.jar",
                     "app/build.gradle.kts", "app/src/main/AndroidManifest.xml", "version.properties",
                     "README.md", "CHANGELOG.md", "CONTRIBUTING.md", "docs/ARCHITECTURE.md",
                     "docs/DEVELOPMENT.md", "docs/RELEASE.md", "tools/test_host.sh"]:
        if not (ROOT / required).is_file():
            raise SystemExit(f"missing required project file: {required}")
    if "com.kriszu.desktop" not in (ROOT / "app/build.gradle.kts").read_text(encoding="utf-8"):
        raise SystemExit("app namespace is not com.kriszu.desktop")
    if "version.properties" not in (ROOT / "app/build.gradle.kts").read_text(encoding="utf-8"):
        raise SystemExit("app/build.gradle.kts does not read version.properties")
    forbidden_content = ("Vino" + "Scape", "vi" + "noz", "com." + "vino.car3dwall", "Drive" + "Scape")
    text_exts = (".java", ".kts", ".md", ".xml", ".properties", ".py", ".sh", ".yml", ".yaml")
    for rel in tracked:
        if not rel.endswith(text_exts):
            continue
        text = (ROOT / rel).read_text(encoding="utf-8", errors="ignore")
        for token in forbidden_content:
            if token in text:
                raise SystemExit(f"upstream/legacy brand or namespace remains in {rel}: {token}")
    manifest_assets = ROOT / "verification" / "asset-hashes.sha256"
    if len(manifest_assets.read_text(encoding="utf-8").splitlines()) != 45:
        raise SystemExit("verification/asset-hashes.sha256 must list 45 retained assets")
    java_files = list((ROOT / "app/src/main/java").rglob("*.java"))
    if len(java_files) < 40 or list((ROOT / "app/src").rglob("*.smali")):
        raise SystemExit("expected full Java source tree without Smali")
    print(f"CI_HYGIENE=PASS (version {name}/{code}, {len(tracked)} tracked files, {len(java_files)} Java sources)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
