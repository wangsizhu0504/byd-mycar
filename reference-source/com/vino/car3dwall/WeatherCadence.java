package com.vino.car3dwall;

/* JADX INFO: loaded from: classes.dex */
final class WeatherCadence {
    private long next;

    WeatherCadence() {
    }

    void reset() {
        this.next = 0L;
    }

    boolean due(long j) {
        return (j * 3) + 6 >= this.next;
    }

    boolean advanceSnow(long j, int i) {
        if (!due(j)) {
            return false;
        }
        long j2 = j * 3;
        long j3 = i > 0 ? (3000 / ((long) i)) + 3 : 50L;
        long j4 = this.next;
        this.next = (j4 == 0 || j2 - j4 > j3 || (i > 0 && i % 30 == 0)) ? j2 + 100 : j4 + 100;
        return true;
    }

    boolean spareTime(long j) {
        return this.next - (j * 3) >= 54;
    }

    boolean advance(long j, boolean z) {
        if (z) {
            reset();
            return true;
        }
        if (!due(j)) {
            return false;
        }
        long j2 = j * 3;
        long j3 = this.next;
        this.next = (j3 == 0 || j2 - j3 >= 100) ? j2 + 100 : j3 + 100;
        return true;
    }
}
