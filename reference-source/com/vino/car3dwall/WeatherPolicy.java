package com.vino.car3dwall;

/* JADX INFO: loaded from: classes.dex */
final class WeatherPolicy {
    static final int AIR = 225;
    static final int MAX = 2000;
    static final int QUALITY_HIGH = 2;
    static final int QUALITY_LOW = 0;
    static final int QUALITY_STANDARD = 1;
    static final int STRIDE = 24;
    private static volatile int particleQuality = 1;
    private long coverMs;
    float dt;
    float elapsed;
    boolean frozen;
    private final WeatherCadence cadence = new WeatherCadence();
    private long last = -1;

    static int bytes(int i, boolean z) {
        return i * (z ? 16 : STRIDE);
    }

    WeatherPolicy() {
    }

    static void setParticleQuality(int i) {
        particleQuality = Math.max(QUALITY_LOW, Math.min(QUALITY_HIGH, i));
    }

    static int particleQuality() {
        return particleQuality;
    }

    static int count(boolean z, boolean z2) {
        int i;
        float f;
        int i2 = AIR;
        if (z) {
            i = z2 ? MAX : 590;
        } else {
            i = (z2 ? 1200 : 895) + AIR;
        }
        if (z) {
            i2 = QUALITY_LOW;
        }
        if (particleQuality == 0) {
            f = 0.55f;
        } else {
            f = particleQuality == QUALITY_HIGH ? 1.25f : 1.0f;
        }
        return Math.max(i2 + 160, Math.min(MAX, Math.round((i - i2) * f) + i2));
    }

    static float retention(float f, float f2, boolean z) {
        if (f <= 0.45f) {
            return z ? 0.5f : 0.12f;
        }
        float fMin = Math.min(1.0f, Math.max(0.0f, (10.0f - f) / 6.0f));
        float fMin2 = Math.min(1.0f, Math.max(0.0f, (f2 - 1.65f) / 5.0f));
        float f3 = z ? 0.6f : 0.09f;
        return f3 + ((1.0f - f3) * fMin * fMin * fMin2);
    }

    void init() {
        pause();
        this.coverMs = 0L;
        this.elapsed = 0.0f;
    }

    void pause() {
        this.frozen = false;
        this.last = -1L;
        this.dt = 0.0f;
        this.cadence.reset();
    }

    float cover() {
        return Math.min(1.0f, (this.coverMs * 1.375E-5f) + 0.2f);
    }

    boolean due(long j) {
        return !this.frozen && this.cadence.due(j);
    }

    boolean spareTime(long j) {
        return !this.frozen && this.cadence.spareTime(j);
    }

    boolean advance(long j, boolean z, boolean z2, boolean z3, int i) {
        long jMax;
        int iMax;
        if (z) {
            pause();
            this.frozen = true;
            return false;
        }
        boolean z4 = this.frozen;
        if (!((!z2 || z3) ? this.cadence.advance(j, z3) : this.cadence.advanceSnow(j, i))) {
            return false;
        }
        this.frozen = false;
        long j2 = this.last;
        if (j2 < 0) {
            if (z4) {
                iMax = z3 ? Math.max(QUALITY_STANDARD, 1000 / Math.max(30, i)) : 33;
            } else {
                iMax = QUALITY_LOW;
            }
            jMax = iMax;
        } else {
            jMax = Math.max(0L, j - j2);
        }
        this.last = j;
        this.coverMs = Math.min(60000L, this.coverMs + jMax);
        float fMin = Math.min(0.065f, jMax * 0.001f);
        this.dt = fMin;
        this.elapsed += fMin;
        return fMin > 0.0f;
    }
}
