package com.vino.car3dwall;

import android.content.res.AssetManager;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: VehicleSource.java */
/* JADX INFO: loaded from: classes.dex */
final class VehicleCatalog {
    final VehicleEntry defaultModel;
    final String edition;
    final VehicleEntry fallbackModel;
    final List<VehicleEntry> models;

    VehicleCatalog(AssetManager assetManager) throws JSONException, IOException {
        JSONObject jSONObject = new JSONObject(Assets.text(assetManager, "catalog.json"));
        this.edition = jSONObject.getString("edition");
        JSONArray jSONArray = jSONObject.getJSONArray("models");
        this.models = new ArrayList(jSONArray.length());
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObject2 = jSONArray.getJSONObject(i);
            this.models.add(new VehicleEntry(jSONObject2.getString("id"), jSONObject2.getString("name"), jSONObject2.getString("prefix")));
        }
        this.defaultModel = require(jSONObject.getString("defaultModel"));
        String strOptString = jSONObject.isNull("fallbackModel") ? null : jSONObject.optString("fallbackModel", null);
        this.fallbackModel = strOptString != null ? byId(strOptString) : null;
    }

    boolean selectable() {
        return this.models.size() > 1;
    }

    VehicleEntry byId(String str) {
        for (VehicleEntry vehicleEntry : this.models) {
            if (vehicleEntry.id.equals(str)) {
                return vehicleEntry;
            }
        }
        return null;
    }

    private VehicleEntry require(String str) {
        VehicleEntry vehicleEntryById = byId(str);
        if (vehicleEntryById != null) {
            return vehicleEntryById;
        }
        throw new IllegalStateException("Missing catalog model: " + str);
    }

    VehicleEntry restore(String str) {
        VehicleEntry vehicleEntryById = byId(str);
        return vehicleEntryById != null ? vehicleEntryById : this.defaultModel;
    }

    VehicleEntry fallback(VehicleEntry vehicleEntry) {
        VehicleEntry vehicleEntry2 = this.fallbackModel;
        if (vehicleEntry2 == null || vehicleEntry == vehicleEntry2) {
            return null;
        }
        return vehicleEntry2;
    }
}
