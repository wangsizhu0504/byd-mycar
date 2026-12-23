package com.vino.car3dwall;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;

/**
 * Design tokens and primitives for 小迪桌面.
 *
 * <p>Palette, typography, spacing, radii, strokes and glass elevation are
 * defined here once and consumed by both Hud and HudLayout. The dark palette
 * follows the reference's deep violet glass + neon green telemetry + pink
 * media accent; light mode is a high-contrast white glass counterpart.
 */
final class UiTheme {
    // Backwards-compatible aliases; UiTokens is the single source of truth.
    static final float SPACE_1 = UiTokens.SPACE_1;
    static final float SPACE_2 = UiTokens.SPACE_2;
    static final float SPACE_3 = UiTokens.SPACE_3;
    static final float SPACE_4 = UiTokens.SPACE_4;
    static final float SPACE_5 = UiTokens.SPACE_5;
    static final float SPACE_6 = UiTokens.SPACE_6;
    static final float SPACE_7 = UiTokens.SPACE_7;
    static final float SPACE_8 = UiTokens.SPACE_8;
    static final float RADIUS_SM = UiTokens.RADIUS_SM;
    static final float RADIUS_CONTROL = UiTokens.RADIUS_CONTROL;
    static final float RADIUS_CARD = UiTokens.RADIUS_CARD;
    static final float RADIUS_DRAWER = UiTokens.RADIUS_DRAWER;
    static final float RADIUS_PILL = UiTokens.RADIUS_PILL;
    static final float STROKE = UiTokens.STROKE;
    static final float ICON_STROKE = UiTokens.ICON_STROKE;
    static final float TYPE_DISPLAY = UiTokens.TYPE_DISPLAY;
    static final float TYPE_METRIC = UiTokens.TYPE_METRIC;
    static final float TYPE_TITLE = UiTokens.TYPE_TITLE;
    static final float TYPE_BODY = UiTokens.TYPE_BODY;
    static final float TYPE_LABEL = UiTokens.TYPE_LABEL;
    static final float TYPE_CAPTION = UiTokens.TYPE_CAPTION;
    static final float TYPE_MICRO = UiTokens.TYPE_MICRO;

    private static final Typeface DISPLAY = Typeface.create("sans-serif-condensed", Typeface.BOLD);
    private static final Typeface LIGHT = Typeface.create("sans-serif-light", Typeface.NORMAL);
    private static final Typeface REGULAR = Typeface.create("sans-serif", Typeface.NORMAL);
    private static final Typeface MEDIUM = Typeface.create("sans-serif-medium", Typeface.NORMAL);
    private static final Typeface BOLD = Typeface.create("sans-serif", Typeface.BOLD);

    private UiTheme() {
    }

    // ---- Colour tokens ---------------------------------------------------
    static int ink(boolean night) { return night ? 0xFFF7F9FF : 0xFF131827; }
    static int muted(boolean night) { return night ? 0xFFADB7CE : 0xFF596276; }
    /** Interactive violet accent. */
    static int accent(boolean night) { return night ? 0xFFA99BFF : 0xFF6252D9; }
    static int accentInk(boolean night) { return night ? 0xFF130F2B : 0xFFFFFFFF; }
    /** Neon green used for vehicle telemetry like the reference top bar. */
    static int metric(boolean night) { return night ? 0xFF7CF2A8 : 0xFF12803F; }
    /** Pink used for the scene/mini-card progress accent. */
    static int highlight(boolean night) { return night ? 0xFFFF77C8 : 0xFFD33D9E; }
    static int good(boolean night) { return metric(night); }
    static int warn(boolean night) { return night ? 0xFFFFC66B : 0xFFB45309; }
    static int card(boolean night) { return night ? 0xCC15142A : 0xE6FFFFFF; }
    static int cardElevated(boolean night) { return night ? 0xEB1B1932 : 0xF2FFFFFF; }
    static int cardStroke(boolean night) { return night ? 0x2BFFFFFF : 0x1F131827; }
    static int track(boolean night) { return night ? 0x24FFFFFF : 0x140F172A; }
    static int selected(boolean night) { return night ? 0x40A99BFF : 0x266252D9; }
    static int scrim(boolean night) { return night ? 0xB0080712 : 0x7A101824; }
    static int divider(boolean night) { return night ? 0x24FFFFFF : 0x1F131827; }

    static Typeface light() { return LIGHT; }
    static Typeface regular() { return REGULAR; }
    static Typeface medium() { return MEDIUM; }
    static Typeface bold() { return BOLD; }
    static Typeface display() { return DISPLAY; }

    static void reset(Paint p) {
        p.setShader(null);
        p.setPathEffect(null);
        p.setShadowLayer(0f, 0f, 0f, 0);
        p.setStyle(Paint.Style.FILL);
        p.setStrokeCap(Paint.Cap.BUTT);
        p.setStrokeJoin(Paint.Join.MITER);
        p.setAlpha(255);
        p.setLetterSpacing(0f);
        p.setFontFeatureSettings(null);
    }

