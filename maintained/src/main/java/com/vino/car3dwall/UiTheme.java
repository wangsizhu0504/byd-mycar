package com.vino.car3dwall;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;

/**
 * Shared visual tokens and primitive drawing helpers for the rebuilt HUD.
 * Keeping colours, radii and typography here makes the hand-drawn Canvas UI
 * consistent and easy to restyle.
 */
final class UiTheme {
    static final float RADIUS_CARD = 22f;
    static final float RADIUS_CONTROL = 14f;
    static final float RADIUS_PILL = 999f;
    static final float STROKE = 1.1f;

    private static final Typeface LIGHT = Typeface.create("sans-serif-light", Typeface.NORMAL);
    private static final Typeface REGULAR = Typeface.create("sans-serif", Typeface.NORMAL);
    private static final Typeface MEDIUM = Typeface.create("sans-serif-medium", Typeface.NORMAL);

    private UiTheme() {
    }

    static int ink(boolean night) { return night ? 0xFFF2F7FF : 0xFF0D1A28; }
    static int muted(boolean night) { return night ? 0xFFA8B7CC : 0xFF52637A; }
    static int accent(boolean night) { return night ? 0xFF5FD4FF : 0xFF087EA4; }
    static int accentInk(boolean night) { return night ? 0xFF05141F : 0xFFFFFFFF; }
    static int card(boolean night) { return night ? 0xD9111826 : 0xE6FFFFFF; }
    static int cardElevated(boolean night) { return night ? 0xEB172234 : 0xF7FFFFFF; }
    static int cardStroke(boolean night) { return night ? 0x2EFFFFFF : 0x1A0D1A28; }
    static int track(boolean night) { return night ? 0x24FFFFFF : 0x140D1A28; }
    static int selected(boolean night) { return night ? 0x385FD4FF : 0x26087EA4; }
    static int scrim(boolean night) { return night ? 0xA6090D14 : 0x7A101A28; }
    static int good(boolean night) { return night ? 0xFF68E3A2 : 0xFF0E7A4C; }
    static int warn(boolean night) { return night ? 0xFFFFC06B : 0xFFB85D00; }
    static int divider(boolean night) { return night ? 0x22FFFFFF : 0x1F0D1A28; }

    static Typeface light() { return LIGHT; }
    static Typeface regular() { return REGULAR; }
    static Typeface medium() { return MEDIUM; }

    static void reset(Paint p) {
        p.setShader(null);
        p.setPathEffect(null);
        p.setShadowLayer(0f, 0f, 0f, 0);
        p.setStyle(Paint.Style.FILL);
        p.setStrokeCap(Paint.Cap.BUTT);
        p.setStrokeJoin(Paint.Join.MITER);
        p.setAlpha(255);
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

    static void outline(Canvas c, Paint p, RectF r, float radius, int color, float width) {
        reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(width);
        p.setColor(color);
        c.drawRoundRect(r, radius, radius, p);
    }

    static void text(Canvas c, Paint p, String s, float x, float baseline, float size, int color,
                     Typeface typeface, Paint.Align align) {
        reset(p);
        p.setTypeface(typeface);
        p.setTextSize(size);
        p.setColor(color);
        p.setTextAlign(align);
        p.setSubpixelText(true);
        p.setAntiAlias(true);
        c.drawText(s, x, baseline, p);
    }

    static void centered(Canvas c, Paint p, String s, float cx, float cy, float size, int color,
                         Typeface typeface) {
        reset(p);
        p.setTypeface(typeface);
        p.setTextSize(size);
        p.setColor(color);
        p.setTextAlign(Paint.Align.CENTER);
        p.setSubpixelText(true);
        c.drawText(s, cx, cy - ((p.ascent() + p.descent()) * 0.5f), p);
    }

    static void pill(Canvas c, Paint p, float cx, float cy, float w, float h, String label, int fill, int textColor) {
        RectF r = new RectF(cx - w * 0.5f, cy - h * 0.5f, cx + w * 0.5f, cy + h * 0.5f);
        card(c, p, r, h * 0.5f, fill, 0);
        centered(c, p, label, cx, cy, 14.5f, textColor, MEDIUM);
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
        p.setColor(checked ? accentInk(night) : (night ? 0xFFD8E3F4 : 0xFFFFFFFF));
        c.drawCircle(cx, r.centerY(), thumbR, p);
    }

    /** Four simple line icons used by the bottom dock. */
    static void dockIcon(Canvas c, Paint p, int icon, float cx, float cy, float size, int color) {
        reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2.2f);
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
                    c.drawLine(cx - s, y, cx + s, y, p);
                    float knob = i == 0 ? cx + s * 0.35f : (i < 0 ? cx - s * 0.3f : cx + s * 0.05f);
                    reset(p);
                    p.setColor(color);
                    c.drawCircle(knob, y, 3.2f, p);
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(2.2f);
                    p.setStrokeCap(Paint.Cap.ROUND);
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
