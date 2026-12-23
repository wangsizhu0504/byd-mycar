package com.vino.car3dwall;

/* JADX INFO: loaded from: classes.dex */
final class DashboardData {
    static final DashboardData CURRENT = new DashboardData(0.0f, true, "P", 132, 96, 504, 36, 636, 7, 60, 96, 6, "晴");
    final int fps;
    final String gear;
    final int latencyMs;
    final int outsideTemp;
    final int rangeKm;
    final int rangePercent;
    final boolean ready;
    final int secondaryRangeKm;
    final int secondaryRangePercent;
    final int socPercent;
    final float speedKmh;
    final int totalRangeKm;
    final String weather;

    private DashboardData(float f, boolean z, String str, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9, String str2) {
        this.speedKmh = f;
        this.ready = z;
        this.gear = str;
        this.rangeKm = i;
        this.rangePercent = i2;
        this.secondaryRangeKm = i3;
        this.secondaryRangePercent = i4;
        this.totalRangeKm = i5;
        this.latencyMs = i6;
        this.fps = i7;
        this.socPercent = i8;
        this.outsideTemp = i9;
        this.weather = str2;
    }
}