    static void card(Canvas c, Paint p, RectF r, float radius, int fill, int stroke) {
        reset(p);
        p.setColor(fill);
        c.drawRoundRect(r, radius, radius, p);
        if (stroke != 0) {
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(STROKE);
            p.setColor(stroke);
            c.drawRoundRect(r, radius, radius, p);
        }
    }

    /**
     * Translucent layered glass with a soft drop shadow and 1px inner
     * highlight. Used only for major floating surfaces (dock, cards, drawer),
     * not for every small control, to avoid visual noise and overdraw.
     */
    static void glass(Canvas c, Paint p, RectF r, float radius, boolean night, boolean elevated) {
        reset(p);
        int top;
        int bottom;
        int stroke;
        if (night) {
            top = elevated ? 0xF0211F3D : 0xD91C1A36;
            bottom = elevated ? 0xEB121022 : 0xCC10101F;
            stroke = elevated ? 0x36FFFFFF : 0x2BFFFFFF;
        } else {
            top = elevated ? 0xF7FFFFFF : 0xEBFFFFFF;
            bottom = elevated ? 0xEBF5F7FF : 0xD9F3F5FF;
            stroke = 0x24131827;
        }
        p.setStyle(Paint.Style.FILL);
        p.setShadowLayer(elevated ? 22f : 16f, 0f, elevated ? 10f : 7f,
                night ? 0x73000000 : 0x30101830);
        p.setShader(new LinearGradient(r.left, r.top, r.right, r.bottom,
                top, bottom, Shader.TileMode.CLAMP));
        c.drawRoundRect(r, radius, radius, p);
        p.setShader(null);
        p.setShadowLayer(0f, 0f, 0f, 0);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(STROKE);
        p.setColor(stroke);
        c.drawRoundRect(r, radius, radius, p);
    }

    static void outline(Canvas c, Paint p, RectF r, float radius, int color, float width) {
        reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(width);
        p.setColor(color);
        c.drawRoundRect(r, radius, radius, p);
    }

    private static void prepareText(Paint p, float size, int color, Typeface typeface, Paint.Align align) {
        reset(p);
        p.setTypeface(typeface);
        p.setTextSize(size);
        p.setColor(color);
        p.setTextAlign(align);
        p.setSubpixelText(true);
        p.setAntiAlias(true);
        p.setLetterSpacing(size >= 24f ? -0.015f : (size <= TYPE_CAPTION ? 0.02f : 0f));
    }

    static void text(Canvas c, Paint p, String s, float x, float baseline, float size, int color,
                     Typeface typeface, Paint.Align align) {
        prepareText(p, size, color, typeface, align);
        c.drawText(s, x, baseline, p);
    }

    static void centered(Canvas c, Paint p, String s, float cx, float cy, float size, int color,
                         Typeface typeface) {
        prepareText(p, size, color, typeface, Paint.Align.CENTER);
        c.drawText(s, cx, cy - ((p.ascent() + p.descent()) * 0.5f), p);
    }

    /** Tabular-figure variant for timers, FPS, pressure and other changing values. */
    static void textNumeric(Canvas c, Paint p, String s, float x, float baseline, float size, int color,
                            Typeface typeface, Paint.Align align) {
        prepareText(p, size, color, typeface, align);
        p.setFontFeatureSettings("tnum");
        c.drawText(s, x, baseline, p);
    }

    static void centeredNumeric(Canvas c, Paint p, String s, float cx, float cy, float size, int color,
                                Typeface typeface) {
        prepareText(p, size, color, typeface, Paint.Align.CENTER);
        p.setFontFeatureSettings("tnum");
        c.drawText(s, cx, cy - ((p.ascent() + p.descent()) * 0.5f), p);
    }

    static void pill(Canvas c, Paint p, float cx, float cy, float w, float h, String label, int fill, int textColor) {
        RectF r = new RectF(cx - w * 0.5f, cy - h * 0.5f, cx + w * 0.5f, cy + h * 0.5f);
        card(c, p, r, h * 0.5f, fill, 0);
        centered(c, p, label, cx, cy, TYPE_LABEL, textColor, MEDIUM);
    }

    static void divider(Canvas c, Paint p, float x1, float x2, float y, int color) {
        reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(1f);
        p.setColor(color);
        c.drawLine(x1, y, x2, y, p);
    }

    static void check(Canvas c, Paint p, float cx, float cy, float size, int color, float stroke) {
        reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(stroke);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(color);
        android.graphics.Path path = new android.graphics.Path();
        path.moveTo(cx - size * 0.42f, cy + size * 0.02f);
        path.lineTo(cx - size * 0.10f, cy + size * 0.32f);
        path.lineTo(cx + size * 0.46f, cy - size * 0.34f);
        c.drawPath(path, p);
    }

