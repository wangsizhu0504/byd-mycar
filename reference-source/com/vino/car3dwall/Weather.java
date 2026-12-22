package com.vino.car3dwall;

import android.content.res.AssetManager;
import android.opengl.GLES30;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
final class Weather {
    private static final int FALLEN_VERTICES = 21;
    private static final int FAN_VERTICES = 111;
    private boolean balancedSnow;
    private int count;
    private boolean fullUpload;
    private final GL.Program gl;
    private final ShortBuffer height;
    private final float[] lamp;
    private boolean packed;
    long particleUs;
    private int phase;
    private float sizePx;
    private float spin;
    private float travel;
    private boolean updatePoints;
    private final int[] vao;
    private final int[] vbo;
    private float[] vp;
    private boolean winter;
    private final Random rand = new Random(841);
    private final FloatBuffer points = floats(12000);
    private final Flake[] pool = new Flake[2000];
    private final WeatherPolicy clock = new WeatherPolicy();

    private static final class Flake {
        float age;
        float angle;
        boolean ground;
        boolean hasWind;
        boolean resting;
        float seed;
        float size;
        float strain;
        float vx;
        float vy;
        float vz;
        float x;
        float y;
        float z;

        private Flake() {
        }
    }

    private static FloatBuffer floats(int i) {
        return ByteBuffer.allocateDirect(i * 4).order(ByteOrder.nativeOrder()).asFloatBuffer();
    }

    Weather(AssetManager assetManager, VehicleSource vehicleSource, float[] fArr) throws IOException {
        int[] iArr = new int[4];
        this.vao = iArr;
        int[] iArr2 = new int[2];
        this.vbo = iArr2;
        this.lamp = fArr;
        try {
            this.height = Assets.buffer(vehicleSource.open(VehicleAsset.HEIGHT, 0)).order(ByteOrder.LITTLE_ENDIAN).asShortBuffer();
            this.gl = new GL.Program(assetManager, "weather", "weather");
            GLES30.glGenVertexArrays(iArr.length, iArr, 0);
            GLES30.glGenBuffers(iArr2.length, iArr2, 0);
            GLES30.glBindBuffer(34962, iArr2[0]);
            GLES30.glBufferData(34962, 48000, null, 35040);
            FloatBuffer floatBufferFloats = floats(528);
            ginkgo(floatBufferFloats, 12, 2);
            ginkgo(floatBufferFloats, 6, 1);
            floatBufferFloats.flip();
            GLES30.glBindBuffer(34962, iArr2[1]);
            GLES30.glBufferData(34962, floatBufferFloats.remaining() * 4, floatBufferFloats, 35044);
            GLES30.glBindVertexArray(iArr[3]);
            GLES30.glBindBuffer(34962, iArr2[0]);
            GLES30.glEnableVertexAttribArray(0);
            GLES30.glVertexAttribPointer(0, 4, 5126, false, 16, 0);
            int i = 0;
            while (i < 3) {
                GLES30.glBindVertexArray(this.vao[i]);
                GLES30.glBindBuffer(34962, this.vbo[0]);
                int i2 = 0;
                while (i2 < 2) {
                    GLES30.glEnableVertexAttribArray(i2);
                    GLES30.glVertexAttribPointer(i2, i2 == 0 ? 4 : 2, 5126, false, 24, (i2 * 16) + (i == 2 ? 5400 : 0));
                    GLES30.glVertexAttribDivisor(i2, i == 0 ? 0 : 1);
                    i2++;
                }
                if (i != 0) {
                    GLES30.glBindBuffer(34962, this.vbo[1]);
                    GLES30.glEnableVertexAttribArray(2);
                    GLES30.glVertexAttribPointer(2, 4, 5126, false, 16, i == 2 ? 1776 : 0);
                }
                i++;
            }
            GLES30.glBindVertexArray(0);
            GLES30.glBindBuffer(34962, 0);
            for (int i3 = 0; i3 < 2000; i3++) {
                this.pool[i3] = new Flake();
            }
        } catch (IOException e) {
            throw new VehicleLoadException(e);
        }
    }

