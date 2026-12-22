package com.vino.car3dwall;

import java.io.IOException;
import java.io.InputStream;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
interface VehicleSource {
    InputStream open(VehicleAsset vehicleAsset, int i) throws IOException;

    VehicleProfile profile() throws JSONException, IOException;
}
