package com.vino.car3dwall;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
final class SnowBudget {
    static final int BATCH = 3;
    private int fallbacks;
    private int frames;
    private long frostMaxUs;
    private int gapMax;
    private int gaps;
    private int over150;
    private int over67;
    private long particleMaxUs;
    private int prepaints;
    private long sceneMaxUs;
    private long swapMaxMs;
    private long pendingSince = -1;
    private long lastPresentation = -1;
    private long window = -1;
    private final int[] intervals = new int[501];
    private int lastMode = -1;
    private final int[] counts = new int[BATCH];
    private final int[] maxGap = new int[BATCH];

    static boolean reuseWind(float f, float f2, int i) {
        return (i & 1) != 0 && f >= 10.0f && f2 <= 0.025f;
    }

    boolean ready(int i, int i2) {
        return i2 > i && (i2 - i >= BATCH || i2 == 255);
    }

    SnowBudget() {
    }

    boolean inline(long j, int i, int i2, boolean z) {
        if (z || i >= i2) {
            this.pendingSince = -1L;
            return true;
        }
        if (this.pendingSince < 0) {
            this.pendingSince = j;
        }
        if (j - this.pendingSince < 1250) {
            return false;
        }
        this.pendingSince = -1L;
        this.fallbacks++;
        return true;
    }

    void prepared() {
        this.pendingSince = -1L;
        this.prepaints++;
    }

    void interrupt() {
        this.lastPresentation = -1L;
        this.lastMode = -1;
    }

    void reset() {
        this.pendingSince = -1L;
        this.window = -1L;
        this.lastPresentation = -1L;
        this.lastMode = -1;
        clear();
    }

    private void clear() {
        Arrays.fill(this.intervals, 0);
        this.fallbacks = 0;
        this.prepaints = 0;
        this.over150 = 0;
        this.over67 = 0;
        this.gapMax = 0;
        this.gaps = 0;
        this.frames = 0;
        this.swapMaxMs = 0L;
        this.frostMaxUs = 0L;
        this.sceneMaxUs = 0L;
        this.particleMaxUs = 0L;
        Arrays.fill(this.counts, 0);
        Arrays.fill(this.maxGap, 0);
    }

    String record(long j, long j2, boolean z, long j3, long j4, long j5, int i) {
        char c;
        String string;
        if (this.window < 0) {
            this.window = j;
        }
        this.sceneMaxUs = Math.max(this.sceneMaxUs, j4);
        this.frostMaxUs = Math.max(this.frostMaxUs, j5);
        if (i == 2) {
            c = 0;
        } else {
            c = i == 1 ? (char) 1 : (char) 2;
        }
        if (this.lastMode != i) {
            interrupt();
        }
        this.swapMaxMs = Math.max(this.swapMaxMs, j2);
        if (z) {
            this.frames++;
            int[] iArr = this.counts;
            iArr[c] = iArr[c] + 1;
            this.particleMaxUs = Math.max(this.particleMaxUs, j3);
            long j6 = this.lastPresentation;
            if (j6 >= 0) {
                int iMin = (int) Math.min(2147483647L, Math.max(0L, j - j6));
                int[] iArr2 = this.intervals;
                int iMin2 = Math.min(iMin, 500);
                iArr2[iMin2] = iArr2[iMin2] + 1;
                this.gaps++;
                this.gapMax = Math.max(this.gapMax, iMin);
                int[] iArr3 = this.maxGap;
                iArr3[c] = Math.max(iArr3[c], iMin);
                if (iMin > 67) {
                    this.over67++;
                }
                if (iMin > 150) {
                    this.over150++;
                }
            }
            this.lastPresentation = j;
            this.lastMode = i;
        }
        if (j - this.window < 5000) {
            return null;
        }
        int i2 = ((this.gaps * 95) + 99) / 100;
        int i3 = 0;
        while (i3 < 500) {
            i2 -= this.intervals[i3];
            if (i2 <= 0) {
                break;
            }
            i3++;
        }
        StringBuilder sb = new StringBuilder("snow_stats ms=");
        sb.append(j - this.window);
        sb.append(" updates=");
        sb.append(this.frames);
        sb.append(" intervals=");
        sb.append(this.gaps);
        sb.append(" gap_p95_ms=");
        if (this.gaps == 0) {
            string = "NA";
        } else {
            string = i3 == 500 ? "500+" : Integer.toString(i3);
        }
        sb.append(string);
        sb.append(" gap_max_ms=");
        sb.append(this.gapMax);
        sb.append(" gt67=");
        sb.append(this.over67);
        sb.append(" gt150=");
        sb.append(this.over150);
        sb.append(" particle_submit_max_us=");
        sb.append(this.particleMaxUs);
        sb.append(" scene_submit_max_us=");
        sb.append(this.sceneMaxUs);
        sb.append(" frost_only_submit_max_us=");
        sb.append(this.frostMaxUs);
        sb.append(" idle_n=");
        sb.append(this.counts[0]);
        sb.append(" idle_gap_max_ms=");
        sb.append(this.maxGap[0]);
        sb.append(" motion_n=");
        sb.append(this.counts[1]);
        sb.append(" motion_gap_max_ms=");
        sb.append(this.maxGap[1]);
        sb.append(" other_n=");
        sb.append(this.counts[2]);
        sb.append(" other_gap_max_ms=");
        sb.append(this.maxGap[2]);
        sb.append(" swap_max_ms=");
        sb.append(this.swapMaxMs);
        sb.append(" prepaint=");
        sb.append(this.prepaints);
        sb.append(" fallback=");
        sb.append(this.fallbacks);
        String string2 = sb.toString();
        this.window = j;
        clear();
        return string2;
    }
}
