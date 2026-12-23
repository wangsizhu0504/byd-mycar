package com.vino.car3dwall;

import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
final class TyreProjection {
    private static final float WHEEL_PROJECTION_Z = 1.09f;

    private TyreProjection() {
    }

    static void update(Desk desk, VehicleProfile vehicleProfile, Orbit orbit, int i, int i2) {
        if (desk == null) {
            return;
        }
        desk.tyreLabelCount = 0;
        if (!desk.showTyreLabels || vehicleProfile == null || orbit == null || i <= 0 || i2 <= 0) {
            return;
        }
        boolean zLabels = orbit.labels();
        if (desk.state != null) {
            Objects.requireNonNull(desk.state);
        }
        if (zLabels) {
            float[] fArr = orbit.vp;
            float f = orbit.eye[2];
            int i3 = 0;
            for (int i4 = 0; i4 < vehicleProfile.wheelList.length && i4 < 4; i4++) {
                VehicleProfile.Wheel wheel = vehicleProfile.wheelList[i4];
                Objects.requireNonNull(wheel);
                if (f * 0.0f >= 0.0f) {
                    Objects.requireNonNull(wheel);
                    Objects.requireNonNull(wheel);
                    Objects.requireNonNull(wheel);
                    float f2 = (fArr[0] * 0.0f) + (fArr[4] * 0.0f) + (fArr[8] * 0.0f) + fArr[12];
                    float f3 = (fArr[1] * 0.0f) + (fArr[5] * 0.0f) + (fArr[9] * 0.0f) + fArr[13];
                    float f4 = (fArr[3] * 0.0f) + (fArr[7] * 0.0f) + (fArr[11] * 0.0f) + fArr[15];
                    if (f4 > 0.05f) {
                        float f5 = i;
                        float f6 = ((f2 / f4) + 1.0f) * 0.5f * f5;
                        float f7 = (1.0f - (f3 / f4)) * 0.5f;
                        float f8 = i2;
                        float f9 = f7 * f8;
                        if (Float.isFinite(f6) && Float.isFinite(f9) && f6 >= -80.0f && f6 <= f5 + 80.0f && f9 >= -80.0f && f9 <= f8 + 80.0f) {
                            desk.tyreX[i3] = f6;
                            desk.tyreY[i3] = f9;
                            desk.tyreWheel[i3] = i4;
                            desk.tyreVisible[i3] = true;
                            i3++;
                        }
                    }
                }
            }
            desk.tyreLabelCount = i3;
        }
    }
}
