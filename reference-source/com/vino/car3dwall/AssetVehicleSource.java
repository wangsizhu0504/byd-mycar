package com.vino.car3dwall;

import android.content.res.AssetManager;
import java.io.IOException;
import java.io.InputStream;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: VehicleSource.java */
/* JADX INFO: loaded from: classes.dex */
final class AssetVehicleSource implements VehicleSource {
    private final AssetManager assets;
    final VehicleEntry model;

    AssetVehicleSource(AssetManager assetManager, VehicleEntry vehicleEntry) {
        this.assets = assetManager;
        this.model = vehicleEntry;
    }

    @Override // com.vino.car3dwall.VehicleSource
    public VehicleProfile profile() throws JSONException, IOException {
        VehicleProfile vehicleProfile = new VehicleProfile(new JSONObject(Assets.text(this.assets, this.model.prefix + "profile.json")));
        if (this.model.id.equals(vehicleProfile.id) && vehicleProfile.version == 2) {
            return vehicleProfile;
        }
        throw new IOException("Mismatched vehicle profile");
    }

    /* JADX INFO: renamed from: com.vino.car3dwall.AssetVehicleSource$1, reason: invalid class name */
    /* JADX INFO: compiled from: VehicleSource.java */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$vino$car3dwall$VehicleAsset;

        static {
            int[] iArr = new int[VehicleAsset.values().length];
            $SwitchMap$com$vino$car3dwall$VehicleAsset = iArr;
            try {
                iArr[VehicleAsset.MAP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$VehicleAsset[VehicleAsset.GEOMETRY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$VehicleAsset[VehicleAsset.SHADOW.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$VehicleAsset[VehicleAsset.HEIGHT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    @Override // com.vino.car3dwall.VehicleSource
    public InputStream open(VehicleAsset vehicleAsset, int i) throws IOException {
        int i2 = AnonymousClass1.$SwitchMap$com$vino$car3dwall$VehicleAsset[vehicleAsset.ordinal()];
        if (i2 == 1) {
            return this.assets.open(this.model.prefix + "map" + i + ".png");
        }
        if (i2 == 2) {
            return this.assets.open(this.model.prefix + "geometry.bin");
        }
        if (i2 == 3) {
            return this.assets.open(this.model.prefix + "shadow.bin");
        }
        if (i2 == 4) {
            return this.assets.open(this.model.prefix + "height.bin");
        }
        throw new AssertionError(vehicleAsset);
    }
}
