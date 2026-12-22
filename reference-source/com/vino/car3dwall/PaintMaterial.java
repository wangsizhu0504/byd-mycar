package com.vino.car3dwall;

/* JADX INFO: loaded from: classes.dex */
final class PaintMaterial {
    final int coat;
    final int metal;
    final int rough;
    static final PaintMaterial LEGACY = new PaintMaterial(24, 64, 83);
    static final PaintMaterial DEFAULT = new PaintMaterial(Preset.STANDARD.rough, 64, Preset.STANDARD.coat);
    static final Preset[] PRESETS = Preset.values();
    static final Control[] CONTROLS = Control.values();

    enum Preset {
        GLOSS("高光", 16, 96),
        STANDARD("标准", 38, 50),
        MATTE("哑光", 55, 16);

        final int coat;
        final String name;
        final int rough;

        Preset(String str, int i, int i2) {
            this.name = str;
            this.rough = i;
            this.coat = i2;
        }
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

        Control(String str, String str2, String str3, int i, int i2) {
            this.label = str;
            this.low = str2;
            this.high = str3;
            this.min = i;
            this.max = i2;
        }

        int clamp(int i) {
            return Math.max(this.min, Math.min(this.max, i));
        }
    }

    PaintMaterial(int i, int i2, int i3) {
        this.rough = Control.ROUGH.clamp(i);
        this.metal = Control.METAL.clamp(i2);
        this.coat = Control.COAT.clamp(i3);
    }

    boolean matches(Preset preset) {
        return preset.rough == this.rough && preset.coat == this.coat;
    }

    PaintMaterial preset(Preset preset) {
        return matches(preset) ? this : new PaintMaterial(preset.rough, this.metal, preset.coat);
    }

    int value(Control control) {
        if (control == Control.ROUGH) {
            return this.rough;
        }
        return control == Control.METAL ? this.metal : this.coat;
    }

    float fraction(Control control) {
        return (value(control) - control.min) / (control.max - control.min);
    }

    PaintMaterial slide(Control control, float f) {
        int iClamp = control.clamp(Math.round(control.min + (f * (control.max - control.min))));
        if (value(control) == iClamp) {
            return this;
        }
        int i = control == Control.ROUGH ? iClamp : this.rough;
        int i2 = control == Control.METAL ? iClamp : this.metal;
        if (control != Control.COAT) {
            iClamp = this.coat;
        }
        return new PaintMaterial(i, i2, iClamp);
    }
}