    static void toggle(Canvas c, Paint p, RectF r, boolean checked, boolean night) {
        float h = r.height();
        int fill = checked ? accent(night) : track(night);
        card(c, p, r, h * 0.5f, fill, 0);
        float thumbR = h * 0.38f;
        float cx = checked ? r.right - h * 0.5f : r.left + h * 0.5f;
        reset(p);
        p.setColor(checked ? accentInk(night) : (night ? 0xFFE1E8FA : 0xFFFFFFFF));
        p.setShadowLayer(3f, 0f, 1f, 0x33000000);
        c.drawCircle(cx, r.centerY(), thumbR, p);
    }

    /** Six line icons used by the dock; one stroke weight and one visual family. */
    static void dockIcon(Canvas c, Paint p, int icon, float cx, float cy, float size, int color) {
        reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(ICON_STROKE);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(color);
        float s = size * 0.5f;
        switch (icon) {
            case 0: // wallpaper / picture
                c.drawRoundRect(new RectF(cx - s, cy - s * 0.78f, cx + s, cy + s * 0.78f), 4f, 4f, p);
                c.drawCircle(cx - s * 0.35f, cy - s * 0.28f, s * 0.18f, p);
                c.drawLine(cx - s * 0.55f, cy + s * 0.45f, cx - s * 0.1f, cy, p);
                c.drawLine(cx - s * 0.1f, cy, cx + s * 0.28f, cy + s * 0.36f, p);
                c.drawLine(cx + s * 0.28f, cy + s * 0.36f, cx + s * 0.56f, cy + s * 0.08f, p);
                break;
            case 1: // appearance / droplet
                android.graphics.Path drop = new android.graphics.Path();
                drop.moveTo(cx, cy - s);
                drop.cubicTo(cx - s * 0.6f, cy - s * 0.2f, cx - s, cy + s * 0.25f, cx, cy + s);
                drop.cubicTo(cx + s, cy + s * 0.25f, cx + s * 0.6f, cy - s * 0.2f, cx, cy - s);
                c.drawPath(drop, p);
                c.drawCircle(cx - s * 0.16f, cy + s * 0.28f, s * 0.15f, p);
                break;
            case 2: // widgets
                float r = s * 0.42f;
                c.drawRoundRect(new RectF(cx - s, cy - s, cx - s + r * 1.6f, cy - s + r * 1.6f), 3f, 3f, p);
                c.drawRoundRect(new RectF(cx + s - r * 1.6f, cy - s, cx + s, cy - s + r * 1.6f), 3f, 3f, p);
                c.drawRoundRect(new RectF(cx - s, cy + s - r * 1.6f, cx - s + r * 1.6f, cy + s), 3f, 3f, p);
                c.drawRoundRect(new RectF(cx + s - r * 1.6f, cy + s - r * 1.6f, cx + s, cy + s), 3f, 3f, p);
                break;
            case 3: // system / sliders
                for (int i = -1; i <= 1; i++) {
                    float y = cy + i * s * 0.62f;
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(ICON_STROKE);
                    p.setColor(color);
                    c.drawLine(cx - s, y, cx + s, y, p);
                    float knob = i == 0 ? cx + s * 0.35f : (i < 0 ? cx - s * 0.3f : cx + s * 0.05f);
                    p.setStyle(Paint.Style.FILL);
                    c.drawCircle(knob, y, 3.2f, p);
                }
                break;
            case 4: // vehicle read-only status / car
                c.drawRoundRect(new RectF(cx - s * 0.88f, cy - s * 0.08f, cx + s * 0.88f, cy + s * 0.42f), 4f, 4f, p);
                android.graphics.Path roof = new android.graphics.Path();
                roof.moveTo(cx - s * 0.52f, cy - s * 0.08f);
                roof.lineTo(cx - s * 0.28f, cy - s * 0.5f);
                roof.lineTo(cx + s * 0.28f, cy - s * 0.5f);
                roof.lineTo(cx + s * 0.52f, cy - s * 0.08f);
                c.drawPath(roof, p);
                c.drawCircle(cx - s * 0.48f, cy + s * 0.46f, s * 0.17f, p);
                c.drawCircle(cx + s * 0.48f, cy + s * 0.46f, s * 0.17f, p);
                break;
            case 5: // hide HUD / eye-off
            default:
                c.drawOval(new RectF(cx - s, cy - s * 0.55f, cx + s, cy + s * 0.55f), p);
                c.drawCircle(cx, cy, s * 0.25f, p);
                c.drawLine(cx - s * 0.82f, cy + s * 0.78f, cx + s * 0.82f, cy - s * 0.78f, p);
                break;
        }
    }
}
