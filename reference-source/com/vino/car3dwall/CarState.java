package com.vino.car3dwall;

import java.util.Arrays;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class CarState {
    final String access;
    final int brake;
    final boolean canRequest;
    final int count;
    final int dayNightMode;
    final int daylight;
    final boolean fogProbe;
    final boolean frontFog;
    final String host;
    final int lamps;
    final boolean left;
    final boolean online;
    final int probeFrontFog;
    final int probeRearFog;
    final boolean rearFog;
    private final boolean rearFogHanOnly;
    final boolean reverse;
    final boolean right;
    final int side;
    final String stream;
    final boolean tyres;
    final long updated;
    static final String[] SIDES = {"frontLeft", "frontRight", "rearLeft", "rearRight"};
    static final CarState OFFLINE = new CarState(new JSONObject());
    final float[] position = new float[10];
    final float[] pressure = new float[4];
    final float[] temperature = new float[4];

    boolean hasPressure(int i) {
        return Float.isFinite(this.pressure[i]);
    }

    boolean hasTemperature(int i) {
        return Float.isFinite(this.temperature[i]);
    }

    boolean sameFogProbe(CarState carState) {
        return this.fogProbe == carState.fogProbe && this.probeFrontFog == carState.probeFrontFog && this.probeRearFog == carState.probeRearFog;
    }

    boolean sameStatus(CarState carState) {
        return this.host.equals(carState.host) && this.access.equals(carState.access) && this.stream.equals(carState.stream) && this.count == carState.count && this.canRequest == carState.canRequest;
    }

    boolean rearFogFor(String str) {
        return this.rearFog && (!this.rearFogHanOnly || "han-dmi-2023".equals(str));
    }

    boolean sameReadings(CarState carState) {
        return this.left == carState.left && this.right == carState.right && this.online == carState.online && this.lamps == carState.lamps && this.daylight == carState.daylight && this.side == carState.side && this.brake == carState.brake && this.frontFog == carState.frontFog && this.rearFog == carState.rearFog && this.rearFogHanOnly == carState.rearFogHanOnly && this.reverse == carState.reverse && this.dayNightMode == carState.dayNightMode && Arrays.equals(this.position, carState.position) && Arrays.equals(this.pressure, carState.pressure) && Arrays.equals(this.temperature, carState.temperature);
    }

    CarState(JSONObject jSONObject) {
        this.host = jSONObject.optString("host", "未连接");
        this.access = jSONObject.optString("access", "—");
        this.stream = jSONObject.optString("stream", "未订阅");
        this.updated = jSONObject.optLong("updated");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("fields");
        jSONObjectOptJSONObject = jSONObjectOptJSONObject == null ? new JSONObject() : jSONObjectOptJSONObject;
        int length = jSONObjectOptJSONObject.length();
        this.count = length;
        int i = 0;
        this.online = length > 0;
        this.canRequest = jSONObject.optBoolean("canRequest");
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("fogProbe");
        this.fogProbe = jSONObjectOptJSONObject2 != null && jSONObjectOptJSONObject2.length() > 0;
        this.probeFrontFog = jSONObjectOptJSONObject2 == null ? -1 : jSONObjectOptJSONObject2.optInt("light.frontFog", -1);
        String str = "light.rearFog";
        this.probeRearFog = jSONObjectOptJSONObject2 == null ? -1 : jSONObjectOptJSONObject2.optInt("light.rearFog", -1);
        int i2 = 0;
        boolean z = false;
        for (int i3 = 4; i2 < i3; i3 = 4) {
            String str2 = SIDES[i2];
            this.position[i2] = jSONObjectOptJSONObject.optInt("body.doors." + str2 + ".state");
            String str3 = str;
            this.position[i2 + 4] = ((float) jSONObjectOptJSONObject.optDouble("body.windows." + str2 + ".position", 0.0d)) * 0.01f;
            this.pressure[i2] = (float) jSONObjectOptJSONObject.optDouble("tyre." + str2 + ".pressure");
            this.temperature[i2] = (float) jSONObjectOptJSONObject.optDouble("tyre." + str2 + ".temperature");
            z |= hasPressure(i2) || hasTemperature(i2);
            i2++;
            str = str3;
        }
        String str4 = str;
        this.tyres = z;
        this.position[8] = jSONObjectOptJSONObject.optInt("body.tailgate.state");
        this.position[9] = jSONObjectOptJSONObject.optInt("body.sunroof.position") * 0.01f;
        boolean z2 = jSONObjectOptJSONObject.optInt("light.hazard") == 1;
        this.left = z2 || jSONObjectOptJSONObject.optInt("light.turnSignal.left") == 1;
        this.right = z2 || jSONObjectOptJSONObject.optInt("light.turnSignal.right") == 1;
        this.daylight = jSONObjectOptJSONObject.optInt("light.daytimeRunning", -1);
        this.side = jSONObjectOptJSONObject.optInt("light.side", -1);
        this.brake = jSONObjectOptJSONObject.optInt("light.brake", -1);
        this.frontFog = jSONObjectOptJSONObject.optInt("light.frontFog") == 1;
        this.rearFog = jSONObjectOptJSONObject.optInt(str4) == 1;
        this.rearFogHanOnly = jSONObject.optBoolean("rearFogHanOnly");
        this.reverse = jSONObjectOptJSONObject.optInt("driving.gear", -1) == 1;
        this.dayNightMode = jSONObjectOptJSONObject.optInt("display.dayNightMode");
        int iOptInt = jSONObjectOptJSONObject.optInt("light.highBeam", -1);
        int iOptInt2 = jSONObjectOptJSONObject.optInt("light.lowBeam", -1);
        if (iOptInt == 1) {
            i = 2;
        } else if (iOptInt2 == 1) {
            i = 1;
        } else if (iOptInt != 0 && iOptInt2 != 0) {
            i = -1;
        }
        this.lamps = i;
    }
}
