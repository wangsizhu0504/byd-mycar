package com.vino.car3dwall;

/** Compile-time stub matching the shipped PaintMaterial API. */
final class PaintMaterial {
    static final PaintMaterial LEGACY = new PaintMaterial(24, 64, 83);
    static final PaintMaterial DEFAULT = new PaintMaterial(38, 64, 50);
    static final Preset[] PRESETS = Preset.values();
    static final Control[] CONTROLS = Control.values();
    final int coat;
    final int metal;
    final int rough;

    enum Preset {
        GLOSS("高光", 16, 96), STANDARD("标准", 38, 50), MATTE("哑光", 55, 16);
        final int coat;
        final String name;
        final int rough;
        Preset(String name, int rough, int coat) { this.name = name; this.rough = rough; this.coat = coat; }
    }

    enum Control {
        ROUGH("粗糙度", "光滑", "磨砂", 14, 60),
        METAL("金属度", "素色", "金属", 0, 90),
        COAT("清漆强度", "弱", "强", 10, 100);
        final String high;
        final String label;
        final String low;
        final int max;
        final int min;
        Control(String label, String low, String high, int min, int max) {
            this.label = label; this.low = low; this.high = high; this.min = min; this.max = max;
        }
        int clamp(int v) { return Math.max(min, Math.min(max, v)); }
    }

    PaintMaterial(int rough, int metal, int coat) { this.rough = rough; this.metal = metal; this.coat = coat; }
    boolean matches(Preset p) { return false; }
    PaintMaterial preset(Preset p) { return this; }
    int value(Control c) { return 0; }
    float fraction(Control c) { return 0f; }
    PaintMaterial slide(Control c, float f) { return this; }
}
