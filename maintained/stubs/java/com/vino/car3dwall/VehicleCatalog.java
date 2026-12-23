package com.vino.car3dwall;

import java.util.List;

/** Compile-time stub. */
final class VehicleCatalog {
    final String edition = "";
    final List<VehicleEntry> models = java.util.Collections.emptyList();
    final VehicleEntry defaultModel = null;

    VehicleCatalog(android.content.res.AssetManager assets) {
    }

    boolean selectable() {
        return false;
    }

    VehicleEntry restore(String id) {
        return defaultModel;
    }

    VehicleEntry fallback(VehicleEntry entry) {
        return null;
    }
}
