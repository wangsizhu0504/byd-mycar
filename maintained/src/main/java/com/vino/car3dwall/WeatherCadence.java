package com.vino.car3dwall;

/** Restored weather update cadence from the shipped 0.1.6 bytecode. */
final class WeatherCadence {
    private long next;

    WeatherCadence() {
    }

    void reset() {
        next = 0L;
    }

    boolean due(long timeMs) {
        return (timeMs * 3L) + 6L >= next;
    }

    boolean advanceSnow(long timeMs, int refreshHz) {
        if (!due(timeMs)) {
            return false;
        }
        long scaled = timeMs * 3L;
        long step = refreshHz > 0 ? (3000L / refreshHz) + 3L : 50L;
        long previous = next;
        next = (previous == 0L || scaled - previous > step || (refreshHz > 0 && refreshHz % 30 == 0))
                ? scaled + 100L : previous + 100L;
        return true;
    }

    boolean spareTime(long timeMs) {
        return next - (timeMs * 3L) >= 54L;
    }

    boolean advance(long timeMs, boolean immediate) {
        if (immediate) {
            reset();
            return true;
        }
        if (!due(timeMs)) {
            return false;
        }
        long scaled = timeMs * 3L;
        long previous = next;
        next = (previous == 0L || scaled - previous >= 100L) ? scaled + 100L : previous + 100L;
        return true;
    }
}