    private static void ginkgo(FloatBuffer floatBuffer, int i, int i2) {
        for (int i3 = 1; i3 <= i2; i3++) {
            for (int i4 = 1; i4 <= i; i4++) {
                int i5 = i4 - 1;
                vertex(floatBuffer, i5, i3, i, i2);
                int i6 = i3 - 1;
                vertex(floatBuffer, i5, i6, i, i2);
                vertex(floatBuffer, i4, i3, i, i2);
                if (i3 > 1) {
                    vertex(floatBuffer, i4, i3, i, i2);
                    vertex(floatBuffer, i5, i6, i, i2);
                    vertex(floatBuffer, i4, i6, i, i2);
                }
            }
        }
        floatBuffer.put(-0.012f).put(0.0f).put(-0.36f).put(0.75f);
        floatBuffer.put(0.012f).put(0.0f).put(-0.36f).put(0.75f);
        floatBuffer.put(0.06f).put(0.02f).put(-0.72f).put(0.48f);
    }

    private static void vertex(FloatBuffer floatBuffer, int i, int i2, int i3, int i4) {
        double d = i;
        double d2 = ((2.0d * d) / ((double) i3)) - 1.0d;
        double d3 = i2;
        double d4 = i4;
        double dSin = (d3 / d4) * (((0.62d - ((0.09d * d2) * d2)) - (i == i3 / 2 ? 0.12d : 0.0d)) + (Math.sin(i * 5) * 0.016d));
        double d5 = 1.16d * d2;
        floatBuffer.put((float) (Math.sin(d5) * dSin)).put((float) (((Math.cos(d * 3.141592653589793d) * 0.035d) + (0.16d * d2 * d2)) * dSin)).put((float) ((Math.cos(d5) * dSin) - 0.37d)).put((float) (((d3 * 0.28d) / d4) + 0.76d + (Math.sin(i * 3) * 0.085d)));
    }

    void close() {
        int[] iArr = this.vao;
        GLES30.glDeleteVertexArrays(iArr.length, iArr, 0);
        int[] iArr2 = this.vbo;
        GLES30.glDeleteBuffers(iArr2.length, iArr2, 0);
        this.gl.close();
    }

    private float surface(float f, float f2) {
        int iRound = Math.round((f * 100.0f) + 255.5f);
        int iRound2 = Math.round(111.5f - (f2 * 100.0f));
        if (iRound < 0 || iRound2 < 0 || iRound >= 512 || iRound2 >= 224) {
            return 0.0f;
        }
        return (this.height.get(iRound + (iRound2 * 512)) & 65535) * 3.07574E-5f;
    }

    private float centered(float f) {
        return ((this.rand.nextFloat() * 2.0f) - 1.0f) * f;
    }

    private void spawn(Flake flake, boolean z) {
        flake.seed = this.rand.nextFloat();
        flake.angle = centered(3.14f);
        flake.age = 0.0f;
        float fNextFloat = this.rand.nextFloat();
        flake.size = this.winter ? (0.036f * fNextFloat * fNextFloat) + 0.009f : 0.026f + (fNextFloat * 0.04f);
        flake.strain = 0.0f;
        flake.vz = 0.0f;
        flake.vy = 0.0f;
        flake.vx = 0.0f;
        flake.hasWind = false;
        flake.resting = false;
        if (this.winter) {
            float fSqrt = ((float) Math.sqrt(this.rand.nextFloat())) * (z ? 3.25f : 10.5f);
            flake.x = ((float) Math.cos(flake.angle)) * fSqrt;
            flake.z = fSqrt * ((float) Math.sin(flake.angle));
            flake.y = 6.2f;
            return;
        }
        flake.x = centered(z ? 2.0f : 6.0f);
        flake.z = centered(z ? 0.66f : 5.0f);
        flake.y = (this.rand.nextFloat() * 2.3f) + 3.7f;
    }

