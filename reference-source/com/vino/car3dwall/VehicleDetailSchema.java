package com.vino.car3dwall;

import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class VehicleDetailSchema {
    private static final String CONTEXT = "sid seq ms host model";
    private static final Set<String> FIELDS = new HashSet();
    private static final Set<String> DOORS = new HashSet();
    private static final Set<String> WINDOWS = new HashSet();
    private static final Set<String> PRESSURES = new HashSet();

    static {
        String[] strArr = {"frontLeft", "frontRight", "rearLeft", "rearRight"};
        for (int i = 0; i < 4; i++) {
            String str = strArr[i];
            DOORS.add("body.doors." + str + ".state");
            WINDOWS.add("body.windows." + str + ".position");
            PRESSURES.add("tyre." + str + ".pressure");
            FIELDS.add("tyre." + str + ".temperature");
        }
        Set<String> set = FIELDS;
        set.addAll(DOORS);
        set.addAll(WINDOWS);
        set.addAll(PRESSURES);
        Collections.addAll(set, "body.sunroof.position", "body.tailgate.state", "light.turnSignal.left", "light.turnSignal.right", "light.hazard", "light.lowBeam", "light.highBeam", "light.side", "light.daytimeRunning", "light.brake", "light.frontFog", "light.rearFog", "driving.gear", "display.dayNightMode");
    }

    private static boolean choice(Object obj, String str) {
        if (!(obj instanceof String)) {
            return false;
        }
        String str2 = (String) obj;
        if (str2.isEmpty() || str2.indexOf(32) >= 0) {
            return false;
        }
        String str3 = " " + str + " ";
        StringBuilder sb = new StringBuilder(" ");
        sb.append(str2);
        sb.append(" ");
        return str3.contains(sb.toString());
    }

    private static boolean shape(JSONObject jSONObject, String str, String str2) {
        if (jSONObject == null) {
            return false;
        }
        for (String str3 : str.split(" ")) {
            if (!jSONObject.has(str3)) {
                return false;
            }
        }
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            if (!choice(itKeys.next(), str2)) {
                return false;
            }
        }
        return true;
    }

    private static boolean integer(Object obj, long j, long j2) {
        if (!(obj instanceof Integer) && !(obj instanceof Long)) {
            return false;
        }
        long jLongValue = ((Number) obj).longValue();
        return jLongValue >= j && jLongValue <= j2;
    }

    private static boolean number(Object obj, double d, double d2) {
        if (!(obj instanceof Number)) {
            return false;
        }
        double dDoubleValue = ((Number) obj).doubleValue();
        return dDoubleValue >= d && dDoubleValue <= d2;
    }

    private static boolean reading(Object obj) {
        return number(obj, -32768.0d, 65535.0d);
    }

    private static boolean nullable(Object obj) {
        return obj == JSONObject.NULL || reading(obj);
    }

    private static boolean fieldList(JSONArray jSONArray) {
        if (jSONArray == null || jSONArray.length() > FIELDS.size()) {
            return false;
        }
        HashSet hashSet = new HashSet();
        for (int i = 0; i < jSONArray.length(); i++) {
            Object objOpt = jSONArray.opt(i);
            if (!FIELDS.contains(objOpt) || !hashSet.add(objOpt)) {
                return false;
            }
        }
        return true;
    }

    private static boolean capabilityMap(JSONObject jSONObject) {
        if (jSONObject == null || jSONObject.length() > FIELDS.size()) {
            return false;
        }
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(next);
            if (FIELDS.contains(next) && shape(jSONObjectOptJSONObject, "status sub query", "status sub query allowed") && choice(jSONObjectOptJSONObject.opt("status"), "undeclared filtered unreadable selected probe_only") && choice(jSONObjectOptJSONObject.opt("sub"), "none native poll unknown") && (jSONObjectOptJSONObject.opt("query") instanceof Boolean)) {
                if (jSONObjectOptJSONObject.has("allowed")) {
                    JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("allowed");
                    if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() <= 32) {
                        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                            if (!reading(jSONArrayOptJSONArray.opt(i))) {
                                return false;
                            }
                        }
                    }
                }
            }
            return false;
        }
        return true;
    }

    private static boolean values(JSONObject jSONObject) {
        if (jSONObject == null || jSONObject.length() > FIELDS.size()) {
            return false;
        }
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            if (!FIELDS.contains(next) || !reading(jSONObject.opt(next))) {
                return false;
            }
        }
        return true;
    }

    private static boolean doorMap(JSONObject jSONObject) {
        if (jSONObject == null || jSONObject.length() > DOORS.size()) {
            return false;
        }
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(next);
            if (!DOORS.contains(next) || !shape(jSONObjectOptJSONObject, "seen prior revision", "seen prior revision") || !(jSONObjectOptJSONObject.opt("seen") instanceof Boolean) || !nullable(jSONObjectOptJSONObject.opt("prior")) || !integer(jSONObjectOptJSONObject.opt("revision"), 0L, 2147483647L)) {
                return false;
            }
        }
        return true;
    }

    private static boolean windowSamples(JSONArray jSONArray) {
        if (jSONArray == null || jSONArray.length() == 0 || jSONArray.length() > 24) {
            return false;
        }
        long jLongValue = 0;
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (!shape(jSONObjectOptJSONObject, "seq ms value", "seq ms value") || !integer(jSONObjectOptJSONObject.opt("seq"), jLongValue + 1, 2147483647L) || !integer(jSONObjectOptJSONObject.opt("ms"), 0L, Long.MAX_VALUE) || !number(jSONObjectOptJSONObject.opt("value"), 0.0d, 100.0d)) {
                return false;
            }
            jLongValue = ((Number) jSONObjectOptJSONObject.opt("seq")).longValue();
        }
        return true;
    }

    static boolean allows(String str, JSONObject jSONObject) {
        if (jSONObject == null || !integer(jSONObject.opt("sid"), 1L, 2147483647L) || !integer(jSONObject.opt("seq"), 1L, 2147483647L) || !integer(jSONObject.opt("ms"), 0L, Long.MAX_VALUE) || !choice(jSONObject.opt("host"), "bydmodule uisetting unknown")) {
            return false;
        }
        if (jSONObject.has("model") && !choice(jSONObject.opt("model"), "han-dmi-2023 han-ev handm2020 tang-dmi-2025 tang-dmp-2024 qinl qinplusdmi songpro songplusdmi2021 songplusdmi2023 songplusev2023 quzhujian05dmi2022 haiouev2023 haitunev2023 haibaoev2023 haibao06dmi haibao07dmi2024")) {
            return false;
        }
        str.hashCode();
        switch (str) {
            case "capabilities":
                return shape(jSONObject, "fields", "sid seq ms host model fields") && capabilityMap(jSONObject.optJSONObject("fields"));
            case "window_batch":
                return shape(jSONObject, "field samples end", "sid seq ms host model field samples end") && WINDOWS.contains(jSONObject.opt("field")) && windowSamples(jSONObject.optJSONArray("samples")) && choice(jSONObject.opt("end"), "timer quiet endpoint limit export hidden revoked resubscribe disconnect");
            case "query":
                if (!shape(jSONObject, "phase request", "sid seq ms host model phase request rtt_ms keys doors reason") || !choice(jSONObject.opt("phase"), "sent returned failed discarded") || !integer(jSONObject.opt("request"), 0L, 2147483647L)) {
                    return false;
                }
                if (jSONObject.has("rtt_ms") && !integer(jSONObject.opt("rtt_ms"), 0L, Long.MAX_VALUE)) {
                    return false;
                }
                if (jSONObject.has("keys") && !fieldList(jSONObject.optJSONArray("keys"))) {
                    return false;
                }
                if (!jSONObject.has("doors") || doorMap(jSONObject.optJSONObject("doors"))) {
                    return !jSONObject.has("reason") || choice(jSONObject.opt("reason"), "stale_session stale_request stale_stream host_error send_failed bad_data replaced");
                }
                return false;
            case "snapshot":
                return shape(jSONObject, "stage values missing", "sid seq ms host model stage values missing") && choice(jSONObject.opt("stage"), "initial filled") && values(jSONObject.optJSONObject("values")) && fieldList(jSONObject.optJSONArray("missing"));
            case "decision":
                Object objOpt = jSONObject.opt("field");
                if (!shape(jSONObject, "field source before after reason", "sid seq ms host model field source raw unit unit_status before after reason request theme_source") || !FIELDS.contains(objOpt) || !choice(jSONObject.opt("source"), "push query") || !nullable(jSONObject.opt("before")) || !nullable(jSONObject.opt("after")) || !choice(jSONObject.opt("reason"), "first changed invalid_null invalid_value invalid_type invalid_unit calibrated filled newer_push first_after_request push_priority unverified_encoding not_requested")) {
                    return false;
                }
                if (jSONObject.has("raw") && !nullable(jSONObject.opt("raw"))) {
                    return false;
                }
                if (jSONObject.has("unit") && (!PRESSURES.contains(objOpt) || !nullable(jSONObject.opt("unit")))) {
                    return false;
                }
                if (jSONObject.has("unit_status") && (!PRESSURES.contains(objOpt) || !choice(jSONObject.opt("unit_status"), "explicit inherited missing"))) {
                    return false;
                }
                if (!jSONObject.has("request") || integer(jSONObject.opt("request"), 1L, 2147483647L)) {
                    return !jSONObject.has("theme_source") || ("display.dayNightMode".equals(objOpt) && choice(jSONObject.opt("theme_source"), "vehicle system time manual"));
                }
                return false;
            case "session":
                if (shape(jSONObject, "phase", "sid seq ms host model phase trigger") && choice(jSONObject.opt("phase"), "visible bind ready authorized revoked resubscribe disconnect host_closing open_failed")) {
                    return !jSONObject.has("trigger") || choice(jSONObject.opt("trigger"), "cold_start visibility_resume acc_wake refresh reconnect authorization resubscribe disconnect");
                }
                return false;
            default:
                return false;
        }
    }

    private VehicleDetailSchema() {
    }
}
