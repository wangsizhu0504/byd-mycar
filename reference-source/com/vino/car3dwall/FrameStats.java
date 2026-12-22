package com.vino.car3dwall;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
final class FrameStats {
    static final int INERTIA = 6;
    static final int PANEL = 5;
    private long lastPresent;
    private final Consumer<Group> local;
    private Group previous;
    private static final String[] MODES = {"idle", "motion", "weather", "vehicle", "loading", "panel", "inertia"};
    private static final String[] HOSTS = {"wallpaper", "viewer", "preview"};
    private static final int[] LIMITS = {8, 12, 16, 20, 22, 25, 30, 34, 40, 50, 60, 67, 80, 100, 120, 150, 200, 250, 333, 500, 750, 1000, Integer.MAX_VALUE};
    private final Group[] windows = new Group[MODES.length];
    private long start = -1;

    FrameStats(Consumer<Group> consumer) {
        this.local = consumer;
    }

    static final class Group {
        long active;
        long compact;
        long drawCpuNs;
        long drops;
        long freeze;
        long gapMax;
        long gapOver150;
        int h;
        final boolean hd;
        final int host;
        long intervals;
        long max;
        int minH;
        int minW;
        final int mode;
        final String model;
        long n;
        final boolean night;
        final int scene;
        long severe;
        long slow;
        long swap;
        long swapTotal;
        final int target;
        long total;
        int w;
        final long[] hist = new long[FrameStats.LIMITS.length];
        final long[] gaps = new long[FrameStats.LIMITS.length];

        Group(String str, boolean z, int i, boolean z2, int i2, int i3, int i4) {
            this.model = str;
            this.hd = z;
            this.scene = i;
            this.night = z2;
            this.host = i2;
            this.mode = i3;
            this.target = i4;
        }

        boolean matches(String str, boolean z, int i, boolean z2, int i2, int i3, int i4) {
            return this.mode == i3 && this.scene == i && this.night == z2 && this.hd == z && this.host == i2 && this.target == i4 && this.model.equals(str);
        }

        void size(int i, int i2) {
            int i3 = this.minW;
            if (i3 == 0 || ((long) i) * ((long) i2) < ((long) i3) * ((long) this.minH)) {
                this.minW = i;
                this.minH = i2;
            }
        }

        long p95() {
            long j = ((this.n * 95) + 99) / 100;
            int i = 0;
            while (true) {
                long[] jArr = this.hist;
                if (i >= jArr.length) {
                    return this.max;
                }
                j -= jArr[i];
                if (j <= 0) {
                    return Math.min(this.max, FrameStats.LIMITS[i]);
                }
                i++;
            }
        }

        Long p95Gap() {
            long j = this.intervals;
            if (j == 0) {
                return null;
            }
            long j2 = ((j * 95) + 99) / 100;
            int i = 0;
            while (true) {
                long[] jArr = this.gaps;
                if (i >= jArr.length) {
                    return Long.valueOf(this.gapMax);
                }
                j2 -= jArr[i];
                if (j2 <= 0) {
                    return Long.valueOf(Math.min(this.gapMax, FrameStats.LIMITS[i]));
                }
                i++;
            }
        }

        Double fps() {
            long j = this.active;
            if (j > 0) {
                return Double.valueOf(Math.round((this.intervals * 10000.0d) / j) / 10.0d);
            }
            return null;
        }

        String mode() {
            return FrameStats.MODES[this.mode];
        }

        String surface() {
            return FrameStats.HOSTS[this.host];
        }

        String quality() {
            return this.hd ? "hd" : "balanced";
        }
    }

