package com.vino.car3dwall;

/* JADX INFO: compiled from: CarState.java */
/* JADX INFO: loaded from: classes.dex */
class BodyPose {
    static final long BRAKE_HALF_PERIOD = 125;
    static final long TURN_HALF_PERIOD = 380;
    private static final int[] duration = {860, 860, 860, 860, 1150, 1150, 1150, 1150, 1240, 1400, 640};
    boolean blink;
    boolean brakeLit;
    boolean exposed;
    final float[] value = new float[11];
    final float[] from = new float[11];
    final float[] goal = new float[11];
    private final long[] begin = new long[11];
    private final float[] span = new float[11];
    CarState state = CarState.OFFLINE;

    BodyPose() {
    }

    static float durationMs(int i, float f, long j) {
        if (i >= 4 && i < 8) {
            if (f <= 0.12f) {
                return 85.0f;
            }
            if (j > 0 && j <= 200 && f <= 0.4f) {
                return Math.min(150L, Math.max(80L, j));
            }
        }
        return duration[i] * ((f * 0.73f) + 0.27f);
    }

    private void advance(int i, long j) {
        float f;
        if (this.value[i] == this.goal[i]) {
            return;
        }
        float fMin = Math.min(1.0f, (j - this.begin[i]) / this.span[i]);
        float[] fArr = this.value;
        if (fMin == 1.0f) {
            f = this.goal[i];
        } else {
            float f2 = this.from[i];
            f = f2 + ((this.goal[i] - f2) * fMin * fMin * (3.0f - (fMin * 2.0f)));
        }
        fArr[i] = f;
    }

    float markerLevel() {
        return this.state.side < 0 ? this.value[10] : this.state.side;
    }

    boolean daylightLit() {
        if (this.state.daylight != 1) {
            return this.state.daylight < 0 && this.state.lamps != 0;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002e  */
    /* JADX WARN: Code duplicated, block: B:15:0x0031 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:16:0x0033  */
    /* JADX WARN: Code duplicated, block: B:17:0x0038  */
    /* JADX WARN: Code duplicated, block: B:19:0x003c  */
    /* JADX WARN: Code duplicated, block: B:20:0x003e  */
    /* JADX WARN: Code duplicated, block: B:24:0x004e  */
    /* JADX WARN: Code duplicated, block: B:26:0x0065  */
    /* JADX WARN: Code duplicated, block: B:27:0x0067  */
    /* JADX WARN: Code duplicated, block: B:66:0x0080 A[SYNTHETIC] */
    boolean step(CarState carState, boolean z, long j) {
        int i;
        float fMin;
        long j2;
        long j3;
        int iMin;
        int i2 = 11;
        int i3 = 10;
        if (carState == this.state) {
            float f = this.goal[10];
            if (carState.lamps < 0) {
                iMin = z ? 1 : 0;
            } else {
                iMin = Math.min(carState.lamps, 1);
            }
            if (f != iMin) {
                i = 0;
                while (i < i2) {
                    if (i < i3) {
                        fMin = carState.position[i];
                    } else if (carState.lamps < 0) {
                        fMin = z ? 1.0f : 0.0f;
                    } else {
                        fMin = Math.min(carState.lamps, 1);
                    }
                    if (fMin == this.goal[i]) {
                        advance(i, j);
                        float[] fArr = this.span;
                        float fAbs = Math.abs(fMin - this.value[i]);
                        j2 = this.begin[i];
                        if (j2 == 0) {
                            j3 = 0;
                        } else {
                            j3 = j - j2;
                        }
                        fArr[i] = durationMs(i, fAbs, j3);
                        this.from[i] = this.value[i];
                        this.goal[i] = fMin;
                        this.begin[i] = j;
                    }
                    i++;
                    i2 = 11;
                    i3 = 10;
                }
                this.state = carState;
            }
        } else {
            i = 0;
            while (i < i2) {
                if (i < i3) {
                    fMin = carState.position[i];
                } else if (carState.lamps < 0) {
                    fMin = z ? 1.0f : 0.0f;
                } else {
                    fMin = Math.min(carState.lamps, 1);
                }
                if (fMin == this.goal[i]) {
                    advance(i, j);
                    float[] fArr2 = this.span;
                    float fAbs2 = Math.abs(fMin - this.value[i]);
                    j2 = this.begin[i];
                    if (j2 == 0) {
                        j3 = 0;
                    } else {
                        j3 = j - j2;
                    }
                    fArr2[i] = durationMs(i, fAbs2, j3);
                    this.from[i] = this.value[i];
                    this.goal[i] = fMin;
                    this.begin[i] = j;
                }
                i++;
                i2 = 11;
                i3 = 10;
            }
            this.state = carState;
        }
        this.blink = (j / TURN_HALF_PERIOD) % 2 == 0;
        this.brakeLit = carState.brake == 1 || (carState.brake == 2 && (j / BRAKE_HALF_PERIOD) % 2 == 0);
        this.exposed = false;
        int i4 = 0;
        boolean z2 = false;
        while (i4 < 11) {
            if (this.value[i4] != this.goal[i4]) {
                advance(i4, j);
                z2 |= this.value[i4] != this.goal[i4];
            }
            this.exposed |= i4 < 10 && this.value[i4] > 0.0f;
            i4++;
        }
        return z2;
    }
}