    private void spawnSnow(Flake flake, boolean z) {
        int i = 0;
        while (true) {
            if (i >= (this.balancedSnow ? 16 : 8)) {
                return;
            }
            spawn(flake, this.rand.nextFloat() < 0.2f);
            if (z) {
                float fSurface = surface(flake.x, flake.z);
                flake.y = fSurface + (this.rand.nextFloat() * (flake.y - fSurface));
            }
            float f = z ? flake.y : 3.1f;
            float f2 = this.vp[3] * flake.x;
            float[] fArr = this.vp;
            float f3 = f2 + (fArr[7] * f) + (fArr[11] * flake.z) + this.vp[15];
            float fRetention = WeatherPolicy.retention(f3, (this.sizePx * flake.size) / Math.max(1.0f, f3), true ^ this.balancedSnow);
            if (this.balancedSnow) {
                float f4 = this.vp[0] * flake.x;
                float[] fArr2 = this.vp;
                if (Math.abs(f4 + (fArr2[4] * f) + (fArr2[8] * flake.z) + this.vp[12]) > f3 * 1.13f) {
                    fRetention *= 0.2f;
                }
            }
            if (this.rand.nextFloat() < fRetention) {
                return;
            } else {
                i++;
            }
        }
    }

    void init(int i) {
        this.winter = i == 2;
        this.phase = 0;
        this.count = 0;
        this.travel = 0.0f;
        this.spin = 0.0f;
        this.clock.init();
    }

    private void resize(boolean z) {
        float fNextFloat;
        float fCentered;
        int i = this.count;
        int iCount = WeatherPolicy.count(this.winter, z);
        this.count = iCount;
        this.balancedSnow = this.winter && !z;
        boolean z2 = i != iCount;
        this.fullUpload = z2;
        if (z2) {
            this.clock.pause();
            while (i < this.count) {
                Flake flake = this.pool[i];
                flake.ground = !this.winter && i >= 225;
                if (this.winter) {
                    spawnSnow(flake, true);
                } else {
                    spawn(flake, i < 42);
                    if (flake.ground) {
                        int i2 = (i - 225) % 18;
                        float fCentered2 = (i2 * 2.4f) + centered(0.31f);
                        if (i < 375) {
                            fNextFloat = this.rand.nextFloat() * 7.4f;
                            fCentered = 1.4f;
                        } else {
                            fNextFloat = (((i2 * 7) % 18) * 0.31f) + 2.6f;
                            fCentered = centered(0.36f);
                        }
                        float f = fNextFloat + fCentered;
                        double d = fCentered2;
                        flake.x = ((float) Math.cos(d)) * f;
                        flake.z = ((float) Math.sin(d)) * f;
                        if (surface(flake.x, flake.z) > 0.01f) {
                            flake.z += (flake.z > 0.0f ? 1 : -1) * 1.27f;
                        }
                        flake.y = 0.012f;
                        flake.size *= 0.95f;
                    } else if (i < 42) {
                        flake.y = surface(flake.x, flake.z) + 0.009f;
                        flake.resting = true;
                        flake.age = this.rand.nextFloat() * 8.0f;
                    } else {
                        float fSurface = surface(flake.x, flake.z);
                        flake.y = fSurface + (this.rand.nextFloat() * (flake.y - fSurface));
                    }
                }
                i++;
            }
        }
    }

    float cover() {
        return this.clock.cover();
    }

    boolean frozen() {
        return this.clock.frozen;
    }

    boolean due(long j) {
        return this.clock.due(j);
    }

    void pause() {
        this.clock.pause();
        this.travel = 0.0f;
        this.spin = 0.0f;
    }

    boolean spareTime(long j) {
        return this.clock.spareTime(j);
    }

    boolean fresh() {
        return this.updatePoints;
    }

    void advance(long j, boolean z, Orbit orbit, int i, int i2) {
        this.vp = orbit.vp;
        this.sizePx = i / (orbit.lens[1] * 2.0f);
        resize(z);
        this.updatePoints = this.clock.advance(j, orbit.freezesWeather(), this.winter, z, i2);
        if (this.clock.frozen || this.clock.dt == 0.0f) {
            this.travel = 0.0f;
            this.spin = 0.0f;
            return;
        }
        this.travel += orbit.rotation();
        if (this.updatePoints) {
            float f = this.clock.dt;
            float fMax = Math.max(-344.0f, Math.min(344.0f, this.travel / Math.max(0.001f, f)));
            this.travel = 0.0f;
            float f2 = this.spin;
            this.spin = f2 + ((fMax - f2) * (1.0f - ((float) Math.exp((-f) / (Math.abs(fMax) > Math.abs(this.spin) ? 0.075f : 0.23f)))));
        }
    }

