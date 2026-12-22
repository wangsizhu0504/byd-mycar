package com.vino.car3dwall;

/* JADX INFO: loaded from: classes.dex */
final class MotionQuality {
    private static final double BALANCED_DEEP_SCALE = 0.69d;
    private static final double BALANCED_IDLE_PIXELS = 1600000.0d;
    private static final double BALANCED_LOW_SCALE = 0.61d;
    private static final double BALANCED_MOVE_SCALE = 0.84d;
    private static final double HD_PIXELS = 4194304.0d;
    private static final double PANEL_LOW_PIXELS = 1000000.0d;
    private static final double PANEL_PIXELS = 1300000.0d;
    private int fast;
    boolean hd;
    private int level;
    private boolean moving;
    private boolean panel;
    private int slow;
    private final int[] widths = new int[4];
    private final int[] heights = new int[4];
    private final int[] panelW = new int[2];
    private final int[] panelH = new int[2];

    MotionQuality() {
    }

    /* JADX WARN: Multi-variable type inference failed */
    void configure(int i, int i2, int i3, int i4, boolean z) {
        int i5;
        MotionQuality motionQuality;
        MotionQuality motionQuality2 = this;
        motionQuality2.hd = z;
        double d = i;
        double d2 = i2;
        double dMin = Math.min(((double) i3) / d, ((double) i4) / d2);
        double d3 = d * d2;
        double dMin2 = Math.min(dMin, Math.min(1.0d, Math.sqrt(BALANCED_IDLE_PIXELS / d3)));
        if (z) {
            i5 = 0;
            double dMin3 = Math.min(dMin, Math.min(1.5d, Math.sqrt(HD_PIXELS / d3)));
            int iMax = Math.max(1, (int) (d * dMin3));
            int iMax2 = Math.max(1, (int) (dMin3 * d2));
            int[] iArr = motionQuality2.widths;
            iArr[1] = iMax;
            iArr[0] = iMax;
            int[] iArr2 = motionQuality2.heights;
            iArr2[1] = iMax2;
            iArr2[0] = iMax2;
            motionQuality2.size(2, i, i2, dMin2);
            int[] iArr3 = motionQuality2.widths;
            iArr3[2] = Math.min(iArr3[2], iArr3[0]);
            int[] iArr4 = motionQuality2.heights;
            iArr4[2] = Math.min(iArr4[2], iArr4[0]);
            motionQuality = motionQuality2;
        } else {
            i5 = 0;
            motionQuality2.size(0, i, i2, dMin2);
            size(1, i, i2, Math.min(dMin, dMin2 * BALANCED_MOVE_SCALE));
            size(2, i, i2, Math.min(dMin, dMin2 * BALANCED_DEEP_SCALE));
            MotionQuality motionQuality3 = this;
            motionQuality3.size(3, i, i2, Math.min(dMin, dMin2 * BALANCED_LOW_SCALE));
            motionQuality = motionQuality3;
        }
        double dMin4 = Math.min(0.85d, Math.sqrt(PANEL_PIXELS / d3));
        int i6 = i5;
        for (int i7 = 2; i6 < i7; i7 = 2) {
            double dMin5 = i6 == 0 ? dMin4 : Math.min(dMin4, Math.sqrt(PANEL_LOW_PIXELS / d3));
            motionQuality.panelW[i6] = Math.min(motionQuality.widths[i5], Math.max(1, (int) Math.round(d * dMin5)));
            motionQuality.panelH[i6] = Math.min(motionQuality.heights[i5], Math.max(1, (int) Math.round(dMin5 * d2)));
            i6++;
        }
        motionQuality.begin(i5);
    }

    private void size(int i, int i2, int i3, double d) {
        this.widths[i] = Math.max(1, (int) Math.round(((double) i2) * d));
        this.heights[i] = Math.max(1, (int) Math.round(((double) i3) * d));
    }

    int maxWidth() {
        return this.widths[0];
    }

    int maxHeight() {
        return this.heights[0];
    }

    int width() {
        if (this.panel) {
            return this.panelW[this.level];
        }
        return this.widths[this.moving ? this.level + 1 : 0];
    }

    int height() {
        if (this.panel) {
            return this.panelH[this.level];
        }
        return this.heights[this.moving ? this.level + 1 : 0];
    }

    int level() {
        return this.level;
    }

    boolean compact(boolean z) {
        if (this.moving) {
            return (this.panel || !this.hd) && !z;
        }
        return false;
    }

    int samples() {
        if (this.moving) {
            return (this.panel || !this.hd) ? 7 : 14;
        }
        return 14;
    }

    void begin(boolean z) {
        begin(z, false);
    }

    void begin(boolean z, boolean z2) {
        boolean z3 = z || z2;
        this.moving = z3;
        if (!z3 || this.panel != z2) {
            this.fast = 0;
            this.slow = 0;
            this.level = 0;
        }
        this.panel = z2;
    }

    int presented(long j) {
        if (!this.moving) {
            return 0;
        }
        if (j > 34) {
            this.fast = 0;
            int i = this.level;
            if (i < ((this.panel || this.hd) ? 1 : 2)) {
                int i2 = this.slow + 1;
                this.slow = i2;
                if (i2 >= 3) {
                    this.level = i + 1;
                    this.slow = 0;
                    return 1;
                }
            }
        } else if (j <= 22) {
            this.slow = 0;
            int i3 = this.level;
            if (i3 > 0) {
                int i4 = this.fast + 1;
                this.fast = i4;
                if (i4 >= 18) {
                    this.level = i3 - 1;
                    this.fast = 0;
                    return -1;
                }
            }
        } else {
            this.fast = 0;
            this.slow = 0;
        }
        return 0;
    }
}
