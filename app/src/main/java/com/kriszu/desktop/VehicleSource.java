package com.kriszu.desktop;

import java.io.IOException;
import java.io.InputStream;
import org.json.JSONException;

interface VehicleSource {
    InputStream open(VehicleAsset vehicleAsset, int i) throws IOException;

    VehicleProfile profile() throws JSONException, IOException;
}
