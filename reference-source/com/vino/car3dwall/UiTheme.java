package com.vino.car3dwall;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
final class UiTheme {
    static final float RADIUS_CARD = 22.0f;
    static final float RADIUS_CONTROL = 14.0f;
    static final float RADIUS_PILL = 999.0f;
    static final float STROKE = 1.1f;
    private static final Typeface LIGHT = Typeface.create("sans-serif-light", 0);
    private static final Typeface REGULAR = Typeface.create("sans-serif", 0);
    private static final Typeface MEDIUM = Typeface.create("sans-serif-medium", 0);

    static int accent(boolean z) {
        return z ? -10496769 : -16220508;
    }

    static int accentInk(boolean z) {
        return z ? -16444385 : -1;
    }

    static int card(boolean z) {
        return z ? -653191130 : -419430401;
    }

    static int cardElevated(boolean z) {
        return z ? -350805452 : -134217729;
    }

    static int cardStroke(boolean z) {
        return z ? 788529151 : 437066280;
    }

    static int divider(boolean z) {
        return z ? 587202559 : 520952360;
    }

    static int good(boolean z) {
        return z ? -9903198 : -15828404;
    }

    static int ink(boolean z) {
        return z ? -854017 : -15918552;
    }

    static int muted(boolean z) {
        return z ? -5720116 : -11377798;
    }

    static int scrim(boolean z) {
        return z ? -1509356268 : 2047875624;
    }

    static int selected(boolean z) {
        return z ? 945804543 : 638090916;
    }

    static int track(boolean z) {
        return z ? 620756991 : 336402984;
    }

    static int warn(boolean z) {
        return z ? -16277 : -4694784;
    }

    private UiTheme() {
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

    static void reset(Paint paint) {
        paint.setShader(null);
        paint.setPathEffect(null);
        paint.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        paint.setStyle(Paint.Style.FILL);
        paint.setStrokeCap(Paint.Cap.BUTT);
        paint.setStrokeJoin(Paint.Join.MITER);
        paint.setAlpha(255);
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

    static void outline(Canvas canvas, Paint paint, RectF rectF, float f, int i, float f2) {
        reset(paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(f2);
        paint.setColor(i);
        canvas.drawRoundRect(rectF, f, f, paint);
    }

    static void text(Canvas canvas, Paint paint, String str, float f, float f2, float f3, int i, Typeface typeface, Paint.Align align) {
        reset(paint);
        paint.setTypeface(typeface);
        paint.setTextSize(f3);
        paint.setColor(i);
        paint.setTextAlign(align);
        paint.setSubpixelText(true);
        paint.setAntiAlias(true);
        canvas.drawText(str, f, f2, paint);
    }

    static void centered(Canvas canvas, Paint paint, String str, float f, float f2, float f3, int i, Typeface typeface) {
        reset(paint);
        paint.setTypeface(typeface);
        paint.setTextSize(f3);
        paint.setColor(i);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setSubpixelText(true);
        canvas.drawText(str, f, f2 - ((paint.ascent() + paint.descent()) * 0.5f), paint);
    }

    static void pill(Canvas canvas, Paint paint, float f, float f2, float f3, float f4, String str, int i, int i2) {
        float f5 = f3 * 0.5f;
        float f6 = f4 * 0.5f;
        card(canvas, paint, new RectF(f - f5, f2 - f6, f5 + f, f2 + f6), f6, i, 0);
        centered(canvas, paint, str, f, f2, 14.5f, i2, MEDIUM);
    }

    static void divider(Canvas canvas, Paint paint, float f, float f2, float f3, int i) {
        reset(paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(1.0f);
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
            iAccentInk = z2 ? -2563084 : -1;
        }
        paint.setColor(iAccentInk);
        canvas.drawCircle(f3, rectF.centerY(), f2, paint);
    }

    static void dockIcon(Canvas canvas, Paint paint, int i, float f, float f2, float f3, int i2) {
        float f4;
        float f5;
        reset(paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(2.2f);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
        paint.setColor(i2);
        float f6 = f3 * 0.5f;
        if (i == 0) {
            float f7 = 0.78f * f6;
            canvas.drawRoundRect(new RectF(f - f6, f2 - f7, f + f6, f7 + f2), 4.0f, 4.0f, paint);
            float f8 = 0.28f * f6;
            canvas.drawCircle(f - (0.35f * f6), f2 - f8, 0.18f * f6, paint);
            float f9 = f - (0.1f * f6);
            canvas.drawLine(f - (0.55f * f6), f2 + (0.45f * f6), f9, f2, paint);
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
            float f15 = (0.25f * f6) + f2;
            path.cubicTo(f - f13, f14, f - f6, f15, f, f2 + f6);
            path.cubicTo(f + f6, f15, f + f13, f14, f, f12);
            canvas.drawPath(path, paint);
            canvas.drawCircle(f - (0.16f * f6), f2 + (0.28f * f6), f6 * 0.15f, paint);
            return;
        }
        if (i == 2) {
            float f16 = f - f6;
            float f17 = f2 - f6;
            float f18 = 0.42f * f6 * 1.6f;
            float f19 = f16 + f18;
            float f20 = f17 + f18;
            canvas.drawRoundRect(new RectF(f16, f17, f19, f20), 3.0f, 3.0f, paint);
            float f21 = f + f6;
            float f22 = f21 - f18;
            canvas.drawRoundRect(new RectF(f22, f17, f21, f20), 3.0f, 3.0f, paint);
            float f23 = f2 + f6;
            float f24 = f23 - f18;
            canvas.drawRoundRect(new RectF(f16, f24, f19, f23), 3.0f, 3.0f, paint);
            canvas.drawRoundRect(new RectF(f22, f24, f21, f23), 3.0f, 3.0f, paint);
            return;
        }
        if (i != 3) {
            float f25 = 0.55f * f6;
            canvas.drawOval(new RectF(f - f6, f2 - f25, f + f6, f25 + f2), paint);
            canvas.drawCircle(f, f2, 0.25f * f6, paint);
            float f26 = 0.82f * f6;
            float f27 = f6 * 0.78f;
            canvas.drawLine(f - f26, f2 + f27, f26 + f, f2 - f27, paint);
            return;
        }
        for (int i3 = -1; i3 <= 1; i3++) {
            float f28 = f2 + (i3 * f6 * 0.62f);
            canvas.drawLine(f - f6, f28, f + f6, f28, paint);
            if (i3 == 0) {
                f4 = f6 * 0.35f;
            } else {
                if (i3 < 0) {
                    f5 = f - (0.3f * f6);
                } else {
                    f4 = 0.05f * f6;
                }
                reset(paint);
                paint.setColor(i2);
                canvas.drawCircle(f5, f28, 3.2f, paint);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(2.2f);
                paint.setStrokeCap(Paint.Cap.ROUND);
            }
            f5 = f4 + f;
            reset(paint);
            paint.setColor(i2);
            canvas.drawCircle(f5, f28, 3.2f, paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(2.2f);
            paint.setStrokeCap(Paint.Cap.ROUND);
        }
    }
}