    private void snow(Flake flake, float f, float f2, float f3, float f4, boolean z, boolean z2) {
        if (flake.resting) {
            flake.age -= f * ((Math.abs(f2) * 2.5f) + 1.0f);
            if (flake.age <= 0.0f) {
                spawnSnow(flake, false);
                return;
            }
            return;
        }
        float f5 = (flake.seed * 0.42f) + 0.26f;
        if (!z2 || !flake.hasWind) {
            float f6 = (this.clock.elapsed * (1.4f + f5)) + flake.angle;
            flake.vx = ((float) Math.sin(f6)) * 0.19f;
            flake.vz = ((float) Math.cos(f6 * 0.78f)) * 0.16f;
            flake.hasWind = true;
        }
        flake.x += (f3 + flake.vx + (f2 * 0.055f)) * f;
        flake.z += (flake.vz + f4) * f;
        flake.y -= f * f5;
        float fSurface = surface(flake.x, flake.z);
        if (flake.y <= fSurface) {
            if (z && (flake.x < -0.9f || (Math.abs(flake.x) < 0.64f && Math.abs(flake.z) < 0.5f))) {
                spawnSnow(flake, false);
                return;
            }
            flake.y = 0.005f + fSurface;
            flake.age = fSurface > 0.1f ? (flake.seed * 6.28f) + 2.0f : 0.45f;
            flake.resting = true;
        }
    }

    private void fall(Flake flake, float f, boolean z) {
        float fSurface = surface(flake.x, flake.z);
        if (z && (flake.x < -0.9f || (Math.abs(flake.x) < 0.64f && Math.abs(flake.z) < 0.5f))) {
            fSurface = 0.0f;
        }
        if (flake.resting) {
            flake.age += f;
            if (flake.age > 27.0f) {
                spawn(flake, false);
                return;
            }
            flake.strain = Math.max(0.0f, flake.strain + ((((Math.abs(this.spin) * ((((float) Math.hypot(flake.x, flake.z)) * 0.44f) + 0.56f)) - 42.0f) - (flake.seed * 135.0f)) * f));
            if (fSurface != 0.0f && flake.strain <= (flake.seed * 13.0f) + 5.0f) {
                return;
            }
            flake.resting = false;
            float fMax = Math.max(-5.5f, Math.min(5.5f, this.spin * 0.01745f));
            float fAbs = Math.abs(fMax) * 0.24f;
            flake.vx = (flake.z * fMax * 0.45f) + (flake.x * fAbs);
            flake.vz = ((-fMax) * flake.x * 0.45f) + (fAbs * flake.z);
            flake.vy = (Math.abs(fMax) * 0.11f) + 0.21f;
        }
        float f2 = (this.clock.elapsed * 2.45f) + (flake.seed * 21.0f);
        float f3 = this.spin * 0.00131f;
        float f4 = -f;
        float fExp = 1.0f - ((float) Math.exp((flake.strain > 0.0f ? 1.45f : 3.2f) * f4));
        flake.vx += (((((((float) Math.sin((this.clock.elapsed * 0.7f) + flake.z)) * 0.15f) + 0.19f) + (((float) Math.sin(f2)) * 0.5f)) + (flake.z * f3)) - flake.vx) * fExp;
        flake.vz += (((((float) Math.cos(1.19f * f2)) * 0.36f) - (flake.x * f3)) - flake.vz) * fExp;
        flake.vy += ((((-0.29f) - (flake.size * 3.5f)) - (((float) Math.sin(2.0f * f2)) * 0.17f)) - flake.vy) * (1.0f - ((float) Math.exp(f4 * 5.7f)));
        flake.x += flake.vx * f;
        flake.z += flake.vz * f;
        flake.y += flake.vy * f;
        flake.angle += f * (flake.strain > 0.0f ? 5.5f : 1.8f) * ((float) Math.cos(f2 * 0.37f));
        float fSurface2 = surface(flake.x, flake.z);
        if (fSurface > 0.0f && fSurface2 > 0.6f && flake.y <= 0.017f + fSurface2 && flake.y >= fSurface2 - 0.09f && flake.strain == 0.0f && flake.vy <= 0.0f) {
            flake.y = fSurface2 + 0.009f;
            flake.age = 0.0f;
            flake.resting = true;
        }
        if (flake.y < 0.015f || Math.abs(flake.x) > 7.0f || Math.abs(flake.z) > 6.0f) {
            spawn(flake, this.rand.nextFloat() < 0.11f);
        }
    }

