#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="$(sed -n 's/^versionName=//p' "$ROOT/version.properties")"
APK="${1:-$ROOT/release/kriszu-$VERSION.apk}"
OUT="${2:-$ROOT/reference-source}"
command -v jadx >/dev/null || { echo "jadx is required to export reference-source" >&2; exit 1; }
[ -f "$APK" ] || { echo "APK not found: $APK (build first with ./tools/build.py)" >&2; exit 1; }
rm -rf "$OUT"
jadx --no-res -d "$OUT" "$APK" || true
cat > "$OUT/README.md" <<'MD'
# Local JADX reference

Generated from the release APK by `tools/export_reference.sh`. This directory
is ignored by Git and is for local reverse-engineering reference only. It is
not a build input; authoritative code is in `maintained/src/main/java/` and
legacy Smali/resources are in `apktool-source/`.
MD
echo "reference exported to $OUT"
