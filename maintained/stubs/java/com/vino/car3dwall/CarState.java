package com.vino.car3dwall;

import org.json.JSONObject;

/** Compile-time stub for the shipped CarState implementation. */
final class CarState {
    static final CarState OFFLINE = new CarState(new JSONObject());
    final String host = "";
    final String access = "";
    final String stream = "";
    final int count = 0;
    final boolean canRequest = false;
    final boolean online = false;
    final boolean tyres = false;
    final int dayNightMode = 0;
    final int position = 0;
    final int brake = 0;
    final int lamps = 0;
    final int side = 0;
    final int daylight = 0;
    final int updated = 0;
    final boolean left = false;
    final boolean right = false;
    final boolean reverse = false;
    final boolean frontFog = false;
    final boolean rearFog = false;
    final boolean fogProbe = false;
    final float[] pressure = new float[4];
    final float[] temperature = new float[4];
    final float[] positionData = new float[10];

    CarState(JSONObject o) {
    }

    boolean hasPressure(int i) {
        return false;
    }

    boolean hasTemperature(int i) {
        return false;
    }

    boolean sameFogProbe(CarState other) {
        return true;
    }

    boolean sameStatus(CarState other) {
        return true;
    }

    boolean rearFogFor(String id) {
        return false;
    }

    boolean sameReadings(CarState other) {
        return true;
    }
}
