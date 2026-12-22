#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="$ROOT/build/test-maintained"
rm -rf "$BUILD"
mkdir -p "$BUILD/classes"
javac --release 17 -d "$BUILD/classes" \
  "$ROOT/maintained/src/main/java/com/vino/car3dwall/MotionQuality.java" \
  "$ROOT/maintained/src/test/java/com/vino/car3dwall/MotionQualityTest.java"
java -cp "$BUILD/classes" com.vino.car3dwall.MotionQualityTest
