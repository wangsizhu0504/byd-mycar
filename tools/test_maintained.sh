#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="$ROOT/build/test-maintained"
rm -rf "$BUILD"
mkdir -p "$BUILD/motion" "$BUILD/layout"
javac --release 17 -d "$BUILD/motion" \
  "$ROOT/maintained/src/main/java/com/vino/car3dwall/MotionQuality.java" \
  "$ROOT/maintained/src/test/java/com/vino/car3dwall/MotionQualityTest.java"
java -cp "$BUILD/motion" com.vino.car3dwall.MotionQualityTest
javac --release 17 -d "$BUILD/layout" \
  "$ROOT/maintained/test-stubs/android/graphics/RectF.java" \
  "$ROOT/maintained/src/main/java/com/vino/car3dwall/UiTokens.java" \
  "$ROOT/maintained/src/main/java/com/vino/car3dwall/HudLayout.java" \
  "$ROOT/maintained/src/test/java/com/vino/car3dwall/HudLayoutTest.java"
java -cp "$BUILD/layout" com.vino.car3dwall.HudLayoutTest
