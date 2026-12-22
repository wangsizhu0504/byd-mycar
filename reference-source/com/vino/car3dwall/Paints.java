package com.vino.car3dwall;

import android.graphics.Color;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Paints {
    static final Paints LEGACY = new Paints(new Finish[]{new Finish("冰川蓝", 8955588, 0.72f, 0.25f), new Finish("雪域白", 16053750, 0.3f, 0.24f), new Finish("时光灰", 8554123, 0.78f, 0.24f), new Finish("玄空黑", 3158838, 0.66f, 0.21f), new Finish("赤帝红", 11867686, 0.62f, 0.23f), new Finish("极光蓝", 1459590, 0.66f, 0.23f), new Finish("千山翠", 2315852, 0.74f, 0.215f)}, 0);
    final Finish[] colors;
    final int defaultIndex;

    static final class Finish {
        static final int RECOMMENDED_COAT = 83;
        final PaintMaterial material;
        final float metalness;
        final String name;
        final int rgb;
        final float roughness;

        Finish(String str, int i, float f, float f2) {
            this.name = str;
            this.rgb = 16777215 & i;
            this.metalness = f;
            this.roughness = f2;
            this.material = null;
        }

        Finish(int i, PaintMaterial paintMaterial) {
            this.name = "自定义";
            this.rgb = i & 16777215;
            this.material = paintMaterial;
            this.metalness = paintMaterial.metal / 100.0f;
            this.roughness = paintMaterial.rough / 100.0f;
        }

        Finish editable() {
            return this.material != null ? this : new Finish(this.rgb, new PaintMaterial(Math.round(this.roughness * 100.0f), Math.round(this.metalness * 100.0f), RECOMMENDED_COAT));
        }

        float coat() {
            PaintMaterial paintMaterial = this.material;
            return (paintMaterial == null ? RECOMMENDED_COAT : paintMaterial.coat) / 100.0f;
        }
    }

    private Paints(Finish[] finishArr, int i) {
        this.colors = finishArr;
        this.defaultIndex = i;
    }

    static int parse(String str) {
        if (str == null || !str.matches("#[0-9a-fA-F]{6}")) {
            throw new IllegalArgumentException("Invalid paint");
        }
        return Integer.parseInt(str.substring(1), 16);
    }

    static Paints read(JSONObject jSONObject) throws JSONException {
        String string = jSONObject.getString("default");
        JSONArray jSONArray = jSONObject.getJSONArray("colors");
        if (jSONArray.length() < 1 || jSONArray.length() > 6) {
            throw new JSONException("Expected 1–6 factory finishes");
        }
        int length = jSONArray.length();
        Finish[] finishArr = new Finish[length];
        int i = -1;
        for (int i2 = 0; i2 < length; i2++) {
            JSONObject jSONObject2 = jSONArray.getJSONObject(i2);
            String string2 = jSONObject2.getString("name");
            int i3 = parse(jSONObject2.getString("color"));
            float f = (float) jSONObject2.getDouble("metalness");
            float f2 = (float) jSONObject2.getDouble("roughness");
            if (string2.trim().isEmpty() || f < 0.0f || f > 1.0f || f2 < 0.0f || f2 > 1.0f) {
                throw new JSONException("Invalid finish");
            }
            for (int i4 = 0; i4 < i2; i4++) {
                if (finishArr[i4].name.equals(string2) || finishArr[i4].rgb == i3) {
                    throw new JSONException("Duplicate finish");
                }
            }
            if (string2.equals(string)) {
                i = i2;
            }
            finishArr[i2] = new Finish(string2, i3, f, f2);
        }
        if (i < 0) {
            throw new JSONException("Missing default finish");
        }
        return new Paints(finishArr, i);
    }

    int index(int i) {
        int i2 = 0;
        while (true) {
            Finish[] finishArr = this.colors;
            if (i2 >= finishArr.length) {
                return -1;
            }
            if (finishArr[i2].rgb == i) {
                return i2;
            }
            i2++;
        }
    }

    static final class Editor {
        static final String HEX = "0123456789ABCDEF";
        static final int HUE = 2;
        static final int PAD_BOTTOM = 242;
        static final int PAD_TOP = 140;
        static final int PRESET_HEIGHT = 46;
        static final int PRESET_LEFT = 28;
        static final int PRESET_RIGHT = 416;
        static final int PRESET_TOP = 140;
        static final int SLIDER = 3;
        static final int SV = 1;
        static final int TRACK_LEFT = 84;
        static final int TRACK_RIGHT = 360;
        boolean comparing;
        int cursor;
        int drag;
        final float[] hsv;
        boolean material;
        boolean night;
        Finish preview;

        static int sliderY(int i) {
            return (i * 75) + 241;
        }

        static float presetWidth() {
            return 388.0f / PaintMaterial.PRESETS.length;
        }

        static float presetCenter(int i) {
            return ((i + 0.5f) * presetWidth()) + 28.0f;
        }

        static int presetAt(float f, float f2) {
            if (f < 28.0f || f >= 416.0f || f2 < 136.0f || f2 >= 190.0f) {
                return -1;
            }
            return (int) ((f - 28.0f) / presetWidth());
        }

        Editor(Finish finish, boolean z) {
            float[] fArr = new float[SLIDER];
            this.hsv = fArr;
            this.night = z;
            Finish finishEditable = finish.editable();
            this.preview = finishEditable;
            Color.colorToHSV(finishEditable.rgb | (-16777216), fArr);
        }

        Finish shown() {
            return this.comparing ? new Finish(this.preview.rgb, PaintMaterial.DEFAULT) : this.preview;
        }

        void apply(PaintMaterial paintMaterial) {
            if (this.preview.material != paintMaterial) {
                this.preview = new Finish(this.preview.rgb, paintMaterial);
            }
        }

        void begin(float f, float f2) {
            this.drag = 0;
            this.comparing = false;
            if (f < 22.0f || f > 422.0f) {
                return;
            }
            if (!this.material) {
                if (f2 >= 134.0f && f2 <= 246.0f) {
                    this.drag = SV;
                    return;
                } else {
                    if (f2 < 250.0f || f2 > 305.0f) {
                        return;
                    }
                    this.drag = HUE;
                    return;
                }
            }
            if (f2 >= 425.0f && f2 < 477.0f && f >= 28.0f && f < 240.0f) {
                this.comparing = true;
                return;
            }
            for (int i = 0; i < PaintMaterial.CONTROLS.length; i += SV) {
                if (Math.abs(f2 - sliderY(i)) <= 23.0f && f >= 64.0f && f <= 380.0f) {
                    this.drag = i + SLIDER;
                }
            }
        }

        String hex() {
            return String.format(Locale.ROOT, "%06X", Integer.valueOf(this.preview.rgb));
        }

        private void set(int i) {
            this.preview = new Finish(i, this.preview.material);
            Color.colorToHSV(i | (-16777216), this.hsv);
        }

        void key(int i) {
            if (i < 0 || i >= 16) {
                return;
            }
            int i2 = (5 - this.cursor) * 4;
            set((i << i2) | (this.preview.rgb & (~(15 << i2))));
            this.cursor = (this.cursor + SV) % 6;
        }

        void move(float f, float f2) {
            if (this.drag >= SLIDER) {
                apply(this.preview.material.slide(PaintMaterial.CONTROLS[this.drag - SLIDER], (f - 84.0f) / 276.0f));
                return;
            }
            float fMax = Math.max(0.0f, Math.min(1.0f, (f - 28.0f) / 388.0f));
            int i = this.drag;
            if (i == SV) {
                float[] fArr = this.hsv;
                fArr[SV] = fMax;
                fArr[HUE] = Math.max(0.0f, Math.min(1.0f, (242.0f - f2) / 102.0f));
            } else if (i != HUE) {
                return;
            } else {
                this.hsv[0] = fMax * 359.99f;
            }
            int iHSVToColor = Color.HSVToColor(this.hsv) & 16777215;
            if (this.preview.rgb != iHSVToColor) {
                this.preview = new Finish(iHSVToColor, this.preview.material);
            }
        }
    }
}
