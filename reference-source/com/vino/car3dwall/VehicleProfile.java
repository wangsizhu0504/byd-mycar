package com.vino.car3dwall;

import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: VehicleSource.java */
/* JADX INFO: loaded from: classes.dex */
final class VehicleProfile {
    final float center;
    final float distance;
    final String id;
    final float length;
    final Lights lights;
    final int maps;
    final float[] origin;
    final float[] paintTail;
    final float pitch;
    final Plate[] plates;
    final float scale;
    final int version;
    final Wheel[] wheelList;
    final float[] wheels;
    final float yaw;
    final List<Motion> motions = new ArrayList();
    final List<Mesh> meshes = new ArrayList();

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0093, code lost:
    
        if (r2 <= r0) goto L19;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    VehicleProfile(org.json.JSONObject r9) throws org.json.JSONException {
        /*
            Method dump skipped, instruction units count: 334
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.vino.car3dwall.VehicleProfile.<init>(org.json.JSONObject):void");
    }

    static float[] floats(JSONArray jSONArray) throws JSONException {
        int length = jSONArray.length();
        float[] fArr = new float[length];
        for (int i = 0; i < length; i++) {
            fArr[i] = (float) jSONArray.getDouble(i);
        }
        return fArr;
    }

    /* JADX INFO: compiled from: VehicleSource.java */
    static final class Wheel {
        final float radius;
        final float x;
        final float y;
        final float z;

        Wheel(JSONObject jSONObject) throws JSONException {
            this.x = (float) jSONObject.getDouble("x");
            this.y = (float) jSONObject.getDouble("y");
            this.z = (float) jSONObject.getDouble("z");
            this.radius = (float) jSONObject.getDouble("radius");
        }
    }

    /* JADX INFO: compiled from: VehicleSource.java */
    static final class Plate {
        final float height;
        final String parent;
        final float pitch;
        final float[] pos;
        final float width;
        final float yaw;

        Plate(JSONObject jSONObject) throws JSONException {
            this.pos = VehicleProfile.floats(jSONObject.getJSONArray("pos"));
            this.yaw = (float) jSONObject.getDouble("yaw");
            this.pitch = (float) jSONObject.getDouble("pitch");
            this.width = (float) jSONObject.getDouble("width");
            this.height = (float) jSONObject.getDouble("height");
            this.parent = jSONObject.getString("parent");
        }
    }

    /* JADX INFO: compiled from: VehicleSource.java */
    static final class Slice {
        final int count;
        final int mesh;
        final int start;

        Slice(JSONObject jSONObject) throws JSONException {
            this.mesh = jSONObject.getInt("mesh");
            this.start = jSONObject.getInt("start");
            this.count = jSONObject.getInt("count");
        }
    }

    /* JADX INFO: compiled from: VehicleSource.java */
    static final class Motion {
        final float angle;
        final float[] axis;
        final String key;
        final float lift;
        final float[] pivot;
        final List<Slice> slices = new ArrayList();
        final float slide;
        final int stateIndex;
        final float tilt;
        final String type;

        Motion(JSONObject jSONObject) throws JSONException {
            this.key = jSONObject.getString("key");
            this.type = jSONObject.getString("type");
            this.stateIndex = jSONObject.getInt("stateIndex");
            this.pivot = VehicleProfile.floats(jSONObject.getJSONArray("pivot"));
            this.axis = VehicleProfile.floats(jSONObject.getJSONArray("axis"));
            this.angle = (float) jSONObject.getDouble("angle");
            this.slide = (float) jSONObject.optDouble("slide", 0.0d);
            this.lift = (float) jSONObject.optDouble("lift", 0.0d);
            this.tilt = (float) jSONObject.optDouble("tilt", 1.0d);
            JSONArray jSONArray = jSONObject.getJSONArray("slices");
            for (int i = 0; i < jSONArray.length(); i++) {
                this.slices.add(new Slice(jSONArray.getJSONObject(i)));
            }
        }
    }

    /* JADX INFO: compiled from: VehicleSource.java */
    static final class Halo {
        final int kind;
        final String parent;
        final float[] pos;
        final int side;
        final float size;
        final int turnMask;
        final float[] turnPos;

        Halo(JSONObject jSONObject) throws JSONException {
            this.pos = VehicleProfile.floats(jSONObject.getJSONArray("pos"));
            this.turnPos = VehicleProfile.floats(jSONObject.getJSONArray("turnPos"));
            this.kind = jSONObject.getInt("kind");
            this.side = jSONObject.getInt("side");
            this.size = (float) jSONObject.getDouble("size");
            this.parent = jSONObject.getString("parent");
            this.turnMask = jSONObject.getInt("turnMask");
        }
    }

    /* JADX INFO: compiled from: VehicleSource.java */
    static final class Lights {
        final float[] beamOrigins = new float[6];
        final List<Halo> halos = new ArrayList();
        final float[] weatherLamp;

        Lights(JSONObject jSONObject) throws JSONException {
            JSONArray jSONArray = jSONObject.getJSONArray("beamOrigins");
            for (int i = 0; i < 2; i++) {
                System.arraycopy(VehicleProfile.floats(jSONArray.getJSONArray(i)), 0, this.beamOrigins, i * 3, 3);
            }
            this.weatherLamp = VehicleProfile.floats(jSONObject.getJSONArray("weatherLamp"));
            JSONArray jSONArray2 = jSONObject.getJSONArray("halos");
            for (int i2 = 0; i2 < jSONArray2.length(); i2++) {
                this.halos.add(new Halo(jSONArray2.getJSONObject(i2)));
            }
        }
    }

    /* JADX INFO: compiled from: VehicleSource.java */
    static final class Mesh {
        final boolean blend;
        final boolean bodyPaint;
        final float[] color;
        final int compact;
        final int count;
        final String emitRole;
        final int first;
        final int frostRole;
        final boolean glass;
        final String kind;
        final float metal;
        final String name;
        final int norm;
        final float[] offset;
        final int pos;
        final float rough;
        final int stride;
        final boolean strip;
        final float stripX;
        final int tex;
        final int turnSide;
        final boolean twoSided;
        final int type;
        final int uv;
        final int uvType;
        final float windowBottom;
        final int windowIndex;
        final float windowTop;

        Mesh(JSONObject jSONObject) throws JSONException {
            String string = jSONObject.getString("name");
            this.name = string;
            String string2 = jSONObject.getString("kind");
            this.kind = string2;
            String string3 = jSONObject.getString("emitRole");
            this.emitRole = string3;
            this.turnSide = jSONObject.getInt("turnSide");
            this.stripX = (float) jSONObject.getDouble("stripX");
            int i = jSONObject.getInt("windowIndex");
            this.windowIndex = i;
            this.windowTop = (float) jSONObject.getDouble("windowTop");
            this.windowBottom = (float) jSONObject.getDouble("windowBottom");
            this.first = jSONObject.getInt("first");
            this.type = jSONObject.getInt("type");
            this.count = jSONObject.getInt("count");
            this.compact = jSONObject.getInt("compact");
            this.pos = jSONObject.getInt("pos");
            this.norm = jSONObject.getInt("norm");
            this.uv = jSONObject.getInt("uv");
            int i2 = jSONObject.getInt("uvType");
            this.uvType = i2;
            this.stride = jSONObject.getInt("stride");
            this.tex = jSONObject.getInt("tex");
            this.blend = jSONObject.getBoolean("blend");
            this.twoSided = jSONObject.getBoolean("double");
            boolean zEquals = "glass".equals(string2);
            this.glass = zEquals;
            this.strip = "strip".equals(string3);
            int iOptInt = jSONObject.optInt("frostRole", 0);
            this.frostRole = iOptInt;
            if (iOptInt < 0 || iOptInt > 3 || (iOptInt != 0 && (!zEquals || i2 == 0 || i >= 0))) {
                throw new JSONException("invalid glass mask: " + string);
            }
            this.metal = (float) jSONObject.getDouble("metal");
            this.rough = (float) jSONObject.getDouble("rough");
            this.bodyPaint = "paint".equals(string2);
            this.color = VehicleProfile.floats(jSONObject.getJSONArray("color"));
            this.offset = VehicleProfile.floats(jSONObject.getJSONArray("offset"));
        }
    }
}
