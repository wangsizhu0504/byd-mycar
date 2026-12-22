package com.vino.car3dwall;

/* JADX INFO: loaded from: classes.dex */
class SettingsLayout {
    static final int CONTROL_END = 416;
    static final int CONTROL_W = 300;
    static final int CONTROL_X = 116;
    static final int DURATION_MS = 350;
    static final int HEADER = 62;
    static final int MAX_HEIGHT = 711;
    static final int SLIDE = 80;
    static final int SWATCH_LEFT = 24;
    static final int SWATCH_STEP = 53;
    static final int WIDTH = 444;
    final int authorY;
    final int colors;
    final int confirmBottom;
    final int confirmTop;
    final int day;
    final int diagnosticY;
    final int footer;
    final int height;
    final int model;
    final int plate;
    final int quality;
    final int row;
    final int scene;
    final int updateY;

    static boolean inControl(float f) {
        return f >= 116.0f && f < 416.0f;
    }

    static int segment(float f, int i) {
        return (int) (((f - 116.0f) * i) / 300.0f);
    }

    static int swatch(float f) {
        if (f < 24.0f) {
            return -1;
        }
        return (int) ((f - 24.0f) / 53.0f);
    }

    static float swatchX(int i) {
        return ((i + 0.5f) * 53.0f) + 24.0f;
    }

    SettingsLayout(boolean z, boolean z2) {
        int i = z ? 102 : 98;
        this.model = i;
        int i2 = i + (z2 ? z ? 60 : 54 : 0);
        this.quality = i2;
        int i3 = i2 + (z ? 91 : 86);
        this.colors = i3;
        int i4 = i3 + (z ? 65 : 56);
        this.scene = i4;
        int i5 = HEADER;
        int i6 = i4 + (z ? HEADER : 55);
        this.day = i6;
        int i7 = i6 + (z ? i5 : 55);
        this.plate = i7;
        int i8 = i7 + (z ? 40 : 36);
        this.footer = i8;
        int i9 = z ? 48 : 42;
        this.row = i9;
        int i10 = (i9 / 2) + i8;
        this.authorY = i10;
        int i11 = i10 + i9;
        this.updateY = i11;
        this.diagnosticY = i11 + i9;
        int i12 = i8 + (i9 * 3);
        this.confirmTop = i12 + 11;
        this.confirmBottom = i12 + 63;
        this.height = i12 + 85;
    }

    static float scale(int i, int i2) {
        float f = i;
        return Math.min(Math.min((0.91f * f) / 444.0f, (i2 * 0.85f) / 711.0f), i > i2 ? (f * 0.39f) / 444.0f : 3.0f);
    }

    float panelScale(int i, int i2, boolean z) {
        float fScale = scale(i, i2);
        return z ? fScale : Math.min(fScale, (i2 * 0.47f) / this.height);
    }

    static float reveal(float f, boolean z, long j) {
        float fMax = Math.max(0.0f, Math.min(1.0f, j / 350.0f));
        return f + (((z ? 1.0f : 0.0f) - f) * fMax * fMax * (3.0f - (fMax * 2.0f)));
    }
}