    void frame(long j, long j2, long j3, int i, int i2, int i3, boolean z, String str, boolean z2, int i4, boolean z3, int i5, int i6, boolean z4) {
        frame(j, j2, j3, i, i2, i3, z, str, z2, i4, z3, i5, i6, z4, 0L);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0089  */
    /* JADX WARN: Code duplicated, block: B:30:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:40:0x0105  */
    /* JADX WARN: Code duplicated, block: B:43:0x0111  */
    /* JADX WARN: Code duplicated, block: B:46:0x011b  */
    /* JADX WARN: Code duplicated, block: B:48:0x0123  */
    /* JADX WARN: Code duplicated, block: B:50:0x012b  */
    /* JADX WARN: Code duplicated, block: B:59:0x0156  */
    /* JADX WARN: Code duplicated, block: B:65:? A[RETURN, SYNTHETIC] */
    void frame(long j, long j2, long j3, int i, int i2, int i3, boolean z, String str, boolean z2, int i4, boolean z3, int i5, int i6, boolean z4, long j4) {
        Group group;
        long j5;
        long j6;
        int i7;
        int[] iArr;
        Group group2;
        long j7;
        long j8;
        int i8;
        int[] iArr2;
        if (this.start < 0) {
            this.start = j;
        }
        int i9 = i == 2 ? i6 : 0;
        Group group3 = this.windows[i];
        if (group3 != null) {
            group = group3;
            j5 = 0;
            if (!group3.matches(str, z2, i4, z3, i5, i, i9)) {
            }
            if (i != 0 && i != 4 && (group2 = this.previous) != null && group2.matches(str, z2, i4, z3, i5, i, i9)) {
                j7 = this.lastPresent;
                if (j3 > j7) {
                    j8 = j3 - j7;
                    group.intervals++;
                    group.active += j8;
                    group.gapMax = Math.max(group.gapMax, j8);
                    if (j8 > 150) {
                        group.gapOver150++;
                    }
                    i8 = 0;
                    while (true) {
                        iArr2 = LIMITS;
                        if (i8 >= iArr2.length - 1 || j8 <= iArr2[i8]) {
                            break;
                        } else {
                            i8++;
                        }
                    }
                    long[] jArr = group.gaps;
                    jArr[i8] = jArr[i8] + 1;
                }
            }
            group.drawCpuNs += Math.max(j5, j4);
            this.previous = group;
            this.lastPresent = j3;
            j6 = j3 - j;
            group.n++;
            group.w = i2;
            group.h = i3;
            group.size(i2, i3);
            group.total += j6;
            group.max = Math.max(group.max, j6);
            long j9 = j3 - j2;
            group.swap = Math.max(group.swap, j9);
            group.swapTotal += j9;
            if (j6 > 34) {
                group.slow++;
            }
            if (j6 > 67) {
                group.severe++;
            }
            if (j6 > 150) {
                group.freeze++;
            }
            if (z) {
                group.compact++;
            }
            if (z4) {
                group.drops++;
            }
            i7 = 0;
            while (true) {
                iArr = LIMITS;
                if (i7 >= iArr.length - 1 || j6 <= iArr[i7]) {
                    break;
                } else {
                    i7++;
                }
            }
            long[] jArr2 = group.hist;
            jArr2[i7] = jArr2[i7] + 1;
            if (j3 - this.start >= 5000) {
                flushWindows();
            }
        }
        group = group3;
        j5 = 0;
        if (group != null) {
            this.local.accept(group);
        }
        Group[] groupArr = this.windows;
        Group group4 = new Group(str, z2, i4, z3, i5, i, i9);
        groupArr[i] = group4;
        group = group4;
        if (i != 0) {
            j7 = this.lastPresent;
            if (j3 > j7) {
                j8 = j3 - j7;
                group.intervals++;
                group.active += j8;
                group.gapMax = Math.max(group.gapMax, j8);
                if (j8 > 150) {
                    group.gapOver150++;
                }
                i8 = 0;
                while (true) {
                    iArr2 = LIMITS;
                    if (i8 >= iArr2.length - 1) {
                        break;
                    }
                    break;
                    break;
                    i8++;
                }
                long[] jArr3 = group.gaps;
                jArr3[i8] = jArr3[i8] + 1;
            }
        }
        group.drawCpuNs += Math.max(j5, j4);
        this.previous = group;
        this.lastPresent = j3;
        j6 = j3 - j;
        group.n++;
        group.w = i2;
        group.h = i3;
        group.size(i2, i3);
        group.total += j6;
        group.max = Math.max(group.max, j6);
        long j10 = j3 - j2;
        group.swap = Math.max(group.swap, j10);
        group.swapTotal += j10;
        if (j6 > 34) {
            group.slow++;
        }
        if (j6 > 67) {
            group.severe++;
        }
        if (j6 > 150) {
            group.freeze++;
        }
        if (z) {
            group.compact++;
        }
        if (z4) {
            group.drops++;
        }
        i7 = 0;
        while (true) {
            iArr = LIMITS;
            if (i7 >= iArr.length - 1) {
                break;
            }
            break;
            break;
            i7++;
        }
        long[] jArr4 = group.hist;
        jArr4[i7] = jArr4[i7] + 1;
        if (j3 - this.start >= 5000) {
            flushWindows();
        }
    }

    private void flushWindows() {
        int i = 0;
        while (true) {
            Group[] groupArr = this.windows;
            if (i < groupArr.length) {
                Group group = groupArr[i];
                if (group != null) {
                    this.local.accept(group);
                }
                this.windows[i] = null;
                i++;
            } else {
                this.start = -1L;
                return;
            }
        }
    }

    void finish() {
        flushWindows();
        this.previous = null;
    }
}
