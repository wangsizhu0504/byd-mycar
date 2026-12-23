package com.vino.car3dwall;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
final class UiTheme {
    static final float ICON_STROKE = 2.0f;
    static final float RADIUS_CARD = 22.0f;
    static final float RADIUS_CONTROL = 16.0f;
    static final float RADIUS_DRAWER = 30.0f;
    static final float RADIUS_PILL = 999.0f;
    static final float RADIUS_SM = 12.0f;
    static final float SPACE_1 = 4.0f;
    static final float SPACE_2 = 8.0f;
    static final float SPACE_3 = 12.0f;
    static final float SPACE_4 = 16.0f;
    static final float SPACE_5 = 20.0f;
    static final float SPACE_6 = 24.0f;
    static final float SPACE_7 = 32.0f;
    static final float SPACE_8 = 40.0f;
    static final float STROKE = 1.0f;
    static final float TYPE_BODY = 16.0f;
    static final float TYPE_CAPTION = 12.5f;
    static final float TYPE_DISPLAY = 88.0f;
    static final float TYPE_LABEL = 14.0f;
    static final float TYPE_METRIC = 23.0f;
    static final float TYPE_MICRO = 11.5f;
    static final float TYPE_TITLE = 20.0f;
    private static final Typeface DISPLAY = Typeface.create("sans-serif-condensed", 1);
    private static final Typeface LIGHT = Typeface.create("sans-serif-light", 0);
    private static final Typeface REGULAR = Typeface.create("sans-serif", 0);
    private static final Typeface MEDIUM = Typeface.create("sans-serif-medium", 0);
    private static final Typeface BOLD = Typeface.create("sans-serif", 1);

    static int accent(boolean z) {
        return -4806401;
    }

    static int accentInk(boolean z) {
        return -15593941;
    }

    static int card(boolean z) {
        return -434826198;
    }

    static int cardElevated(boolean z) {
        return -98821579;
    }

    static int cardStroke(boolean z) {
        return 1124073471;
    }

    static int divider(boolean z) {
        return 922746879;
    }

    static int highlight(boolean z) {
        return -34872;
    }

    static int ink(boolean z) {
        return -1;
    }

    static int metric(boolean z) {
        return -8588632;
    }

    static int metricFill(boolean z) {
        return 779940520;
    }

    static int muted(boolean z) {
        return -3813920;
    }

    static int scrim(boolean z) {
        return -871889135;
    }

    static int selected(boolean z) {
        return 1438034175;
    }

    static int track(boolean z) {
        return 822083583;
    }

    static int warn(boolean z) {
        return -11930;
    }

    private UiTheme() {
    }

    static int good(boolean z) {
        return metric(z);
    }

    static Typeface light() {
        return LIGHT;
    }

    static Typeface regular() {
        return REGULAR;
    }

    static Typeface medium() {
        return MEDIUM;
    }

    static Typeface bold() {
        return BOLD;
    }

    static Typeface display() {
        return DISPLAY;
    }

    static void reset(Paint paint) {
        paint.setShader(null);
        paint.setPathEffect(null);
        paint.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        paint.setStyle(Paint.Style.FILL);
        paint.setStrokeCap(Paint.Cap.BUTT);
        paint.setStrokeJoin(Paint.Join.MITER);
        paint.setAlpha(255);
        paint.setLetterSpacing(0.0f);
        paint.setFontFeatureSettings(null);
    }

    static void card(Canvas canvas, Paint paint, RectF rectF, float f, int i, int i2) {
        reset(paint);
        paint.setColor(i);
        canvas.drawRoundRect(rectF, f, f, paint);
        if (i2 != 0) {
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(STROKE);
            paint.setColor(i2);
            canvas.drawRoundRect(rectF, f, f, paint);
        }
    }