    private void move(BodyMotion bodyMotion) {
        Flake flake;
        int i;
        int i2;
        float f = this.clock.dt;
        float fCos = (((float) Math.cos(this.clock.elapsed * 0.61f)) * 0.09f) + 0.11f;
        float fSin = ((float) Math.sin(this.clock.elapsed * 0.3f)) * 0.07f;
        this.points.clear();
        this.packed = this.balancedSnow;
        boolean z = true;
        if (this.updatePoints) {
            this.phase ^= 1;
        }
        int i3 = (this.winter || this.fullUpload) ? this.count : 225;
        int i4 = 0;
        while (i4 < i3) {
            Flake flake2 = this.pool[i4];
            if (this.winter && this.updatePoints) {
                boolean z2 = (this.packed && SnowBudget.reuseWind((((this.vp[3] * flake2.x) + (this.vp[7] * flake2.y)) + (this.vp[11] * flake2.z)) + this.vp[15], flake2.size, this.phase + i4)) ? z : false;
                flake = flake2;
                i = i4;
                snow(flake2, f, this.spin * 0.01745f, fCos, fSin, bodyMotion.exposed, z2);
            } else {
                flake = flake2;
                i = i4;
                if (this.updatePoints && !flake.ground) {
                    fall(flake, f, bodyMotion.exposed);
                }
            }
            float fMin = flake.size;
            if (this.winter) {
                fMin *= flake.resting ? Math.min(1.0f, flake.age * 2.0f) * 0.62f : Math.min(1.0f, (6.2f - flake.y) * 2.0f);
            }
            this.points.put(flake.x).put(flake.y).put(flake.z).put(fMin);
            if (!this.packed) {
                FloatBuffer floatBufferPut = this.points.put(flake.angle);
                float f2 = flake.seed;
                if (flake.ground) {
                    i2 = 2;
                } else {
                    i2 = flake.resting ? 1 : 0;
                }
                floatBufferPut.put(f2 + i2);
            }
            i4 = i + 1;
            z = true;
        }
        this.points.flip();
        GLES30.glBindBuffer(34962, this.vbo[0]);
        GLES30.glBufferSubData(34962, 0, WeatherPolicy.bytes(i3, this.packed), this.points);
        this.fullUpload = false;
        GLES30.glBindBuffer(34962, 0);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    void draw(Orbit orbit, BodyMotion bodyMotion, int i, int i2, int i3, float f, float f2) {
        long jNanoTime = (this.balancedSnow && this.updatePoints) ? System.nanoTime() : 0L;
        if (this.updatePoints || this.fullUpload) {
            move(bodyMotion);
        }
        this.particleUs = jNanoTime != 0 ? (System.nanoTime() - jNanoTime) / 1000 : 0L;
        this.gl.use();
        this.gl.matrix("vp", orbit.vp);
        this.gl.integer("snow", this.winter ? 1 : 0);
        this.gl.scalar("sizePx", this.sizePx);
        this.gl.scalar("light", bodyMotion.value[10]);
        this.gl.scalar("time", this.clock.elapsed);
        this.gl.vec3("lamp", this.lamp);
        GLES30.glUniform2f(this.gl.u("ratio"), 1.0f / i2, 1.0f / i3);
        GLES30.glUniform2f(this.gl.u("extent"), f, f2);
        GLES30.glBindTexture(3553, i);
        GLES30.glEnable(3042);
        GLES30.glBlendFunc(770, 771);
        if (this.winter) {
            GLES30.glBindVertexArray(this.vao[this.packed ? (char) 3 : (char) 0]);
            GLES30.glDrawArrays(0, 0, this.count);
        } else {
            GLES30.glBindVertexArray(this.vao[2]);
            GLES30.glDrawArraysInstanced(4, 0, FALLEN_VERTICES, this.count - 225);
            GLES30.glBindVertexArray(this.vao[1]);
            GLES30.glDrawArraysInstanced(4, 0, FAN_VERTICES, 225);
        }
        GLES30.glBindVertexArray(0);
        GLES30.glBindBuffer(34962, 0);
        GLES30.glDisable(3042);
    }
}
