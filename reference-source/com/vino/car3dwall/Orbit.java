package com.vino.car3dwall;

import android.content.SharedPreferences;
import android.opengl.Matrix;
import android.view.MotionEvent;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class Orbit {
    static final float DEFAULT_SCALE = 0.8464f;
    private static final float MAX_ZOOM = 1.3f;
    private static final float MIN_ZOOM = 0.65f;
    private static final float PITCH_DECAY = 0.15f;
    private boolean cameraActive;
    private boolean dragMoved;
    private long exitInspection;
    private float flightMs;
    private long frameTime;
    private float fromInspection;
    private boolean gliding;
    private float goalPitch;
    private float goalYaw;
    private float goalZoom;
    private float homePitch;
    private long homeTime;
    private float homeYaw;
    private float homeZoom;
    private boolean inertiaFrame;
    private boolean inspecting;
    private float inspection;
    private long lastMove;
    private long lastTap;
    private float lastX;
    private float lastY;
    private float lastYaw;
    private boolean moved;
    private float pitch;
    private SharedPreferences prefs;
    private boolean pressed;
    private VehicleProfile profile;
    private float returnPitch;
    private float returnYaw;
    private float returnZoom;
    private boolean rotatingDrag;
    private boolean rotationFrame;
    private boolean rotationPending;
    private float savedPitch;
    private float savedYaw;
    private boolean singleMoved;
    private float span;
    private float tapX;
    private float tapY;
    private float travel;
    private float vx;
    private float vy;
    private float yaw;
    private float yawDecay;
    private float zoom = 1.0f;
    private float savedZoom = 1.0f;
    private final float[] wheelPt = new float[4];
    final float[] vp = new float[16];
    final float[] basis = new float[9];
    final float[] eye = new float[3];
    final float[] lens = new float[4];
    private final float[] view = new float[16];
    private final float[] projection = new float[16];

    static float tyreCenter(boolean z, int i, int i2) {
        return (z || i < i2) ? 0.5f : 0.405f;
    }

    static float tyreScale(boolean z, int i, int i2) {
        return (z || i < i2) ? 0.95f : 0.72f;
    }

    boolean labels() {
        return this.inspecting && this.homeTime == 0;
    }

    boolean inspecting() {
        return this.inspecting;
    }

    float rotation() {
        return this.travel;
    }

    private boolean hit(float f, float f2, int i, int i2) {
        for (VehicleProfile.Wheel wheel : this.profile.wheelList) {
            if (this.eye[2] * wheel.z >= 0.0f) {
                Matrix.multiplyMV(this.wheelPt, 0, this.vp, 0, new float[]{wheel.x, wheel.y, wheel.z * 1.09f, 1.0f}, 0);
                float f3 = i2;
                float f4 = this.lens[1] * 2.0f;
                float[] fArr = this.wheelPt;
                float f5 = fArr[3];
                if (Math.hypot(f - ((((fArr[0] / f5) + 1.0f) * i) * 0.5f), f2 - (((1.0f - (fArr[1] / f5)) * f3) * 0.5f)) < Math.max(26.0f, (0.43f * f3) / (f4 * f5))) {
                    return true;
                }
            }
        }
        return false;
    }

    Orbit(VehicleProfile vehicleProfile, SharedPreferences sharedPreferences) {
        this.profile = vehicleProfile;
        float f = vehicleProfile.yaw;
        this.lastYaw = f;
        this.yaw = f;
        this.pitch = vehicleProfile.pitch;
        this.savedYaw = normalizeYaw(this.yaw);
        this.savedPitch = this.pitch;
        restore(sharedPreferences);
    }

    private static float clamp(float f, float f2, float f3) {
        return Math.min(f3, Math.max(f2, f));
    }

    private static float smooth(float f) {
        float fClamp = clamp(f, 0.0f, 1.0f);
        return fClamp * fClamp * (3.0f - (fClamp * 2.0f));
    }

    private static float normalizeYaw(float f) {
        float fIEEEremainder = (float) Math.IEEEremainder(f, 360.0d);
        return fIEEEremainder < 0.0f ? fIEEEremainder + 360.0f : fIEEEremainder;
    }

    private static float number(Object obj, float f) {
        if (!(obj instanceof Number)) {
            return f;
        }
        float fFloatValue = ((Number) obj).floatValue();
        return Float.isFinite(fFloatValue) ? fFloatValue : f;
    }

    private static boolean sameYaw(float f, float f2) {
        return Math.abs((float) Math.IEEEremainder((double) (f - f2), 360.0d)) < 1.0E-4f;
    }

    private String key(String str) {
        return "view." + this.profile.id + "." + str;
    }

    synchronized void restore(SharedPreferences sharedPreferences) {
        if (sharedPreferences != null) {
            if (this.prefs == null) {
                this.prefs = sharedPreferences;
                Map<String, ?> all = sharedPreferences.getAll();
                float fNormalizeYaw = normalizeYaw(number(all.get(key("yaw")), this.profile.yaw));
                this.lastYaw = fNormalizeYaw;
                this.yaw = fNormalizeYaw;
                this.pitch = clamp(number(all.get(key("pitch")), this.profile.pitch), 0.0f, 90.0f);
                this.zoom = clamp(number(all.get(key("zoom")), 1.0f), MIN_ZOOM, MAX_ZOOM);
                this.savedYaw = normalizeYaw(this.yaw);
                this.savedPitch = this.pitch;
                this.savedZoom = this.zoom;
            }
        }
    }

    private void savePose() {
        if (this.prefs == null) {
            return;
        }
        float fNormalizeYaw = normalizeYaw(this.yaw);
        if (!sameYaw(fNormalizeYaw, this.savedYaw) || Math.abs(this.pitch - this.savedPitch) >= 1.0E-4f || Math.abs(this.zoom - this.savedZoom) >= 1.0E-5f) {
            this.prefs.edit().putFloat(key("yaw"), fNormalizeYaw).putFloat(key("pitch"), this.pitch).putFloat(key("zoom"), this.zoom).apply();
            this.savedYaw = fNormalizeYaw;
            this.savedPitch = this.pitch;
            this.savedZoom = this.zoom;
        }
    }

    private void clearPose() {
        this.savedYaw = normalizeYaw(this.profile.yaw);
        this.savedPitch = this.profile.pitch;
        this.savedZoom = 1.0f;
        SharedPreferences sharedPreferences = this.prefs;
        if (sharedPreferences != null) {
            sharedPreferences.edit().remove(key("yaw")).remove(key("pitch")).remove(key("zoom")).apply();
        }
    }

    boolean freezesWeather() {
        return this.rotationFrame;
    }

    boolean inertia() {
        return this.inertiaFrame;
    }

    synchronized boolean cameraMoving() {
        return this.cameraActive;
    }

    synchronized boolean isAtHome() {
        return !this.inspecting && this.inspection == 0.0f && this.homeTime == 0 && this.exitInspection == 0 && !this.gliding && Math.abs((float) Math.IEEEremainder((double) (this.yaw - this.profile.yaw), 360.0d)) < 0.05f && Math.abs(this.pitch - this.profile.pitch) < 0.05f && Math.abs(this.zoom - 1.0f) < 0.005f;
    }

    private void stopMotion() {
        this.rotationPending = false;
        this.rotatingDrag = false;
        this.dragMoved = false;
        this.singleMoved = false;
        this.moved = false;
        this.pressed = false;
        this.gliding = false;
        this.vy = 0.0f;
        this.vx = 0.0f;
        this.homeTime = 0L;
    }

    synchronized void stop() {
        boolean z = !this.inspecting && this.homeTime == 0 && this.exitInspection == 0;
        stopMotion();
        if (z) {
            savePose();
        }
    }

    synchronized void reset(long j) {
        clearPose();
        if (!isAtHome()) {
            flyTo(j, this.profile.yaw, this.profile.pitch, 1.0f, false);
        }
    }

    private void flyTo(long j, float f, float f2, float f3, boolean z) {
        stopMotion();
        this.fromInspection = this.inspection;
        this.exitInspection = 0L;
        this.inspecting = z;
        this.goalYaw = f;
        this.goalPitch = f2;
        this.goalZoom = f3;
        float fIEEEremainder = (float) Math.IEEEremainder(f - this.yaw, 360.0d);
        if (fIEEEremainder == 180.0f) {
            fIEEEremainder = -180.0f;
        }
        this.homeYaw = this.goalYaw - fIEEEremainder;
        this.flightMs = (Math.abs(fIEEEremainder) * 2.6f) + 820.0f;
        this.homePitch = this.pitch;
        this.homeZoom = this.zoom;
        this.homeTime = j;
    }

    private void inspect(long j) {
        stop();
        this.returnYaw = this.yaw;
        this.returnPitch = this.pitch;
        this.returnZoom = this.zoom;
        flyTo(j, -90.0f, 90.0f, 0.9f, true);
    }

    private void leaveInspection(long j) {
        flyTo(j, this.returnYaw, this.returnPitch, this.returnZoom, false);
    }

    synchronized boolean touch(MotionEvent motionEvent, int i, int i2, boolean z) {
        int actionMasked = motionEvent.getActionMasked();
        long eventTime = motionEvent.getEventTime();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if (actionMasked == 0) {
            if (!this.inspecting) {
                stop();
            }
            this.pressed = true;
            this.singleMoved = false;
            this.lastX = x;
            this.lastY = y;
            this.lastMove = eventTime;
            return false;
        }
        long j = 0;
        if (actionMasked == 1) {
            this.rotatingDrag = false;
            this.pressed = false;
            if (!this.moved) {
                long j2 = this.lastTap;
                boolean z2 = j2 != 0 && eventTime - j2 < 430 && Math.hypot((double) (x - this.tapX), (double) (y - this.tapY)) < 26.0d;
                if (!z2 && this.inspecting) {
                    leaveInspection(eventTime);
                } else if (!z2 && z && hit(x, y, i, i2)) {
                    inspect(eventTime);
                } else if (z2 && !this.inspecting) {
                    reset(eventTime);
                }
                if (!z2) {
                    j = eventTime;
                }
                this.lastTap = j;
                this.tapX = x;
                this.tapY = y;
            } else {
                float fExp = (float) Math.exp((-Math.max(0L, (eventTime - this.lastMove) - 20)) / 35.0d);
                float f = this.vx * fExp;
                this.vx = f;
                this.vy *= fExp;
                this.yawDecay = (smooth((Math.abs(f) - 35.0f) / 385.0f) * 0.12f) + 0.115f;
                boolean z3 = Math.hypot((double) this.vx, (double) this.vy) > 3.0d;
                this.gliding = z3;
                this.frameTime = eventTime;
                if (!z3) {
                    savePose();
                }
            }
            return true;
        }
        if (actionMasked != 2) {
            if (actionMasked == 3) {
                this.lastTap = 0L;
                stop();
                return true;
            }
            if (actionMasked == 5) {
                this.inspecting = false;
                this.homeTime = 0L;
                this.moved = true;
                this.lastTap = 0L;
                this.vy = 0.0f;
                this.vx = 0.0f;
                this.rotationPending = false;
                this.rotatingDrag = false;
                this.singleMoved = false;
                this.span = gap(motionEvent);
                return true;
            }
            if (actionMasked != 6) {
                return false;
            }
            int i3 = motionEvent.getActionIndex() == 0 ? 1 : 0;
            this.lastX = motionEvent.getX(i3);
            this.lastY = motionEvent.getY(i3);
            this.lastMove = eventTime;
            this.vy = 0.0f;
            this.vx = 0.0f;
            this.singleMoved = false;
            if (motionEvent.getPointerCount() > 2) {
                int i4 = motionEvent.getActionIndex() == 0 ? 1 : 0;
                int i5 = motionEvent.getActionIndex() < 2 ? 2 : 1;
                this.span = (float) Math.hypot(motionEvent.getX(i4) - motionEvent.getX(i5), motionEvent.getY(i4) - motionEvent.getY(i5));
            }
            return false;
        }
        if (!this.pressed) {
            return false;
        }
        if (motionEvent.getPointerCount() > 1) {
            float fGap = gap(motionEvent);
            float fClamp = clamp((this.zoom * fGap) / Math.max(this.span, 1.0f), MIN_ZOOM, MAX_ZOOM);
            if (Math.abs(fClamp - this.zoom) > 1.0E-5f) {
                this.dragMoved = true;
            }
            this.zoom = fClamp;
            this.span = fGap;
            return true;
        }
        if (!this.singleMoved && Math.hypot(x - this.lastX, y - this.lastY) < 6.0d) {
            return false;
        }
        this.lastTap = 0L;
        this.inspecting = false;
        this.homeTime = 0L;
        this.moved = true;
        this.singleMoved = true;
        float fSqrt = 1.0f / ((float) Math.sqrt(this.zoom));
        float f2 = (((this.lastX - x) * 300.0f) / i) * fSqrt;
        float f3 = fSqrt * (((y - this.lastY) * 132.0f) / i2);
        if (Math.abs(f2) > 1.0E-5f || Math.abs(clamp(this.pitch + f3, 0.0f, 90.0f) - this.pitch) > 1.0E-5f) {
            this.rotationPending = true;
            this.rotatingDrag = true;
            this.dragMoved = true;
        }
        float fMax = Math.max(0.004f, (eventTime - this.lastMove) * 0.001f);
        float fExp2 = 1.0f - ((float) Math.exp(((double) (-fMax)) / 0.04d));
        this.vx += (clamp(f2 / fMax, -540.0f, 540.0f) - this.vx) * fExp2;
        this.vy += (clamp(f3 / fMax, -160.0f, 160.0f) - this.vy) * fExp2;
        this.yaw = (this.yaw + f2) % 360.0f;
        float fClamp2 = clamp(this.pitch + f3, 0.0f, 90.0f);
        this.pitch = fClamp2;
        if (fClamp2 == 0.0f || fClamp2 == 90.0f) {
            this.vy = 0.0f;
        }
        this.lastX = x;
        this.lastY = y;
        this.lastMove = eventTime;
        return true;
    }

    private static float gap(MotionEvent motionEvent) {
        return (float) Math.hypot(motionEvent.getX(0) - motionEvent.getX(1), motionEvent.getY(0) - motionEvent.getY(1));
    }

    synchronized boolean held() {
        return this.pressed;
    }

    synchronized boolean update(long j, int i, int i2, Desk desk, boolean z) {
        boolean z2;
        float fLeft;
        boolean z3;
        if (this.inspecting && !desk.state.tyres) {
            leaveInspection(j);
        }
        boolean z4 = this.dragMoved || this.gliding || this.homeTime != 0 || this.exitInspection != 0;
        boolean z5 = this.gliding;
        this.inertiaFrame = z5;
        this.rotationFrame = this.pressed && (this.rotationPending || this.rotatingDrag);
        this.rotationPending = false;
        this.dragMoved = false;
        long j2 = this.homeTime;
        if (j2 != 0) {
            float fClamp = clamp((j - j2) / this.flightMs, 0.0f, 1.0f);
            float f = fClamp * fClamp * fClamp * ((((6.0f * fClamp) - 15.0f) * fClamp) + 10.0f);
            float f2 = this.homeYaw;
            this.yaw = f2 + ((this.goalYaw - f2) * f);
            float f3 = this.homePitch;
            this.pitch = f3 + ((this.goalPitch - f3) * f);
            float f4 = this.homeZoom;
            this.zoom = f4 + ((this.goalZoom - f4) * f);
            float f5 = this.fromInspection;
            this.inspection = f5 + (((this.inspecting ? 1.0f : 0.0f) - f5) * f);
            if (fClamp == 1.0f) {
                this.homeTime = 0L;
            }
        } else if (z5) {
            float f6 = -(Math.max(0L, j - this.frameTime) * 0.001f);
            float fExp = (float) Math.exp(f6 / this.yawDecay);
            float fExp2 = (float) Math.exp(f6 / PITCH_DECAY);
            this.yaw = (this.yaw + ((this.vx * this.yawDecay) * (1.0f - fExp))) % 360.0f;
            float fClamp2 = clamp(this.pitch + (this.vy * PITCH_DECAY * (1.0f - fExp2)), 0.0f, 90.0f);
            this.pitch = fClamp2;
            float f7 = this.vx * fExp;
            this.vx = f7;
            float f8 = (fClamp2 == 0.0f || fClamp2 == 90.0f) ? 0.0f : this.vy * fExp2;
            this.vy = f8;
            this.frameTime = j;
            this.gliding = Math.hypot((double) f7, (double) f8) > 1.1d;
        }
        if (this.homeTime == 0 && !this.inspecting) {
            float f9 = this.inspection;
            if (f9 > 0.0f) {
                if (this.exitInspection == 0) {
                    this.exitInspection = j;
                    this.fromInspection = f9;
                }
                float fMax = Math.max(0.0f, this.fromInspection - ((j - this.exitInspection) * 0.0032f));
                this.inspection = fMax;
                if (fMax == 0.0f) {
                    this.exitInspection = 0L;
                }
            }
        }
        boolean z6 = (!this.gliding && this.homeTime == 0 && this.exitInspection == 0) ? false : true;
        if (z4 && !z6 && !this.pressed && !this.inspecting) {
            savePose();
        }
        this.cameraActive = z4;
        this.travel = (float) Math.IEEEremainder(this.yaw - this.lastYaw, 360.0d);
        float f10 = this.yaw;
        this.lastYaw = f10;
        double radians = Math.toRadians(f10);
        double radians2 = Math.toRadians(this.pitch);
        double radians3 = Math.toRadians(this.profile.pitch);
        float fSin = (float) Math.sin(radians);
        float fCos = (float) Math.cos(radians);
        float fSin2 = (float) Math.sin(radians2);
        float fCos2 = (float) Math.cos(radians2);
        float f11 = this.profile.distance;
        double d = fSin2;
        float fSqrt = (float) ((0.66d * d) + Math.sqrt((((double) (f11 * f11)) - ((((double) f11) * 1.32d) * Math.sin(radians3))) + (0.43560000000000004d * d * d)));
        float[] fArr = this.basis;
        fArr[0] = fCos;
        float f12 = 0.0f;
        fArr[1] = 0.0f;
        fArr[2] = -fSin;
        float f13 = -fSin2;
        fArr[3] = f13 * fSin;
        fArr[4] = fCos2;
        fArr[5] = f13 * fCos;
        fArr[6] = fCos2 * fSin;
        fArr[7] = fSin2;
        fArr[8] = fCos2 * fCos;
        Matrix.setIdentityM(this.view, 0);
        int i3 = 0;
        while (i3 < 3) {
            this.eye[i3] = (this.basis[i3 + 6] * fSqrt) + (i3 == 1 ? this.profile.center : f12);
            for (int i4 = 0; i4 < 3; i4++) {
                this.view[(i3 * 4) + i4] = this.basis[(i4 * 3) + i3];
            }
            i3++;
            f12 = 0.0f;
        }
        float[] fArr2 = this.view;
        float[] fArr3 = this.eye;
        Matrix.translateM(fArr2, 0, -fArr3[0], -fArr3[1], -fArr3[2]);
        if (i > i2) {
            z2 = z;
            fLeft = (desk.reveal * (desk.left(i, i2, z2) + (desk.panelWidth() * desk.panelScale(i, i2, z2)))) / i;
        } else {
            z2 = z;
            fLeft = 0.0f;
        }
        float f14 = i;
        float f15 = 1.0f - fLeft;
        float fMax2 = Math.max(1.0f, f14 * f15);
        float f16 = i2;
        float fSmooth = smooth(((fMax2 / f16) - 0.85f) / 0.6f) * (1.0f - this.inspection);
        z3 = z6;
        float fMax3 = Math.max(((i < i2 ? 5.32f : 6.1f) * f16) / fMax2, (((smooth((this.pitch - 12.0f) / 68.0f) * 2.46f) + 3.58f) * f16) / Math.max(1.0f, f16 - Math.min(68.0f, f16 * 0.125f)));
        float fMax4 = Math.max(((i < i2 ? 5.95f : 6.78f) * f16) / f14, 4.45f) / ((this.profile.scale * 0.9f) * tyreScale(z2, i, i2));
        float f17 = fMax3 / (this.zoom * DEFAULT_SCALE);
        float f18 = this.inspection;
        float f19 = ((f17 * (1.0f - f18)) + (fMax4 * f18)) * ((0.16f * fSmooth) + 1.0f);
        float fSmooth2 = smooth((this.pitch - 5.0f) / 27.0f) * 0.087f * (1.0f - smooth((this.pitch - 38.0f) / 46.0f));
        float[] fArr4 = this.lens;
        float f20 = f19 / (f11 * 2.0f);
        fArr4[1] = f20;
        fArr4[0] = (f20 * f14) / f16;
        fArr4[2] = (fSmooth2 * 2.0f * (1.0f - this.inspection)) + ((1.0f - (tyreCenter(z2, i, i2) * 2.0f)) * this.inspection);
        this.lens[3] = Math.min(0.068f, this.eye[1] * 0.031f);
        float[] fArr5 = this.projection;
        float[] fArr6 = this.lens;
        float f21 = fArr6[0];
        float f22 = fArr6[1];
        Matrix.frustumM(fArr5, 0, (-f21) * 0.1f, f21 * 0.1f, (-f22) * 0.1f, f22 * 0.1f, 0.1f, 240.0f);
        float[] fArr7 = this.projection;
        fArr7[8] = ((-fLeft) + ((((((fSin * 0.51f) * fCos) * fCos2) * f16) / (f19 * f14)) * 2.0f)) - ((f15 * 0.07f) * fSmooth);
        fArr7[9] = -this.lens[2];
        Matrix.multiplyMM(this.vp, 0, fArr7, 0, this.view, 0);
        return z3;
    }
}
