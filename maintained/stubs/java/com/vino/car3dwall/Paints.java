package com.vino.car3dwall;

import android.graphics.Color;

/** Compile-time stub matching the shipped Paints API. */
final class Paints {
    static final Paints LEGACY = new Paints(new Finish[0], 0);
    final Finish[] colors;
    final int defaultIndex;

    static final class Finish {
        final PaintMaterial material;
        final float metalness;
        final String name;
        final int rgb;
        final float roughness;
        Finish(String name, int rgb, float metalness, float roughness) {
            this.name = name; this.rgb = rgb; this.metalness = metalness; this.roughness = roughness; this.material = null;
        }
        Finish(int rgb, PaintMaterial material) {
            this.name = "自定义"; this.rgb = rgb; this.material = material; this.metalness = 0f; this.roughness = 0f;
        }
        Finish editable() { return this; }
    }

    private Paints(Finish[] colors, int defaultIndex) { this.colors = colors; this.defaultIndex = defaultIndex; }

    static int parse(String s) { return 0; }
    static Paints read(org.json.JSONObject o) throws org.json.JSONException { return LEGACY; }
    int index(int rgb) { return -1; }

    static final class Editor {
        boolean comparing;
        int cursor;
        int drag;
        final float[] hsv = new float[3];
        boolean material;
        boolean night;
        Finish preview;
        Editor(Finish finish, boolean night) { this.night = night; this.preview = finish; }
        static int sliderY(int i) { return 0; }
        static float presetWidth() { return 0f; }
        static float presetCenter(int i) { return 0f; }
        static int presetAt(float x, float y) { return -1; }
        Finish shown() { return preview; }
        void apply(PaintMaterial material) {}
        void begin(float x, float y) {}
        String hex() { return "000000"; }
        void key(int index) {}
        void move(float x, float y) {}
    }
}