    static void glass(Canvas canvas, Paint paint, RectF rectF, float f, boolean z, boolean z2) {
        reset(paint);
        int i = z2 ? -98492608 : -266659276;
        int i2 = z2 ? -183365598 : -367980511;
        int i3 = z2 ? 1392508927 : 1124073471;
        paint.setStyle(Paint.Style.FILL);
        paint.setShadowLayer(z2 ? 26.0f : 20.0f, 0.0f, z2 ? 10.0f : SPACE_2, z2 ? -1610612736 : -1728053248);
        paint.setShader(new LinearGradient(rectF.left, rectF.top, rectF.right, rectF.bottom, i, i2, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, f, f, paint);
        paint.setShader(null);
        paint.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(STROKE);
        paint.setColor(i3);
        canvas.drawRoundRect(rectF, f, f, paint);
    }

    static void outline(Canvas canvas, Paint paint, RectF rectF, float f, int i, float f2) {
        reset(paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(f2);
        paint.setColor(i);
        canvas.drawRoundRect(rectF, f, f, paint);
    }

    private static void prepareText(Paint paint, float f, int i, Typeface typeface, Paint.Align align) {
        float f2;
        reset(paint);
        paint.setTypeface(typeface);
        paint.setTextSize(f);
        paint.setColor(i);
        paint.setTextAlign(align);
        paint.setSubpixelText(true);
        paint.setAntiAlias(true);
        if (f >= SPACE_6) {
            f2 = -0.015f;
        } else {
            f2 = f <= TYPE_CAPTION ? 0.02f : 0.0f;
        }
        paint.setLetterSpacing(f2);
    }

    static void text(Canvas canvas, Paint paint, String str, float f, float f2, float f3, int i, Typeface typeface, Paint.Align align) {
        prepareText(paint, f3, i, typeface, align);
        canvas.drawText(str, f, f2, paint);
    }

    static void centered(Canvas canvas, Paint paint, String str, float f, float f2, float f3, int i, Typeface typeface) {
        prepareText(paint, f3, i, typeface, Paint.Align.CENTER);
        canvas.drawText(str, f, f2 - ((paint.ascent() + paint.descent()) * 0.5f), paint);
    }

    static void textNumeric(Canvas canvas, Paint paint, String str, float f, float f2, float f3, int i, Typeface typeface, Paint.Align align) {
        prepareText(paint, f3, i, typeface, align);
        paint.setFontFeatureSettings("tnum");
        canvas.drawText(str, f, f2, paint);
    }

    static void centeredNumeric(Canvas canvas, Paint paint, String str, float f, float f2, float f3, int i, Typeface typeface) {
        prepareText(paint, f3, i, typeface, Paint.Align.CENTER);
        paint.setFontFeatureSettings("tnum");
        canvas.drawText(str, f, f2 - ((paint.ascent() + paint.descent()) * 0.5f), paint);
    }

    static void pill(Canvas canvas, Paint paint, float f, float f2, float f3, float f4, String str, int i, int i2) {
        float f5 = f3 * 0.5f;
        float f6 = f4 * 0.5f;
        card(canvas, paint, new RectF(f - f5, f2 - f6, f5 + f, f2 + f6), f6, i, 0);
        centered(canvas, paint, str, f, f2, TYPE_LABEL, i2, MEDIUM);
    }

    static void divider(Canvas canvas, Paint paint, float f, float f2, float f3, int i) {
        reset(paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(STROKE);
        paint.setColor(i);
        canvas.drawLine(f, f3, f2, f3, paint);
    }

    static void check(Canvas canvas, Paint paint, float f, float f2, float f3, int i, float f4) {
        reset(paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(f4);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
        paint.setColor(i);
        Path path = new Path();
        path.moveTo(f - (0.42f * f3), (0.02f * f3) + f2);
        path.lineTo(f - (0.1f * f3), (0.32f * f3) + f2);
        path.lineTo(f + (0.46f * f3), f2 - (f3 * 0.34f));
        canvas.drawPath(path, paint);
    }

    static void toggle(Canvas canvas, Paint paint, RectF rectF, boolean z, boolean z2) {
        int iAccentInk;
        float fHeight = rectF.height();
        float f = fHeight * 0.5f;
        card(canvas, paint, rectF, f, z ? accent(z2) : track(z2), 0);
        float f2 = fHeight * 0.38f;
        float f3 = z ? rectF.right - f : rectF.left + f;
        reset(paint);
        if (z) {
            iAccentInk = accentInk(z2);
        } else {
            iAccentInk = z2 ? -1971974 : -1;
        }
        paint.setColor(iAccentInk);
        paint.setShadowLayer(3.0f, 0.0f, STROKE, 855638016);
        canvas.drawCircle(f3, rectF.centerY(), f2, paint);
    }

    static void dockIcon(Canvas canvas, Paint paint, int i, float f, float f2, float f3, int i2) {
        float f4;
        float f5;
        Canvas canvas2 = canvas;
        Paint paint2 = paint;
        reset(paint2);
        paint2.setStyle(Paint.Style.STROKE);
        paint2.setStrokeWidth(ICON_STROKE);
        paint2.setStrokeCap(Paint.Cap.ROUND);
        paint2.setStrokeJoin(Paint.Join.ROUND);
        paint2.setColor(i2);
        float f6 = f3 * 0.5f;
        if (i == 0) {
            float f7 = 0.78f * f6;
            canvas2.drawRoundRect(new RectF(f - f6, f2 - f7, f + f6, f7 + f2), SPACE_1, SPACE_1, paint2);
            float f8 = 0.28f * f6;
            canvas2.drawCircle(f - (0.35f * f6), f2 - f8, 0.18f * f6, paint2);
            float f9 = f - (0.1f * f6);
            canvas2.drawLine(f - (0.55f * f6), (0.45f * f6) + f2, f9, f2, paint2);
            float f10 = f + f8;
            float f11 = f2 + (0.36f * f6);
            canvas.drawLine(f9, f2, f10, f11, paint);
            canvas.drawLine(f10, f11, f + (0.56f * f6), f2 + (f6 * 0.08f), paint);
            return;
        }
        if (i == 1) {
            Path path = new Path();
            float f12 = f2 - f6;
            path.moveTo(f, f12);
            float f13 = f6 * 0.6f;
            float f14 = f2 - (0.2f * f6);
            float f15 = f2 + (0.25f * f6);
            path.cubicTo(f - f13, f14, f - f6, f15, f, f2 + f6);
            path.cubicTo(f + f6, f15, f + f13, f14, f, f12);
            canvas2.drawPath(path, paint);
            canvas2.drawCircle(f - (0.16f * f6), f2 + (0.28f * f6), f6 * 0.15f, paint);
            return;
        }
        if (i == 2) {
            float f16 = f - f6;
            float f17 = f2 - f6;
            float f18 = 0.42f * f6 * 1.6f;
            float f19 = f16 + f18;
            float f20 = f17 + f18;
            canvas2.drawRoundRect(new RectF(f16, f17, f19, f20), 3.0f, 3.0f, paint2);
            float f21 = f + f6;
            float f22 = f21 - f18;
            canvas2.drawRoundRect(new RectF(f22, f17, f21, f20), 3.0f, 3.0f, paint2);
            float f23 = f2 + f6;
            float f24 = f23 - f18;
            canvas2.drawRoundRect(new RectF(f16, f24, f19, f23), 3.0f, 3.0f, paint2);
            canvas2.drawRoundRect(new RectF(f22, f24, f21, f23), 3.0f, 3.0f, paint2);
            return;
        }
        if (i != 3) {
            if (i == 4) {
                float f25 = 0.88f * f6;
                float f26 = f2 - (f6 * 0.08f);
                canvas2.drawRoundRect(new RectF(f - f25, f26, f25 + f, f2 + (0.42f * f6)), SPACE_1, SPACE_1, paint2);
                Path path2 = new Path();
                float f27 = 0.52f * f6;
                path2.moveTo(f - f27, f26);
                float f28 = 0.28f * f6;
                float f29 = f2 - (f6 * 0.5f);
                path2.lineTo(f - f28, f29);
                path2.lineTo(f + f28, f29);
                path2.lineTo(f27 + f, f26);
                canvas2.drawPath(path2, paint2);
                float f30 = 0.48f * f6;
                float f31 = (0.46f * f6) + f2;
                float f32 = f6 * 0.17f;
                canvas2.drawCircle(f - f30, f31, f32, paint2);
                canvas2.drawCircle(f30 + f, f31, f32, paint2);
                return;
            }
            float f33 = 0.55f * f6;
            canvas2.drawOval(new RectF(f - f6, f2 - f33, f + f6, f33 + f2), paint2);
            canvas2.drawCircle(f, f2, 0.25f * f6, paint2);
            float f34 = 0.82f * f6;
            float f35 = f6 * 0.78f;
            canvas2.drawLine(f - f34, f2 + f35, f34 + f, f2 - f35, paint2);
            return;
        }
        int i3 = -1;
        while (i3 <= 1) {
            float f36 = f2 + (i3 * f6 * 0.62f);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(ICON_STROKE);
            paint2.setColor(i2);
            canvas2.drawLine(f - f6, f36, f + f6, f36, paint2);
            Canvas canvas3 = canvas2;
            Paint paint3 = paint2;
            if (i3 == 0) {
                f4 = f6 * 0.35f;
            } else {
                if (i3 < 0) {
                    f5 = f - (0.3f * f6);
                } else {
                    f4 = 0.05f * f6;
                }
                paint3.setStyle(Paint.Style.FILL);
                canvas3.drawCircle(f5, f36, 3.2f, paint3);
                i3++;
                paint2 = paint3;
                canvas2 = canvas3;
            }
            f5 = f4 + f;
            paint3.setStyle(Paint.Style.FILL);
            canvas3.drawCircle(f5, f36, 3.2f, paint3);
            i3++;
            paint2 = paint3;
            canvas2 = canvas3;
        }
    }
}
