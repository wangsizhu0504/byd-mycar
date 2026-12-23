package com.vino.car3dwall;

/**
 * Timing and particle-budget policy for the original GPU weather renderer.
 * Restored from the shipped bytecode; adds a user-selectable particle quality
 * while keeping particle lifetimes, cover accumulation and cadence intact.
 */
final class WeatherPolicy {
    static final int AIR = 225;
    static final int MAX = 2000;
    static final int STRIDE = 24;
    static final int QUALITY_LOW = 0;
    static final int QUALITY_STANDARD = 1;
    static final int QUALITY_HIGH = 2;
    private static volatile int particleQuality = QUALITY_STANDARD;
    private final WeatherCadence cadence = new WeatherCadence();
    private long coverMs;
    private long last = -1L;
    float dt;
    float elapsed;
    boolean frozen;

    WeatherPolicy() {
    }

    static void setParticleQuality(int quality) {
        particleQuality = Math.max(QUALITY_LOW, Math.min(QUALITY_HIGH, quality));
    }

    static int particleQuality() {
        return particleQuality;
    }

    static int bytes(int count, boolean packed) {
        return count * (packed ? 16 : STRIDE);
    }

    static int count(boolean winter, boolean hd) {
        int base;
        if (!winter) {
            base = (hd ? 1200 : 895) + AIR;
        } else if (hd) {
            base = MAX;
        } else {
            base = 590;
        }
        int extra = winter ? 0 : AIR;
        float factor = particleQuality == QUALITY_LOW ? 0.55f
                : particleQuality == QUALITY_HIGH ? 1.25f : 1.0f;
        int particles = Math.round((base - extra) * factor);
        int result = particles + extra;
        int minimum = extra + 160;
        return Math.max(minimum, Math.min(MAX, result));
    }

    static float retention(float depth, float size, boolean full) {
        if (depth <= 0.45f) {
            return full ? 0.5f : 0.12f;
        }
        float near = Math.min(1f, Math.max(0f, (10f - depth) / 6f));
        float sizeFit = Math.min(1f, Math.max(0f, (size - 1.65f) / 5f));
        float floor = full ? 0.6f : 0.09f;
        return floor + ((1f - floor) * near * near * sizeFit);
    }

    void init() {
        pause();
        coverMs = 0L;
        elapsed = 0f;
    }

    void pause() {
        frozen = false;
        last = -1L;
        dt = 0f;
        cadence.reset();
    }

    float cover() {
        return Math.min(1f, (coverMs * 1.375E-5f) + 0.2f);
    }

    boolean due(long timeMs) {
        return !frozen && cadence.due(timeMs);
    }

    boolean spareTime(long timeMs) {
        return !frozen && cadence.spareTime(timeMs);
    }

    boolean advance(long timeMs, boolean frozenByInteraction, boolean winter, boolean hd, int refreshHz) {
        if (frozenByInteraction) {
            pause();
            frozen = true;
            return false;
        }
        boolean wasFrozen = frozen;
        boolean step = (!winter || hd) ? cadence.advance(timeMs, hd) : cadence.advanceSnow(timeMs, refreshHz);
        if (!step) {
            return false;
        }
        frozen = false;
        long elapsedStep;
        long previous = last;
        if (previous < 0) {
            int initial = wasFrozen ? (hd ? Math.max(1, 1000 / Math.max(30, refreshHz)) : 33) : 0;
            elapsedStep = initial;
        } else {
            elapsedStep = Math.max(0L, timeMs - previous);
        }
        last = timeMs;
        coverMs = Math.min(60000L, coverMs + elapsedStep);
        float delta = Math.min(0.065f, elapsedStep * 0.001f);
        dt = delta;
        elapsed += delta;
        return delta > 0f;
    }
}
