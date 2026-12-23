package com.kriszu.desktop;

/**
 * Projects the visible wheel centers from Orbit's current view-projection
 * matrix into screen pixels. The result is stored on Desk so the lightweight
 * per-wheel HUD overlay can stay anchored to the tyres while the camera moves.
 */
final class TyreProjection {
    private static final float WHEEL_PROJECTION_Z = 1.09f;

    private TyreProjection() {
    }

    static void update(Desk desk, VehicleProfile profile, Orbit orbit, int width, int height) {
        if (desk == null) return;
        desk.tyreLabelCount = 0;
        if (!desk.showTyreLabels || profile == null || orbit == null || width <= 0 || height <= 0) {
            return;
        }
        boolean inspecting = orbit.labels();
        boolean hasData = desk.state != null && desk.state.tyres;
        if (!inspecting && !hasData) {
            return;
        }
        float[] vp = orbit.vp;
        float eyeZ = orbit.eye[2];
        int count = 0;
        for (int i = 0; i < profile.wheelList.length && i < 4; i++) {
            VehicleProfile.Wheel wheel = profile.wheelList[i];
            if (eyeZ * wheel.z < 0f) {
                continue;
            }
            float x = wheel.x;
            float y = wheel.y;
            float z = wheel.z * WHEEL_PROJECTION_Z;
            float px = vp[0] * x + vp[4] * y + vp[8] * z + vp[12];
            float py = vp[1] * x + vp[5] * y + vp[9] * z + vp[13];
            float pw = vp[3] * x + vp[7] * y + vp[11] * z + vp[15];
            if (pw <= 0.05f) {
                continue;
            }
            float sx = (px / pw + 1f) * 0.5f * width;
            float sy = (1f - py / pw) * 0.5f * height;
            if (!Float.isFinite(sx) || !Float.isFinite(sy)) {
                continue;
            }
            if (sx < -80f || sx > width + 80f || sy < -80f || sy > height + 80f) {
                continue;
            }
            desk.tyreX[count] = sx;
            desk.tyreY[count] = sy;
            desk.tyreWheel[count] = i;
            desk.tyreVisible[count] = true;
            count++;
        }
        desk.tyreLabelCount = count;
    }
}
