package com.vino.car3dwall;

import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.BiConsumer;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Readings {
    private boolean accepted;
    private JSONObject capabilitySummary;
    private boolean lost;
    private Query pending;
    private boolean probeChanged;
    private boolean probeLost;
    private boolean rearFog12;
    private boolean rearFogHanOnly;
    private boolean repeatDoor;
    private long streamGeneration;
    private BiConsumer<String, JSONObject> trace;
    private static final Set<String> NEEDED = keys();
    private static final Object INVALID_TYPE = new Object();
    private final Map<String, String[]> paths = new LinkedHashMap();
    private final Set<String> subscriptions = new LinkedHashSet();
    private final Set<String> queryable = new LinkedHashSet();
    private final Set<String> calibrated = new LinkedHashSet();
    private final Set<String> unmappedFog = new LinkedHashSet();
    private final Map<String, Long> revisions = new LinkedHashMap();
    private final Map<String, String> lastInvalid = new LinkedHashMap();
    private final Set<String> pushed = new LinkedHashSet();
    private JSONObject current = new JSONObject();
    private JSONObject units = new JSONObject();
    private JSONObject pressures = new JSONObject();
    private JSONObject fogProbe = new JSONObject();

    Readings() {
    }

    private static Object numericCell(Object obj) {
        if (obj == null || obj == JSONObject.NULL) {
            return JSONObject.NULL;
        }
        if (!(obj instanceof Number)) {
            return INVALID_TYPE;
        }
        Number numberBounded = bounded(obj);
        if (numberBounded == null) {
            return Integer.MAX_VALUE;
        }
        return numberBounded;
    }

    private static Set<String> keys() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        String[] strArr = {"frontLeft", "frontRight", "rearLeft", "rearRight"};
        for (int i = 0; i < 4; i++) {
            String str = strArr[i];
            linkedHashSet.add("body.doors." + str + ".state");
            linkedHashSet.add("body.windows." + str + ".position");
            linkedHashSet.add("tyre." + str + ".pressure");
            linkedHashSet.add("tyre." + str + ".temperature");
        }
        linkedHashSet.add("body.sunroof.position");
        linkedHashSet.add("body.tailgate.state");
        linkedHashSet.add("light.turnSignal.left");
        linkedHashSet.add("light.turnSignal.right");
        linkedHashSet.add("light.lowBeam");
        linkedHashSet.add("light.highBeam");
        linkedHashSet.add("light.hazard");
        linkedHashSet.add("light.daytimeRunning");
        linkedHashSet.add("light.side");
        linkedHashSet.add("light.brake");
        linkedHashSet.add("light.frontFog");
        linkedHashSet.add("light.rearFog");
        linkedHashSet.add("driving.gear");
        linkedHashSet.add("display.dayNightMode");
        return linkedHashSet;
    }

    static int count() {
        return NEEDED.size();
    }

    void trace(BiConsumer<String, JSONObject> biConsumer) {
        this.trace = biConsumer;
        this.lastInvalid.clear();
    }

    static JSONObject json(Object... objArr) {
        JSONObject jSONObject = new JSONObject();
        for (int i = 0; i < objArr.length; i += 2) {
            put(jSONObject, (String) objArr[i], objArr[i + 1]);
        }
        return jSONObject;
    }

    static void put(JSONObject jSONObject, String str, Object obj) {
        if (obj == null) {
            try {
                obj = JSONObject.NULL;
            } catch (JSONException e) {
                throw new AssertionError(e);
            }
        }
        jSONObject.put(str, obj);
    }

    static Number bounded(Object obj) {
        if (!(obj instanceof Number)) {
            return null;
        }
        double dDoubleValue = ((Number) obj).doubleValue();
        if (!Double.isFinite(dDoubleValue) || dDoubleValue < -32768.0d || dDoubleValue > 65535.0d) {
            return null;
        }
        return Double.valueOf(dDoubleValue);
    }

    JSONObject summary(String str) {
        JSONObject jSONObject = new JSONObject();
        JSONArray jSONArray = new JSONArray();
        for (String str2 : NEEDED) {
            Number numberBounded = bounded(this.current.opt(str2));
            if (numberBounded != null) {
                put(jSONObject, str2, numberBounded);
            } else {
                jSONArray.put(str2);
            }
        }
        return json("stage", str, "values", jSONObject, "missing", jSONArray);
    }

    static final class Query {
        private final Map<String, Long> atSend;
        int diagnosticId;
        private final JSONObject doors;
        private final Set<String> firstPushed;
        final long generation;
        final long sentMs;

        private Query(long j, long j2) {
            this.atSend = new LinkedHashMap();
            this.firstPushed = new LinkedHashSet();
            this.doors = new JSONObject();
            this.generation = j;
            this.sentMs = j2;
        }

        JSONObject doors() {
            return this.doors;
        }

        JSONArray keys() {
            return new JSONArray((Collection) this.atSend.keySet());
        }

        int size() {
            return this.atSend.size();
        }
    }

    JSONArray select(JSONArray jSONArray) throws JSONException {
        return select(jSONArray, true);
    }

    private static boolean fog(String str) {
        return "light.frontFog".equals(str) || "light.rearFog".equals(str);
    }

    private static boolean door(String str) {
        return str.startsWith("body.doors.");
    }

    private static boolean rearFog12(JSONObject jSONObject) {
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("allowedValues");
        if (jSONArrayOptJSONArray == null || !"number".equals(jSONObject.optString("type"))) {
            return false;
        }
        int i = 0;
        for (int i2 = 0; i2 < jSONArrayOptJSONArray.length(); i2++) {
            Object objOpt = jSONArrayOptJSONArray.opt(i2);
            if (!(objOpt instanceof Number)) {
                return false;
            }
            double dDoubleValue = ((Number) objOpt).doubleValue();
            if (dDoubleValue != 1.0d && dDoubleValue != 2.0d) {
                return false;
            }
            i |= 1 << ((int) dDoubleValue);
        }
        return i == 6;
    }

    private static boolean compatible(JSONObject jSONObject, boolean z, boolean z2) {
        String strOptString = jSONObject.optString("name");
        boolean zEquals = "driving.gear".equals(strOptString);
        boolean zEquals2 = "display.dayNightMode".equals(strOptString);
        if (!zEquals && !zEquals2 && !fog(strOptString)) {
            return true;
        }
        if (!z || !"number".equals(jSONObject.optString("type", "number"))) {
            return false;
        }
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("allowedValues");
        if (jSONArrayOptJSONArray == null) {
            if (!jSONObject.has("allowedValues")) {
                if (!fog(strOptString)) {
                    return true;
                }
                if ("number".equals(jSONObject.optString("type")) && "native".equals(jSONObject.optString("subscriptionMode"))) {
                    return true;
                }
            }
            return false;
        }
        if ("light.rearFog".equals(strOptString) && rearFog12(jSONObject)) {
            return z2;
        }
        int i = 0;
        for (int i2 = 0; i2 < jSONArrayOptJSONArray.length(); i2++) {
            Number numberValue = value(strOptString, jSONArrayOptJSONArray.opt(i2));
            if (numberValue == null) {
                return false;
            }
            int iIntValue = numberValue.intValue();
            if (zEquals2) {
                iIntValue = (iIntValue / 16) - 1;
            }
            i |= 1 << iIntValue;
        }
        return i == (zEquals ? 15 : 3);
    }

    JSONArray select(JSONArray jSONArray, boolean z) throws JSONException {
        return select(jSONArray, z, false, false);
    }

    JSONArray select(JSONArray jSONArray, boolean z, boolean z2, boolean z3) throws JSONException {
        String str;
        String str2;
        Iterator<String> it;
        boolean z4;
        JSONArray jSONArray2 = jSONArray;
        boolean z5 = z;
        boolean z6 = z2;
        this.rearFogHanOnly = false;
        this.rearFog12 = false;
        this.paths.clear();
        this.subscriptions.clear();
        this.queryable.clear();
        this.unmappedFog.clear();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i = 0;
        for (int i2 = 0; i2 < jSONArray.length(); i2++) {
            JSONObject jSONObjectOptJSONObject = jSONArray2.optJSONObject(i2);
            if (jSONObjectOptJSONObject != null && "light.rearFog".equals(jSONObjectOptJSONObject.optString("name"))) {
                i++;
            }
        }
        int i3 = 0;
        while (i3 < jSONArray.length()) {
            JSONObject jSONObjectOptJSONObject2 = jSONArray2.optJSONObject(i3);
            if (jSONObjectOptJSONObject2 != null) {
                String strOptString = jSONObjectOptJSONObject2.optString("name");
                if (NEEDED.contains(strOptString)) {
                    linkedHashMap.put(strOptString, jSONObjectOptJSONObject2);
                    if (compatible(jSONObjectOptJSONObject2, z5, z6)) {
                        if ("light.rearFog".equals(strOptString)) {
                            z4 = true;
                            if (i != 1) {
                            }
                        } else {
                            z4 = true;
                        }
                        boolean zOptBoolean = jSONObjectOptJSONObject2.optBoolean("readable", z4);
                        boolean z7 = zOptBoolean && !"none".equals(jSONObjectOptJSONObject2.optString("subscriptionMode"));
                        boolean z8 = zOptBoolean && jSONObjectOptJSONObject2.optBoolean("queryable", true);
                        if (z7) {
                            this.subscriptions.add(strOptString);
                        }
                        if (z8) {
                            this.queryable.add(strOptString);
                        }
                        if (z7 || z8) {
                            this.paths.put(strOptString, strOptString.split("\\."));
                            if ("light.rearFog".equals(strOptString)) {
                                boolean z9 = z6 && z3 && z5 && !jSONObjectOptJSONObject2.has("allowedValues") && "number".equals(jSONObjectOptJSONObject2.optString("type")) && "native".equals(jSONObjectOptJSONObject2.optString("subscriptionMode"));
                                this.rearFogHanOnly = z9;
                                this.rearFog12 = z9 || (z6 && rearFog12(jSONObjectOptJSONObject2));
                            }
                            if (!fog(strOptString) || jSONObjectOptJSONObject2.has("allowedValues") || ("light.rearFog".equals(strOptString) && this.rearFogHanOnly)) {
                                this.unmappedFog.remove(strOptString);
                            } else {
                                this.unmappedFog.add(strOptString);
                            }
                        }
                    }
                }
            }
            i3++;
            jSONArray2 = jSONArray;
        }
        beginStream();
        JSONObject jSONObject = new JSONObject();
        Iterator<String> it2 = NEEDED.iterator();
        while (it2.hasNext()) {
            String next = it2.next();
            JSONObject jSONObject2 = (JSONObject) linkedHashMap.get(next);
            if (jSONObject2 == null) {
                str2 = "undeclared";
            } else {
                if (!compatible(jSONObject2, z5, z6) || ("light.rearFog".equals(next) && i != 1)) {
                    str = "filtered";
                } else if (this.paths.containsKey(next)) {
                    str = this.unmappedFog.contains(next) ? "probe_only" : "selected";
                } else {
                    str = "unreadable";
                }
                str2 = str;
            }
            String strOptString2 = jSONObject2 == null ? "none" : jSONObject2.optString("subscriptionMode", "unknown");
            JSONObject jSONObjectJson = json("status", str2, "sub", ("none".equals(strOptString2) || "native".equals(strOptString2) || "poll".equals(strOptString2)) ? strOptString2 : "unknown", "query", Boolean.valueOf(this.queryable.contains(next)));
            JSONArray jSONArrayOptJSONArray = jSONObject2 == null ? null : jSONObject2.optJSONArray("allowedValues");
            if (jSONArrayOptJSONArray != null) {
                JSONArray jSONArray3 = new JSONArray();
                int i4 = 0;
                while (true) {
                    it = it2;
                    if (i4 >= Math.min(16, jSONArrayOptJSONArray.length())) {
                        break;
                    }
                    Number numberBounded = bounded(jSONArrayOptJSONArray.opt(i4));
                    if (numberBounded != null) {
                        jSONArray3.put(numberBounded);
                    }
                    i4++;
                    it2 = it;
                }
                put(jSONObjectJson, "allowed", jSONArray3);
            } else {
                it = it2;
            }
            put(jSONObject, next, jSONObjectJson);
            z5 = z;
            z6 = z2;
            it2 = it;
        }
        this.capabilitySummary = json("fields", jSONObject);
        BiConsumer<String, JSONObject> biConsumer = this.trace;
        if (biConsumer != null) {
            biConsumer.accept("capabilities", capabilities());
        }
        return new JSONArray((Collection) this.subscriptions);
    }

    void beginStream() {
        this.pushed.clear();
        this.revisions.clear();
        this.streamGeneration++;
        this.pending = null;
        this.lastInvalid.clear();
        this.repeatDoor = false;
        this.calibrated.clear();
        this.current = new JSONObject();
        this.units = new JSONObject();
        this.pressures = new JSONObject();
        this.fogProbe = new JSONObject();
        Iterator<String> it = this.unmappedFog.iterator();
        while (it.hasNext()) {
            probe(it.next(), null, true);
        }
        this.probeLost = false;
        this.probeChanged = false;
        this.lost = false;
        this.accepted = false;
    }

    boolean hasQueries() {
        return !this.queryable.isEmpty();
    }

    JSONObject capabilities() {
        if (this.capabilitySummary == null) {
            return null;
        }
        try {
            return new JSONObject(this.capabilitySummary.toString());
        } catch (JSONException e) {
            throw new AssertionError(e);
        }
    }

    private boolean canFill(String str) {
        return !this.pushed.contains(str) || (door(str) && !this.calibrated.contains(str));
    }

    JSONArray missing() {
        JSONArray jSONArray = new JSONArray();
        for (String str : this.queryable) {
            if (canFill(str)) {
                jSONArray.put(str);
            }
        }
        return jSONArray;
    }

    static JSONObject snapshotData(JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("result");
        if (jSONObjectOptJSONObject != null || jSONObjectOptJSONObject2 == null) {
            return jSONObjectOptJSONObject;
        }
        JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject2.optJSONObject("data");
        if (jSONObjectOptJSONObject3 == null) {
            jSONObjectOptJSONObject3 = jSONObjectOptJSONObject2.optJSONObject("values");
        }
        return jSONObjectOptJSONObject3 == null ? jSONObjectOptJSONObject2 : jSONObjectOptJSONObject3;
    }

    JSONObject merge(JSONObject jSONObject) throws JSONException {
        this.probeLost = false;
        this.probeChanged = false;
        this.accepted = false;
        this.lost = false;
        for (String str : this.subscriptions) {
            Datum datumInput = input(str, jSONObject);
            if (datumInput != null) {
                apply(str, datumInput, null);
            }
        }
        return this.current;
    }

    JSONObject snapshot(JSONObject jSONObject) throws JSONException {
        return snapshot(jSONObject, beginQuery(0L));
    }

    private long revision(String str) {
        return this.revisions.getOrDefault(str, 0L).longValue();
    }

    private void observe(String str) {
        this.revisions.put(str, Long.valueOf(revision(str) + 1));
    }

    Query beginQuery(long j) {
        Query query = new Query(this.streamGeneration, j);
        for (String str : this.queryable) {
            if (canFill(str)) {
                query.atSend.put(str, Long.valueOf(revision(str)));
                if (door(str) && this.pushed.contains(str)) {
                    query.firstPushed.add(str);
                }
            }
        }
        if (this.trace != null) {
            for (String str2 : NEEDED) {
                if (door(str2)) {
                    put(query.doors, str2, json("seen", Boolean.valueOf(this.pushed.contains(str2)), "prior", this.current.opt(str2), "revision", Long.valueOf(revision(str2))));
                }
            }
        }
        this.pending = query;
        return query;
    }

    boolean lost() {
        return this.lost;
    }

    boolean repeatDoor() {
        return this.repeatDoor;
    }

    JSONObject snapshot(JSONObject jSONObject, Query query) throws JSONException {
        Datum datumInput;
        this.probeLost = false;
        this.probeChanged = false;
        this.accepted = false;
        this.repeatDoor = false;
        if (query == null || query != this.pending || query.generation != this.streamGeneration) {
            return this.current;
        }
        this.pending = null;
        Iterator it = query.atSend.entrySet().iterator();
        while (true) {
            String str = "push_priority";
            if (!it.hasNext()) {
                break;
            }
            Map.Entry entry = (Map.Entry) it.next();
            String str2 = (String) entry.getKey();
            boolean z = door(str2) && !query.firstPushed.contains(str2) && this.pushed.contains(str2);
            boolean z2 = revision(str2) != ((Long) entry.getValue()).longValue();
            Datum datumInput2 = input(str2, jSONObject);
            if (z && !this.calibrated.contains(str2) && canFill(str2)) {
                this.repeatDoor = true;
            }
            if (datumInput2 != null) {
                if (!this.queryable.contains(str2) || !canFill(str2) || z2) {
                    if (this.trace != null) {
                        Number number = number(this.current.opt(str2));
                        if (z) {
                            str = "first_after_request";
                        } else if (z2) {
                            str = "newer_push";
                        }
                        decision(str2, datumInput2, query, str, number, number);
                    }
                } else {
                    apply(str2, datumInput2, query);
                }
            }
        }
        if (this.trace != null) {
            for (String str3 : NEEDED) {
                if (!query.atSend.containsKey(str3) && this.paths.containsKey(str3) && (datumInput = input(str3, jSONObject)) != null) {
                    Number number2 = number(this.current.opt(str3));
                    decision(str3, datumInput, query, canFill(str3) ? "not_requested" : "push_priority", number2, number2);
                }
            }
        }
        return this.current;
    }

    boolean accepted() {
        return this.accepted;
    }

    boolean probeChanged() {
        return this.probeChanged;
    }

    boolean probeLost() {
        return this.probeLost;
    }

    JSONObject current() {
        return this.current;
    }

    JSONObject fogProbe() {
        return this.fogProbe;
    }

    boolean rearFogHanOnly() {
        return this.rearFogHanOnly;
    }

    private void probe(String str, Object obj, boolean z) {
        Number numberValue = value(str, obj);
        if (!z) {
            if (numberValue != null) {
                this.pushed.add(str);
            } else if (this.pushed.remove(str) && this.queryable.contains(str)) {
                this.probeLost = true;
            }
        }
        Object objValueOf = numberValue == null ? JSONObject.NULL : Integer.valueOf(numberValue.intValue());
        if (this.fogProbe.has(str) && objValueOf.equals(this.fogProbe.opt(str))) {
            return;
        }
        try {
            this.fogProbe.put(str, objValueOf);
            this.probeChanged = true;
        } catch (JSONException e) {
            throw new AssertionError(e);
        }
    }

    private static final class Datum {
        final boolean hasRaw;
        final boolean hasUnit;
        final boolean parentFault;
        final Object raw;
        final Object unit;

        Datum(boolean z, Object obj, boolean z2, Object obj2, boolean z3) {
            this.hasRaw = z;
            this.raw = obj;
            this.hasUnit = z2;
            this.unit = obj2;
            this.parentFault = z3;
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0033  */
    /* JADX WARN: Code duplicated, block: B:13:0x0038  */
    /* JADX WARN: Code duplicated, block: B:16:0x0041  */
    /* JADX WARN: Code duplicated, block: B:20:0x0056 A[LOOP:0: B:11:0x0034->B:20:0x0056, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:27:0x007d  */
    /* JADX WARN: Code duplicated, block: B:32:0x004b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x0040 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0028  */
    /* JADX WARN: Code duplicated, block: B:9:0x0032 A[RETURN] */
    private Datum input(String str, JSONObject jSONObject) {
        boolean z;
        String[] strArr;
        int i;
        Object objOpt;
        boolean zEndsWith = str.endsWith(".pressure");
        if (!jSONObject.has(str)) {
            if (zEndsWith) {
                if (!jSONObject.has(str + "Unit")) {
                    strArr = this.paths.get(str);
                    if (strArr == null) {
                        return null;
                    }
                    for (i = 0; i < strArr.length - 1; i++) {
                        if (!jSONObject.has(strArr[i])) {
                            return null;
                        }
                        objOpt = jSONObject.opt(strArr[i]);
                        if (!(objOpt instanceof JSONObject)) {
                            return new Datum(true, objOpt, false, null, true);
                        }
                        jSONObject = (JSONObject) objOpt;
                    }
                    str = strArr[strArr.length - 1];
                }
            } else {
                strArr = this.paths.get(str);
                if (strArr == null) {
                    return null;
                }
                while (i < strArr.length - 1) {
                    if (!jSONObject.has(strArr[i])) {
                        return null;
                    }
                    objOpt = jSONObject.opt(strArr[i]);
                    if (!(objOpt instanceof JSONObject)) {
                        return new Datum(true, objOpt, false, null, true);
                    }
                    jSONObject = (JSONObject) objOpt;
                }
                str = strArr[strArr.length - 1];
            }
        }
        boolean zHas = jSONObject.has(str);
        if (zEndsWith) {
            if (jSONObject.has(str + "Unit")) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = false;
        }
        if (!zHas && !z) {
            return null;
        }
        return new Datum(zHas, jSONObject.opt(str), z, jSONObject.opt(str + "Unit"), false);
    }

    private void clear(String str, boolean z) {
        if (!z && this.current.has(str) && this.queryable.contains(str)) {
            this.lost = true;
        }
        this.current.remove(str);
        this.pushed.remove(str);
    }

    private static Number number(Object obj) {
        if (obj instanceof Number) {
            return (Number) obj;
        }
        return null;
    }

    private static String invalid(Object obj) {
        if (obj == null || obj == JSONObject.NULL) {
            return "invalid_null";
        }
        return obj instanceof Number ? "invalid_value" : "invalid_type";
    }

    private void decision(String str, Datum datum, Query query, String str2, Number number, Number number2) {
        String str3;
        if (this.trace == null) {
            return;
        }
        JSONObject jSONObjectJson = json("field", str, "source", query == null ? "push" : "query", "reason", str2, "before", number, "after", number2);
        if (query != null && query.diagnosticId > 0) {
            put(jSONObjectJson, "request", Integer.valueOf(query.diagnosticId));
        }
        if (datum.hasRaw) {
            put(jSONObjectJson, "raw", bounded(datum.raw));
        }
        if (str.endsWith(".pressure")) {
            Object objOpt = datum.hasUnit ? datum.unit : this.units.opt(str);
            if (datum.hasUnit) {
                str3 = "explicit";
            } else {
                str3 = objOpt == null ? "missing" : "inherited";
            }
            put(jSONObjectJson, "unit_status", str3);
            if (datum.hasUnit || objOpt != null) {
                put(jSONObjectJson, "unit", bounded(objOpt));
            }
        }
        if (query == null && (str2.startsWith("invalid_") || "unverified_encoding".equals(str2))) {
            String string = jSONObjectJson.toString();
            if (string.equals(this.lastInvalid.put(str, string))) {
                return;
            }
        } else if (query == null) {
            this.lastInvalid.remove(str);
        }
        this.trace.accept("decision", jSONObjectJson);
    }

    /* JADX WARN: Code duplicated, block: B:109:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:112:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:118:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:120:0x01c0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:121:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:122:0x01c5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:123:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:124:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:128:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:129:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:79:0x0136  */
    /* JADX WARN: Code duplicated, block: B:82:0x0140  */
    /* JADX WARN: Code duplicated, block: B:85:0x0147  */
    /* JADX WARN: Code duplicated, block: B:87:0x015f  */
    /* JADX WARN: Code duplicated, block: B:93:0x0177  */
    private void apply(String str, Datum datum, Query query) throws JSONException {
        boolean z;
        Number numberBar;
        int iIntValue;
        String strInvalid;
        boolean z2;
        boolean z3;
        String str2;
        boolean z4 = false;
        boolean z5 = query != null;
        boolean zEndsWith = str.endsWith(".pressure");
        Number number = number(this.current.opt(str));
        if (!z5) {
            observe(str);
        }
        if (this.unmappedFog.contains(str)) {
            probe(str, datum.raw, z5);
            if (this.trace != null) {
                decision(str, datum, query, datum.raw instanceof Number ? "unverified_encoding" : invalid(datum.raw), null, null);
                return;
            }
            return;
        }
        String strInvalid2 = null;
        if (!datum.parentFault) {
            if (zEndsWith) {
                Object objNumericCell = datum.hasRaw ? numericCell(datum.raw) : null;
                Object objNumericCell2 = datum.hasUnit ? numericCell(datum.unit) : null;
                z = this.trace != null && ((datum.hasRaw && !Objects.equals(this.pressures.opt(str), objNumericCell)) || (datum.hasUnit && !Objects.equals(this.units.opt(str), objNumericCell2)));
                if (datum.hasRaw) {
                    this.pressures.put(str, objNumericCell);
                }
                if (datum.hasUnit) {
                    this.units.put(str, objNumericCell2);
                }
                Object objOpt = this.units.opt(str);
                if (objOpt == null) {
                    iIntValue = 3;
                } else if (objOpt instanceof Number) {
                    Number number2 = (Number) objOpt;
                    if (number2.doubleValue() == number2.intValue()) {
                        iIntValue = number2.intValue();
                    } else {
                        iIntValue = -1;
                    }
                } else {
                    iIntValue = -1;
                }
                numberBar = bar(this.pressures.opt(str), iIntValue);
                if (numberBar == null) {
                    strInvalid = (iIntValue < 1 || iIntValue > 3) ? "invalid_unit" : invalid(this.pressures.opt(str));
                }
            } else {
                Number numberRearFog12Reading = (this.rearFog12 && "light.rearFog".equals(str)) ? rearFog12Reading(datum.raw) : value(str, datum.raw);
                if (numberRearFog12Reading == null) {
                    z = false;
                    numberBar = numberRearFog12Reading;
                    strInvalid2 = invalid(datum.raw);
                } else {
                    z = false;
                    numberBar = numberRearFog12Reading;
                }
            }
            if (numberBar == null) {
                if (z5 || !this.pushed.contains(str)) {
                    clear(str, z5);
                }
                if (this.trace != null) {
                    decision(str, datum, query, strInvalid2, number, number(this.current.opt(str)));
                    return;
                }
                return;
            }
            z2 = !this.pushed.contains(str);
            if (number == null && number.doubleValue() == numberBar.doubleValue()) {
                z3 = false;
            } else {
                z3 = true;
            }
            if (door(str) && z5 && query.firstPushed.contains(str)) {
                z4 = true;
            }
            if (door(str) && (z4 || (!z5 && number != null && z3))) {
                this.calibrated.add(str);
            }
            this.current.put(str, numberBar);
            if (!z5) {
                this.pushed.add(str);
            }
            this.accepted = true;
            if (this.trace != null) {
                if (!z3 || z4 || ((!z5 && z2) || z)) {
                    if (z4) {
                        str2 = "calibrated";
                    } else if (z5) {
                        str2 = "filled";
                    } else if (z2) {
                        str2 = "first";
                    } else {
                        str2 = "changed";
                    }
                    decision(str, datum, query, str2, number, numberBar);
                }
                return;
            }
        }
        if (!z5 || !this.pushed.contains(str)) {
            clear(str, z5);
            this.pressures.remove(str);
            this.units.remove(str);
        }
        strInvalid = invalid(datum.raw);
        z = false;
        numberBar = null;
        strInvalid2 = strInvalid;
        if (numberBar == null) {
            if (z5) {
                clear(str, z5);
            } else {
                clear(str, z5);
            }
            if (this.trace != null) {
                decision(str, datum, query, strInvalid2, number, number(this.current.opt(str)));
                return;
            }
            return;
        }
        z2 = !this.pushed.contains(str);
        if (number == null) {
            z3 = true;
        } else {
            z3 = true;
        }
        if (door(str)) {
            z4 = true;
        }
        if (door(str)) {
            this.calibrated.add(str);
        }
        this.current.put(str, numberBar);
        if (!z5) {
            this.pushed.add(str);
        }
        this.accepted = true;
        if (this.trace != null) {
            if (z3) {
            }
            if (z4) {
                str2 = "calibrated";
            } else if (z5) {
                str2 = "filled";
            } else if (z2) {
                str2 = "first";
            } else {
                str2 = "changed";
            }
            decision(str, datum, query, str2, number, numberBar);
        }
    }

    private static Double bar(Object obj, int i) {
        if (!(obj instanceof Number)) {
            return null;
        }
        double dDoubleValue = ((Number) obj).doubleValue();
        if (!Double.isFinite(dDoubleValue) || dDoubleValue < 0.0d || dDoubleValue >= 4092.0d) {
            return null;
        }
        if (i == 1) {
            return Double.valueOf(dDoubleValue / 10.0d);
        }
        if (i == 2) {
            return Double.valueOf(dDoubleValue * 0.006894757d);
        }
        if (i != 3) {
            return null;
        }
        return Double.valueOf(dDoubleValue / 100.0d);
    }

    private static Number rearFog12Reading(Object obj) {
        int i;
        if (!(obj instanceof Number)) {
            return null;
        }
        double dDoubleValue = ((Number) obj).doubleValue();
        if (dDoubleValue == 1.0d) {
            i = 1;
        } else {
            if (dDoubleValue != 2.0d) {
                return null;
            }
            i = 0;
        }
        return Integer.valueOf(i);
    }

    static Number value(String str, Object obj) {
        if (!(obj instanceof Number)) {
            return null;
        }
        double dDoubleValue = ((Number) obj).doubleValue();
        if (str.endsWith(".temperature")) {
            if (dDoubleValue < -20.0d || dDoubleValue > 120.0d) {
                return null;
            }
            return Double.valueOf(dDoubleValue);
        }
        if (str.endsWith(".position")) {
            if (dDoubleValue < 0.0d || dDoubleValue > 100.0d) {
                return null;
            }
            return Double.valueOf(dDoubleValue);
        }
        if ("light.hazard".equals(str) || "light.daytimeRunning".equals(str)) {
            if (dDoubleValue == 1.0d || dDoubleValue == 2.0d) {
                return Double.valueOf(dDoubleValue);
            }
            return null;
        }
        if ("light.brake".equals(str)) {
            if (dDoubleValue == 1.0d || dDoubleValue == 2.0d || dDoubleValue == 3.0d) {
                return Double.valueOf(dDoubleValue);
            }
            return null;
        }
        if ("driving.gear".equals(str)) {
            if (dDoubleValue == 0.0d || dDoubleValue == 1.0d || dDoubleValue == 2.0d || dDoubleValue == 3.0d) {
                return Double.valueOf(dDoubleValue);
            }
            return null;
        }
        if ("display.dayNightMode".equals(str)) {
            if (dDoubleValue == 16.0d || dDoubleValue == 32.0d) {
                return Double.valueOf(dDoubleValue);
            }
            return null;
        }
        if (dDoubleValue == 0.0d || dDoubleValue == 1.0d) {
            return Double.valueOf(dDoubleValue);
        }
        return null;
    }
}
