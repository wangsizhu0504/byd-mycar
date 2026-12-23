#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="$ROOT/build/host-layout-test"
rm -rf "$BUILD" && mkdir -p "$BUILD"
javac --release 17 -d "$BUILD" \
  "$ROOT/tools/tests/android/graphics/RectF.java" \
  "$ROOT/app/src/main/java/com/kriszu/desktop/UiTokens.java" \
  "$ROOT/app/src/main/java/com/kriszu/desktop/HudLayout.java" \
  "$ROOT/tools/tests/com/kriszu/desktop/HudLayoutTest.java"
java -cp "$BUILD" com.kriszu.desktop.HudLayoutTest
