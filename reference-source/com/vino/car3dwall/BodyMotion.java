package com.vino.car3dwall;

import android.opengl.Matrix;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.function.ToIntFunction;

/* JADX INFO: loaded from: classes.dex */
final class BodyMotion extends BodyPose {
    final float[] identity;
    private final List<VehicleProfile.Motion> motions;
    final List<List<Slice>> sections = new ArrayList();
    final float[][] transforms;
    private final int trunkMotion;

    static final class Slice {
        final int count;
        final int first;
        final int part;

        Slice(int i, int i2, int i3) {
            this.part = i;
            this.first = i2;
            this.count = i3;
        }
    }

    BodyMotion(VehicleProfile vehicleProfile, boolean z) {
        float[] fArr = new float[16];
        this.identity = fArr;
        Matrix.setIdentityM(fArr, 0);
        float[] fArr2 = this.value;
        float[] fArr3 = this.goal;
        float f = z ? 1.0f : 0.0f;
        fArr3[10] = f;
        fArr2[10] = f;
        List<VehicleProfile.Motion> list = vehicleProfile.motions;
        this.motions = list;
        this.transforms = (float[][]) Array.newInstance((Class<?>) Float.TYPE, list.size(), 16);
        for (int i = 0; i < vehicleProfile.meshes.size(); i++) {
            this.sections.add(new ArrayList());
        }
        int i2 = -1;
        for (int i3 = 0; i3 < this.motions.size(); i3++) {
            VehicleProfile.Motion motion = this.motions.get(i3);
            Matrix.setIdentityM(this.transforms[i3], 0);
            i2 = "Trunk".equals(motion.key) ? i3 : i2;
            for (VehicleProfile.Slice slice : motion.slices) {
                this.sections.get(slice.mesh).add(new Slice(i3, slice.start, slice.count));
            }
        }
        this.trunkMotion = i2;
        Iterator<List<Slice>> it = this.sections.iterator();
        while (it.hasNext()) {
            it.next().sort(Comparator.comparingInt(new ToIntFunction() { // from class: com.vino.car3dwall.BodyMotion$$ExternalSyntheticLambda0
                @Override // java.util.function.ToIntFunction
                public final int applyAsInt(Object obj) {
                    return ((BodyMotion.Slice) obj).first;
                }
            }));
        }
    }

    float[] partTransform(String str) {
        int i;
        return (!"trunk".equals(str) || (i = this.trunkMotion) < 0) ? this.identity : this.transforms[i];
    }

    @Override // com.vino.car3dwall.BodyPose
    boolean step(CarState carState, boolean z, long j) {
        boolean zStep = super.step(carState, z, j);
        for (int i = 0; i < this.motions.size(); i++) {
            VehicleProfile.Motion motion = this.motions.get(i);
            float[] fArr = this.transforms[i];
            float[] fArr2 = motion.pivot;
            Matrix.setIdentityM(fArr, 0);
            float f = this.value[motion.stateIndex];
            Matrix.translateM(fArr, 0, fArr2[0], fArr2[1], fArr2[2]);
            if ("sunroof".equals(motion.type)) {
                float fMin = Math.min(1.0f, f / motion.tilt);
                Matrix.translateM(fArr, 0, motion.slide * f, motion.lift * fMin, 0.0f);
                Matrix.rotateM(fArr, 0, motion.angle * fMin, motion.axis[0], motion.axis[1], motion.axis[2]);
            } else {
                Matrix.rotateM(fArr, 0, motion.angle * f, motion.axis[0], motion.axis[1], motion.axis[2]);
            }
            Matrix.translateM(fArr, 0, -fArr2[0], -fArr2[1], -fArr2[2]);
        }
        return zStep;
    }
}
