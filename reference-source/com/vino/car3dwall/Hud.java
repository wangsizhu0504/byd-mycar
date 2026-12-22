package com.vino.car3dwall;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.opengl.GLES30;
import android.opengl.GLUtils;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import java.io.IOException;
import java.io.InputStream;
import java.util.Calendar;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
final class Hud {
    private static final String GLYPHS = "0123456789ADEFHIMNORSTUW:/";
    private static final int WHITE = -459777;
    private int accent;
    private Notice announcement;
    private final AssetManager assets;
    private Canvas c;
    private UploadConfirmation confirmation;
    private final Desk d;
    private int fg;
    private final GL.Program gl;
    private final Bitmap glyph;
    private Bitmap layer;
    VehicleEntry loading;
    private int muted;
    private int onPrimary;
    private int primary;
    private Notice reported;
    private int selected;
    private final int sliders;
    private int track;
    private int viewH;
    private int viewW;
    private boolean viewer;
    private static final int CLOCK_LEFT = 34;
    private static final int[] WIDTH = {62, 26, 61, 61, 68, 61, 62, 61, 62, 62, 84, 76, 61, 60, 75, 2, 94, 76, 86, 71, 67, 76, 75, 115, 21, CLOCK_LEFT};
    private static final String[] DOW = {"SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"};
    private static final Typeface LIGHT = Typeface.create("sans-serif-light", 0);
    private static final Typeface MEDIUM = Typeface.create("sans-serif-medium", 0);
    private static final int[] HUES = {-65536, -256, -16711936, -16711681, -16776961, -65281, -65536};
    private final Bitmap[] previews = new Bitmap[6];
    private final Paint ink = new Paint(3);
    private int revision = -1;
    private int mode = -1;
    private final int tex = GL.texture(false);

    Hud(AssetManager assetManager, Desk desk) throws IOException {
        this.d = desk;
        this.assets = assetManager;
        this.gl = new GL.Program(assetManager, "hud", "hud");
        Bitmap bitmapImage = Assets.image(assetManager.open("clock.png"));
        this.glyph = bitmapImage.extractAlpha();
        bitmapImage.recycle();
        this.sliders = makeSliders();
    }

    private static int makeSliders() {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(112, 88, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.scale(4.0f, 4.0f);
        Paint paint = new Paint(1);
        paint.setColor(-1);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeWidth(1.8f);
        paint.setShadowLayer(1.2f, 0.0f, 0.55f, -804709068);
        int i = 0;
        while (i < 2) {
            float f = i == 0 ? 8.0f : 20.0f;
            float f2 = i == 0 ? 4.5f : 17.5f;
            canvas.drawLine(1.0f, f2, f - 3.5f, f2, paint);
            canvas.drawCircle(f, f2, 3.5f, paint);
            canvas.drawLine(f + 3.5f, f2, 27.0f, f2, paint);
            i++;
        }
        return GL.bitmap(bitmapCreateBitmap, true, false);
    }

    void close() {
        this.gl.close();
        GLES30.glDeleteTextures(2, new int[]{this.tex, this.sliders}, 0);
        this.glyph.recycle();
        for (Bitmap bitmap : this.previews) {
            if (bitmap != null) {
                bitmap.recycle();
            }
        }
        Bitmap bitmap2 = this.layer;
        if (bitmap2 != null) {
            bitmap2.recycle();
        }
    }

    static Bitmap plate(AssetManager assetManager, String str) throws IOException {
        if (str.isEmpty()) {
            return Assets.image(assetManager.open("plate.png"));
        }
        Bitmap bitmapImage = Assets.image(assetManager.open("green.png"));
        Bitmap bitmapImage2 = Assets.image(assetManager.open("letters.png"));
        Bitmap bitmapCopy = bitmapImage.copy(Bitmap.Config.ARGB_8888, true);
        bitmapImage.recycle();
        Canvas canvas = new Canvas(bitmapCopy);
        int[] iArr = {38, 91, 183, 235, 287, 339, 391, 443};
        for (int i = 0; i < 8; i++) {
            int iIndexOf = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼ABCDEFGHJKLMNPQRSTUVWXYZ0123456789".indexOf(str.charAt(i));
            int i2 = (iIndexOf % 8) * 128;
            int i3 = (iIndexOf / 8) * 200;
            int i4 = iArr[i] * 2;
            canvas.drawBitmap(bitmapImage2, new Rect(i2, i3, i2 + 128, i3 + 200), new Rect(i4 - 64, 40, i4 + 64, 240), (Paint) null);
        }
        bitmapImage2.recycle();
        return bitmapCopy;
    }

    void presented(long j) {
        Notice notice = this.announcement;
        if (notice != null && notice != this.reported) {
            this.reported = notice;
            this.d.reports.notices.presented(this.announcement);
        }
        if (this.confirmation == null || this.d.reveal <= 0.0f) {
            return;
        }
        this.confirmation.presented(j);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0240  */
    /* JADX WARN: Code duplicated, block: B:103:0x0271 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:105:0x02a6  */
    /* JADX WARN: Code duplicated, block: B:106:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:60:0x00de A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:62:0x00e2 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:66:0x00f6 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:67:0x0100 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:71:0x010e A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:74:0x0115 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:76:0x011b A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:77:0x011f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:78:0x0121 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:79:0x012a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:80:0x012c A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:81:0x0135 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:82:0x0137 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:83:0x0140 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:99:0x0225 A[Catch: all -> 0x02b9, TryCatch #0 {, blocks: (B:4:0x000b, B:19:0x003f, B:21:0x004c, B:23:0x0054, B:25:0x0058, B:27:0x005c, B:85:0x014f, B:87:0x0153, B:97:0x0211, B:99:0x0225, B:101:0x0242, B:103:0x0271, B:107:0x02ac, B:108:0x02b2, B:109:0x02b7, B:90:0x0171, B:93:0x0194, B:95:0x01b6, B:96:0x01cf, B:29:0x0060, B:31:0x0079, B:33:0x0088, B:43:0x00a9, B:45:0x00ad, B:46:0x00b1, B:54:0x00cc, B:56:0x00d0, B:58:0x00d6, B:64:0x00ed, B:66:0x00f6, B:68:0x0108, B:72:0x0111, B:74:0x0115, B:76:0x011b, B:84:0x0148, B:78:0x0121, B:80:0x012c, B:82:0x0137, B:83:0x0140, B:71:0x010e, B:67:0x0100, B:60:0x00de, B:62:0x00e2, B:63:0x00e5, B:50:0x00bb, B:52:0x00c4, B:39:0x0096, B:41:0x00a1, B:7:0x0023, B:10:0x0029, B:12:0x0031), top: B:114:0x000b }] */
    void draw(int i, int i2, boolean z, boolean z2) {
        int i3;
        int iRound;
        int iRound2;
        int iPanelHeight;
        Bitmap bitmap;
        Bitmap bitmap2;
        Canvas canvas;
        int i4;
        int i5;
        float fTyreCenter;
        float f;
        float width;
        float fNoticeScale;
        float f2;
        float f3;
        float f4;
        synchronized (this.d) {
            Announcements announcements = this.d.reports.notices;
            this.announcement = announcements.active;
            if (!this.d.agreed) {
                i3 = 3;
            } else if (this.announcement != null) {
                i3 = 4;
            } else if (this.d.reveal > 0.0f || this.d.open) {
                i3 = 1;
            } else {
                i3 = z2 ? 2 : 0;
            }
            GLES30.glBindTexture(3553, this.tex);
            if (this.mode != i3 || this.revision != this.d.revision || this.viewer != z || this.viewW != i || this.viewH != i2) {
                this.viewW = i;
                this.viewH = i2;
                this.mode = i3;
                this.revision = this.d.revision;
                this.viewer = z;
                this.confirmation = null;
                float fMin = this.mode == 2 ? Math.min(1.5f, Math.min(i / 1080.0f, i2 / 720.0f)) : 1.0f;
                int i6 = this.mode;
                if (i6 == 4) {
                    iRound = 792;
                } else if (i6 == 3) {
                    iRound = 888;
                } else if (i6 == 1) {
                    iRound = (this.d.panelWidth() * 3) / 2;
                } else {
                    iRound = i6 == 2 ? Math.round(1080.0f * fMin) : 530;
                }
                int i7 = this.mode;
                if (i7 == 4) {
                    iPanelHeight = announcements.height();
                } else {
                    if (i7 == 3) {
                        iRound2 = 492;
                    } else if (i7 == 1) {
                        iPanelHeight = this.d.panelHeight(z);
                    } else {
                        iRound2 = i7 == 2 ? Math.round(720.0f * fMin) : 395;
                    }
                    bitmap = this.layer;
                    if (bitmap != null || bitmap.getWidth() != iRound || this.layer.getHeight() != iRound2) {
                        bitmap2 = this.layer;
                        if (bitmap2 != null) {
                            bitmap2.recycle();
                        }
                        this.layer = Bitmap.createBitmap(iRound, iRound2, Bitmap.Config.ARGB_8888);
                    }
                    this.layer.eraseColor(0);
                    canvas = this.c;
                    if (canvas == null) {
                        this.c = new Canvas(this.layer);
                    } else {
                        canvas.setBitmap(this.layer);
                        canvas.setMatrix(null);
                    }
                    i4 = this.mode;
                    if (i4 != 1 || i4 >= 3) {
                        palette();
                    }
                    i5 = this.mode;
                    if (i5 == 0) {
                        if (this.d.showClock) {
                            clock();
                        }
                    } else if (i5 == 4) {
                        this.c.scale(1.5f, 1.5f);
                        announcement(announcements);
                    } else if (i5 == 3) {
                        this.c.scale(1.5f, 1.5f);
                        notice();
                    } else if (i5 == 1) {
                        this.c.scale(1.5f, 1.5f);
                        panel();
                    } else {
                        this.c.scale(fMin, fMin);
                        tyres();
                    }
                    GLUtils.texImage2D(3553, 0, this.layer, 0);
                }
                iRound2 = (iPanelHeight * 3) / 2;
                bitmap = this.layer;
                if (bitmap != null) {
                    bitmap2 = this.layer;
                    if (bitmap2 != null) {
                        bitmap2.recycle();
                    }
                    this.layer = Bitmap.createBitmap(iRound, iRound2, Bitmap.Config.ARGB_8888);
                } else {
                    bitmap2 = this.layer;
                    if (bitmap2 != null) {
                        bitmap2.recycle();
                    }
                    this.layer = Bitmap.createBitmap(iRound, iRound2, Bitmap.Config.ARGB_8888);
                }
                this.layer.eraseColor(0);
                canvas = this.c;
                if (canvas == null) {
                    this.c = new Canvas(this.layer);
                } else {
                    canvas.setBitmap(this.layer);
                    canvas.setMatrix(null);
                }
                i4 = this.mode;
                if (i4 != 1) {
                    palette();
                } else {
                    palette();
                }
                i5 = this.mode;
                if (i5 == 0) {
                    if (this.d.showClock) {
                        clock();
                    }
                } else if (i5 == 4) {
                    this.c.scale(1.5f, 1.5f);
                    announcement(announcements);
                } else if (i5 == 3) {
                    this.c.scale(1.5f, 1.5f);
                    notice();
                } else if (i5 == 1) {
                    this.c.scale(1.5f, 1.5f);
                    panel();
                } else {
                    this.c.scale(fMin, fMin);
                    tyres();
                }
                GLUtils.texImage2D(3553, 0, this.layer, 0);
            }
            int i8 = this.mode;
            if (i8 == 0) {
                fNoticeScale = Desk.clockSize(i, i2) / 124.0f;
                width = (i * 0.05f) - (34.0f * fNoticeScale);
                fTyreCenter = Desk.clockTop(i2) - (6.0f * fNoticeScale);
            } else {
                if (i8 == 1) {
                    fNoticeScale = this.d.panelScale(i, i2, this.viewer) / 1.5f;
                    width = this.d.visibleLeft(i, i2, this.viewer);
                    fTyreCenter = this.d.panelTop(i, i2, this.viewer);
                    f = this.d.reveal;
                } else if (i8 == 4) {
                    fNoticeScale = announcements.scale(i, i2, this.viewer) / 1.5f;
                    float width2 = 0.5f * (i - (this.layer.getWidth() * fNoticeScale));
                    f = 1.0f;
                    fTyreCenter = announcements.top(i, i2, this.viewer);
                    width = width2;
                } else if (i8 == 3) {
                    fNoticeScale = Desk.noticeScale(i, i2, this.viewer) / 1.5f;
                    width = (i - (this.layer.getWidth() * fNoticeScale)) * 0.5f;
                    fTyreCenter = Desk.noticeTop(i, i2, this.viewer);
                } else {
                    float f5 = i;
                    float f6 = i2;
                    float fMin2 = Math.min(f5 / this.layer.getWidth(), f6 / this.layer.getHeight()) * Orbit.tyreScale(this.viewer, i, i2);
                    float width3 = (f5 - (this.layer.getWidth() * fMin2)) * 0.5f;
                    fTyreCenter = (f6 * Orbit.tyreCenter(this.viewer, i, i2)) - ((this.layer.getHeight() * fMin2) * 0.5f);
                    f = 1.0f;
                    width = width3;
                    fNoticeScale = fMin2;
                }
                this.gl.use();
                GLES30.glEnable(3042);
                GLES30.glBlendFunc(1, 771);
                if (this.mode >= 3) {
                    GLES30.glUniform4f(this.gl.u("rect"), 0.0f, 0.0f, 1.0f, 1.0f);
                    this.gl.scalar("opacity", -1.0f);
                    GLES30.glDrawArrays(5, 0, 4);
                }
                f2 = i;
                f3 = i2;
                GLES30.glUniform4f(this.gl.u("rect"), width / f2, fTyreCenter / f3, (this.layer.getWidth() * fNoticeScale) / f2, (this.layer.getHeight() * fNoticeScale) / f3);
                this.gl.scalar("opacity", f);
                GLES30.glDrawArrays(5, 0, 4);
                if (this.mode == 0) {
                    float f7 = Desk.settingsScale(i, i2);
                    GLES30.glBindTexture(3553, this.sliders);
                    GLES30.glUniform4f(this.gl.u("rect"), (20.0f * f7) / f2, (Desk.settingsY(i2) - (16.0f * f7)) / f3, (40.0f * f7) / f2, (f7 * 32.0f) / f3);
                    GL.Program program = this.gl;
                    if (this.d.settingsPressed) {
                        f4 = 1.0f;
                    } else {
                        f4 = 0.8f;
                    }
                    program.scalar("opacity", f4);
                    GLES30.glDrawArrays(5, 0, 4);
                }
                GLES30.glDisable(3042);
            }
            f = 1.0f;
            this.gl.use();
            GLES30.glEnable(3042);
            GLES30.glBlendFunc(1, 771);
            if (this.mode >= 3) {
                GLES30.glUniform4f(this.gl.u("rect"), 0.0f, 0.0f, 1.0f, 1.0f);
                this.gl.scalar("opacity", -1.0f);
                GLES30.glDrawArrays(5, 0, 4);
            }
            f2 = i;
            f3 = i2;
            GLES30.glUniform4f(this.gl.u("rect"), width / f2, fTyreCenter / f3, (this.layer.getWidth() * fNoticeScale) / f2, (this.layer.getHeight() * fNoticeScale) / f3);
            this.gl.scalar("opacity", f);
            GLES30.glDrawArrays(5, 0, 4);
            if (this.mode == 0) {
                float f8 = Desk.settingsScale(i, i2);
                GLES30.glBindTexture(3553, this.sliders);
                GLES30.glUniform4f(this.gl.u("rect"), (20.0f * f8) / f2, (Desk.settingsY(i2) - (16.0f * f8)) / f3, (40.0f * f8) / f2, (f8 * 32.0f) / f3);
                GL.Program program2 = this.gl;
                if (this.d.settingsPressed) {
                    f4 = 1.0f;
                } else {
                    f4 = 0.8f;
                }
                program2.scalar("opacity", f4);
                GLES30.glDrawArrays(5, 0, 4);
            }
            GLES30.glDisable(3042);
        }
    }

    private float line(String str, float f, float f2) {
        float f3 = 34.0f - ((str.charAt(0) == '7' ? 2 : 3) * f2);
        for (int i = 0; i < str.length(); i++) {
            int iIndexOf = GLYPHS.indexOf(str.charAt(i));
            int i2 = (iIndexOf % 12) * 128;
            int i3 = (iIndexOf / 12) * 128;
            Canvas canvas = this.c;
            Bitmap bitmap = this.glyph;
            Rect rect = new Rect(i2, i3, i2 + 128, i3 + 128);
            float f4 = 128.0f * f2;
            canvas.drawBitmap(bitmap, rect, new RectF(f3, f, f3 + f4, f4 + f), this.ink);
            f3 += (WIDTH[iIndexOf] + 20) * f2;
        }
        return f3;
    }

    private void clock() {
        Calendar calendar = Calendar.getInstance();
        int i = calendar.get(7) - 1;
        boolean z = (this.d.theme == 0 || this.d.night) ? false : true;
        int i2 = z ? -15323319 : WHITE;
        this.ink.setColor(i2);
        line(String.format(Locale.US, "%02d:%02d", Integer.valueOf(calendar.get(11)), Integer.valueOf(calendar.get(12))), 2.0f, 1.12f);
        float fLine = line(DOW[i], 150.0f, 0.9f);
        line((calendar.get(2) + 1) + "/" + calendar.get(5), 274.0f, 0.88f);
        StringBuilder sb = new StringBuilder("周");
        sb.append("日一二三四五六".charAt(i));
        text(sb.toString(), fLine + 2.0f, 178.0f, 38.0f, i2, Paint.Align.LEFT);
        Paint paint = new Paint();
        paint.setMaskFilter(new BlurMaskFilter(7.0f, BlurMaskFilter.Blur.NORMAL));
        int[] iArr = new int[2];
        Bitmap bitmapExtractAlpha = this.layer.extractAlpha(paint, iArr);
        paint.setMaskFilter(null);
        paint.setColor(z ? 1626733567 : -805039060);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OVER));
        this.c.drawBitmap(bitmapExtractAlpha, iArr[0], iArr[1] + 2, paint);
        bitmapExtractAlpha.recycle();
    }

    private void tyres() {
        char c;
        this.ink.setTypeface(Typeface.DEFAULT);
        char c2 = 0;
        this.ink.setTextSize(20.0f);
        float fMeasureText = this.ink.measureText("bar");
        this.ink.setShadowLayer(4.0f, 0.0f, 1.0f, 1880236856);
        CarState carState = this.d.state;
        int i = 0;
        while (i < 4) {
            boolean zHasPressure = carState.hasPressure(i);
            boolean zHasTemperature = carState.hasTemperature(i);
            if (zHasPressure || zHasTemperature) {
                int i2 = i < 2 ? 206 : 535;
                int i3 = i % 2;
                int i4 = i3 == 0 ? 103 : 674;
                int i5 = (this.d.night || this.d.theme == 0) ? WHITE : -15653823;
                this.ink.setColor(i5);
                this.ink.setAlpha(192);
                this.ink.setStrokeWidth(1.4f);
                float f = i2;
                this.c.drawLine(i4, f, i4 + 303, f, this.ink);
                int i6 = i2 - 21;
                boolean z = i3 == 1;
                this.ink.setColor(i5);
                if (zHasPressure) {
                    this.ink.setTextAlign(Paint.Align.LEFT);
                    this.ink.setTypeface(LIGHT);
                    this.ink.setTextSize(61.0f);
                    String str = String.format(Locale.US, "%.1f", Float.valueOf(carState.pressure[i]));
                    float fMeasureText2 = this.ink.measureText(str);
                    float f2 = z ? (((i4 + 290) - fMeasureText2) - 10.0f) - fMeasureText : i4 + 12;
                    float f3 = i6;
                    this.c.drawText(str, f2, f3, this.ink);
                    this.ink.setTypeface(Typeface.DEFAULT);
                    c = 0;
                    this.ink.setTextSize(20.0f);
                    this.c.drawText("bar", f2 + fMeasureText2 + 10.0f, f3, this.ink);
                } else {
                    c = 0;
                }
                if (zHasTemperature) {
                    this.ink.setTypeface(Typeface.DEFAULT);
                    this.ink.setTextAlign(z ? Paint.Align.LEFT : Paint.Align.RIGHT);
                    this.ink.setTextSize(34.0f);
                    this.c.drawText(Math.round(carState.temperature[i]) + "°C", z ? i4 + 12 : i4 + 290, i6, this.ink);
                }
            } else {
                c = c2;
            }
            i++;
            c2 = c;
        }
        this.ink.setTypeface(Typeface.DEFAULT);
        this.ink.clearShadowLayer();
    }

    private void text(String str, float f, float f2, float f3, int i, Paint.Align align) {
        this.ink.setColor(i);
        this.ink.setTextSize(f3);
        this.ink.setTextAlign(align);
        this.c.drawText(str, f, f2 - ((this.ink.ascent() + this.ink.descent()) * 0.5f), this.ink);
    }

    private void center(String str, float f, float f2, float f3, int i) {
        text(str, f, f2, f3, i, Paint.Align.CENTER);
    }

    private void box(float f, float f2, float f3, float f4, float f5, int i) {
        this.ink.setColor(i);
        this.c.drawRoundRect(f, f2, f + f3, f2 + f4, f5, f5, this.ink);
    }

    private void segments(String str, int i, int i2, String... strArr) {
        float f = i;
        text(str, 28.0f, f, 17.0f, this.fg, Paint.Align.LEFT);
        box(116.0f, i - 21, 300.0f, 42.0f, 14.0f, this.track);
        float length = 300.0f / strArr.length;
        this.ink.setShadowLayer(4.0f, 0.0f, 1.0f, 538192196);
        box(119.0f + (i2 * length), i - 18, length - 6.0f, 36.0f, 11.0f, this.selected);
        this.ink.clearShadowLayer();
        int i3 = 0;
        while (i3 < strArr.length) {
            this.ink.setTypeface(i3 == i2 ? MEDIUM : Typeface.DEFAULT);
            center(strArr[i3], 116.0f + ((i3 + 0.5f) * length), f, 16.0f, i3 == i2 ? this.accent : this.muted);
            i3++;
        }
        this.ink.setTypeface(Typeface.DEFAULT);
    }

    private void scene(int i, int i2, boolean z) {
        int i3 = (this.d.night ? 3 : 0) + i;
        Bitmap bitmapDecodeStream = this.previews[i3];
        if (bitmapDecodeStream == null) {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inSampleSize = 8;
            try {
                InputStream inputStreamOpen = this.assets.open(Desk.image(i, this.d.night));
                try {
                    Bitmap[] bitmapArr = this.previews;
                    bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen, null, options);
                    bitmapArr[i3] = bitmapDecodeStream;
                    if (inputStreamOpen != null) {
                        inputStreamOpen.close();
                    }
                } catch (Throwable th) {
                    if (inputStreamOpen == null) {
                        throw th;
                    }
                    try {
                        inputStreamOpen.close();
                        throw th;
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                }
            } catch (IOException e) {
                throw new IllegalStateException(e);
            }
        }
        float f = (z ? 11 : 0) + 116;
        float f2 = 300 - (z ? 22 : 0);
        Path path = new Path();
        float f3 = i2 - 23;
        float f4 = f + f2;
        float f5 = i2 + 23;
        path.addRoundRect(new RectF(f, f3, f4, f5), 14.0f, 14.0f, Path.Direction.CW);
        this.c.save();
        this.c.clipPath(path);
        int height = bitmapDecodeStream.getHeight() / 2;
        this.c.drawBitmap(bitmapDecodeStream, new Rect(0, height - 34, bitmapDecodeStream.getWidth(), height + CLOCK_LEFT), new RectF(f, f3, f4, f5), this.ink);
        float f6 = i2;
        this.ink.setShader(new LinearGradient(f, f6, f4, f6, new int[]{-1324804308, 369892403, 2013862192}, new float[]{0.0f, 0.59f, 1.0f}, Shader.TileMode.CLAMP));
        box(f, f3, f2, 46.0f, 14.0f, WHITE);
        this.ink.setShader(null);
        text(Desk.SCENES[i], f + 17.0f, f6, 17.0f, WHITE, Paint.Align.LEFT);
        this.ink.setColor(WHITE);
        this.ink.setStrokeWidth(2.0f);
        this.ink.setStrokeCap(Paint.Cap.ROUND);
        if (!z) {
            float f7 = i2 - 3;
            float f8 = i2 + 3;
            this.c.drawLine(362.0f, f7, 368.0f, f8, this.ink);
            this.c.drawLine(368.0f, f8, 374.0f, f7, this.ink);
        } else if (i == this.d.theme) {
            float f9 = i2 + 5;
            this.c.drawLine(353.0f, f6, 358.0f, f9, this.ink);
            this.c.drawLine(358.0f, f9, 367.0f, i2 - 5, this.ink);
        }
        this.ink.setStrokeCap(Paint.Cap.BUTT);
        this.c.restore();
    }

    private void swatch(int i, int i2) {
        float fSwatchX = Desk.swatchX(i);
        boolean z = i == this.d.paints.colors.length;
        Desk desk = this.d;
        int i3 = (z ? desk.custom : desk.paints.colors[i]).rgb | (-16777216);
        if (this.d.finish == i) {
            this.ink.setStyle(Paint.Style.STROKE);
            this.ink.setStrokeWidth(2.0f);
            this.ink.setColor(this.accent);
            this.c.drawCircle(fSwatchX, i2, 23.5f, this.ink);
            this.ink.setStyle(Paint.Style.FILL);
        }
        this.ink.setShadowLayer(3.0f, 0.0f, 1.5f, 958607946);
        this.ink.setColor(i3);
        float f = i2;
        this.c.drawCircle(fSwatchX, f, 18.5f, this.ink);
        this.ink.clearShadowLayer();
        this.ink.setShader(new LinearGradient(fSwatchX - 7.0f, i2 - 19, fSwatchX + 7.0f, i2 + 19, new int[]{1560281087, 520093695, 67108863, 687865856, 268435456}, new float[]{0.0f, 0.37f, 0.46f, 0.63f, 1.0f}, Shader.TileMode.CLAMP));
        this.ink.setColor(-1);
        this.c.drawCircle(fSwatchX, f, 18.5f, this.ink);
        this.ink.setShader(null);
        this.ink.setStyle(Paint.Style.STROKE);
        this.ink.setStrokeWidth(0.8f);
        this.ink.setColor(i == 1 ? 605036592 : 687865855);
        this.c.drawCircle(fSwatchX, f, 18.3f, this.ink);
        this.ink.setStyle(Paint.Style.FILL);
        if (z) {
            this.ink.setColor(Color.luminance(i3) > 0.37f ? -15260875 : WHITE);
            this.ink.setStrokeCap(Paint.Cap.ROUND);
            this.ink.setStrokeWidth(2.4f);
            this.c.drawLine(fSwatchX - 6.0f, f, fSwatchX + 6.0f, f, this.ink);
            this.c.drawLine(fSwatchX, i2 - 6, fSwatchX, i2 + 6, this.ink);
            this.ink.setStrokeCap(Paint.Cap.BUTT);
        }
    }

    private void paintEditor() {
        Paints.Editor editor = this.d.editor;
        box(197.0f, 22.0f, 156.0f, 44.0f, 15.0f, this.track);
        box(this.d.night ? 275.0f : 200.0f, 25.0f, 75.0f, 38.0f, 12.0f, this.selected);
        center("白天", 237.0f, 44.0f, 16.0f, this.d.night ? this.muted : this.accent);
        center("夜间", 313.0f, 44.0f, 16.0f, this.d.night ? this.accent : this.muted);
        box(28.0f, 78.0f, 388.0f, 48.0f, 15.0f, this.track);
        box(editor.material ? 222.0f : 31.0f, 81.0f, 191.0f, 42.0f, 12.0f, this.selected);
        center("颜色", 126.0f, 102.0f, 18.0f, editor.material ? this.muted : this.accent);
        center("材质", 318.0f, 102.0f, 18.0f, editor.material ? this.accent : this.muted);
        if (editor.material) {
            materialEditor(editor);
        } else {
            colorEditor(editor);
        }
        pairedButtons(Desk.PAINT_CANCEL, Desk.PAINT_SAVE, "保存车漆", true);
    }

    private void materialEditor(Paints.Editor editor) {
        String string;
        PaintMaterial paintMaterial = this.d.paint.material;
        for (int i = 0; i < PaintMaterial.PRESETS.length; i++) {
            PaintMaterial.Preset preset = PaintMaterial.PRESETS[i];
            boolean zMatches = paintMaterial.matches(preset);
            float fPresetCenter = Paints.Editor.presetCenter(i);
            float fPresetWidth = Paints.Editor.presetWidth();
            float f = 140;
            float f2 = 46;
            box((fPresetCenter - (fPresetWidth / 2.0f)) + 2.0f, f, fPresetWidth - 4.0f, f2, 13.0f, zMatches ? this.primary : this.selected);
            center(preset.name, fPresetCenter, f + (f2 / 2.0f), 17.0f, zMatches ? this.onPrimary : this.fg);
        }
        for (int i2 = 0; i2 < PaintMaterial.CONTROLS.length; i2++) {
            PaintMaterial.Control control = PaintMaterial.CONTROLS[i2];
            int iSliderY = Paints.Editor.sliderY(i2);
            int iValue = paintMaterial.value(control);
            float f3 = iSliderY - 30;
            text(control.label, 28.0f, f3, 17.0f, this.fg, Paint.Align.LEFT);
            if (iValue == 100) {
                string = "1.00";
            } else {
                StringBuilder sb = iValue < 10 ? new StringBuilder("0.0") : new StringBuilder("0.");
                sb.append(iValue);
                string = sb.toString();
            }
            text(string, 416.0f, f3, 17.0f, this.accent, Paint.Align.RIGHT);
            float f4 = iSliderY;
            text(control.low, 28.0f, f4, 15.0f, this.muted, Paint.Align.LEFT);
            text(control.high, 416.0f, f4, 15.0f, this.muted, Paint.Align.RIGHT);
            float f5 = 84;
            float f6 = 276;
            float fFraction = f5 + (paintMaterial.fraction(control) * f6);
            float f7 = iSliderY - 3;
            box(f5, f7, f6, 6.0f, 3.0f, this.track);
            if (fFraction > f5) {
                box(f5, f7, fFraction - f5, 6.0f, 3.0f, this.accent);
            }
            this.ink.setColor(this.accent);
            this.c.drawCircle(fFraction, f4, 11.0f, this.ink);
            this.ink.setColor(this.selected);
            this.c.drawCircle(fFraction, f4, 6.0f, this.ink);
        }
        box(28.0f, 426.0f, 212.0f, 49.0f, 14.0f, editor.comparing ? this.primary : this.track);
        center(editor.comparing ? "松开恢复草稿" : "按住对比默认材质", 134.0f, 450.0f, 17.0f, editor.comparing ? this.onPrimary : this.accent);
        box(250.0f, 426.0f, 166.0f, 49.0f, 14.0f, this.track);
        center("重置材质", 333.0f, 450.0f, 17.0f, this.fg);
    }

    private void colorEditor(Paints.Editor editor) {
        float[] fArr = editor.hsv;
        int i = 0;
        int iHSVToColor = Color.HSVToColor(new float[]{fArr[0], 1.0f, 1.0f});
        int i2 = editor.preview.rgb | (-16777216);
        this.ink.setShader(new LinearGradient(28.0f, 0.0f, 416.0f, 0.0f, -1, iHSVToColor, Shader.TileMode.CLAMP));
        float f = 140;
        float f2 = 102;
        box(28.0f, f, 388.0f, f2, 13.0f, WHITE);
        float f3 = 242;
        this.ink.setShader(new LinearGradient(0.0f, f, 0.0f, f3, 0, -16777216, Shader.TileMode.CLAMP));
        box(28.0f, f, 388.0f, f2, 13.0f, WHITE);
        this.ink.setShader(new LinearGradient(28.0f, 0.0f, 416.0f, 0.0f, HUES, (float[]) null, Shader.TileMode.CLAMP));
        box(28.0f, 264.0f, 388.0f, 28.0f, 14.0f, WHITE);
        this.ink.setShader(null);
        float f4 = (fArr[1] * 388.0f) + 28.0f;
        float f5 = f3 - (f2 * fArr[2]);
        float f6 = ((fArr[0] * 388.0f) / 360.0f) + 28.0f;
        this.ink.setStyle(Paint.Style.STROKE);
        this.ink.setColor(-1526000862);
        this.ink.setStrokeWidth(5.0f);
        this.c.drawCircle(f4, f5, 8.0f, this.ink);
        this.c.drawCircle(f6, 278.0f, 12.0f, this.ink);
        this.ink.setColor(-1);
        this.ink.setStrokeWidth(2.6f);
        this.c.drawCircle(f4, f5, 8.0f, this.ink);
        this.c.drawCircle(f6, 278.0f, 12.0f, this.ink);
        this.ink.setStyle(Paint.Style.FILL);
        String strHex = editor.hex();
        center("#", 39.0f, 335.0f, 22.0f, this.muted);
        int i3 = 0;
        while (i3 < 6) {
            boolean z = i3 == editor.cursor;
            int i4 = i3 * 44;
            box(i4 + 58, 314.0f, 40.0f, 42.0f, 11.0f, z ? this.primary : this.track);
            int i5 = i3 + 1;
            center(strHex.substring(i3, i5), i4 + 78, 335.0f, 21.0f, z ? this.onPrimary : this.fg);
            i3 = i5;
        }
        box(333.0f, 314.0f, 83.0f, 42.0f, 12.0f, i2);
        this.ink.setStyle(Paint.Style.STROKE);
        this.ink.setStrokeWidth(1.0f);
        box(333.0f, 314.0f, 83.0f, 42.0f, 12.0f, 1431856240);
        this.ink.setStyle(Paint.Style.FILL);
        while (i < 16) {
            int i6 = (i % 8) * 49;
            int i7 = (i / 8) * 53;
            box(i6 + 28, i7 + 370, 42.0f, 46.0f, 12.0f, this.selected);
            int i8 = i + 1;
            center("0123456789ABCDEF".substring(i, i8), i6 + 49, i7 + 393, 19.0f, this.fg);
            i = i8;
        }
    }

    private void primaryButton(RectF rectF, String str) {
        this.ink.setColor(this.primary);
        this.c.drawRoundRect(rectF, 16.0f, 16.0f, this.ink);
        this.ink.setTypeface(MEDIUM);
        center(str, rectF.centerX(), rectF.centerY(), 18.0f, this.onPrimary);
        this.ink.setTypeface(Typeface.DEFAULT);
    }

    private void announcement(Announcements announcements) {
        int i;
        int i2;
        int iHeight = announcements.height();
        box(0.0f, 0.0f, 528.0f, iHeight, 26.0f, this.d.night ? -15392203 : -657156);
        if (this.announcement.level.equals("info")) {
            i = this.accent;
        } else {
            i = this.d.night ? -11366 : -7124480;
        }
        int i3 = i;
        this.ink.setTypeface(MEDIUM);
        this.ink.setTextSize(23.0f);
        text(TextUtils.ellipsize(this.announcement.title, new TextPaint(this.ink), this.announcement.forced ? 470.0f : 425.0f, TextUtils.TruncateAt.END).toString(), 28.0f, 41.0f, 23.0f, i3, Paint.Align.LEFT);
        this.ink.setTypeface(Typeface.DEFAULT);
        if (!this.announcement.forced) {
            box(470.0f, 21.0f, 36.0f, 36.0f, 18.0f, this.track);
            this.ink.setColor(this.muted);
            this.ink.setStrokeWidth(2.0f);
            this.c.drawLine(482.0f, 33.0f, 494.0f, 45.0f, this.ink);
            this.c.drawLine(494.0f, 33.0f, 482.0f, 45.0f, this.ink);
        }
        if (announcements.image != null) {
            Bitmap bitmap = announcements.image;
            RectF rectF = Announcements.IMAGE;
            float fMin = Math.min(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
            float width = (bitmap.getWidth() * fMin) / 2.0f;
            float height = (bitmap.getHeight() * fMin) / 2.0f;
            this.c.drawBitmap(bitmap, (Rect) null, new RectF(264.0f - width, 174.0f - height, width + 264.0f, height + 174.0f), this.ink);
            i2 = 286;
        } else {
            i2 = 76;
        }
        TextPaint textPaint = new TextPaint(1);
        textPaint.setColor(this.fg);
        textPaint.setTextSize(18.0f);
        String str = this.announcement.body;
        StaticLayout staticLayoutBuild = StaticLayout.Builder.obtain(str, 0, str.length(), textPaint, 472).setLineSpacing(5.0f, 1.0f).setIncludePad(false).build();
        int i4 = iHeight - (this.announcement.label == null ? 24 : 90);
        int i5 = i4 - i2;
        announcements.maxScroll = Math.max(0, staticLayoutBuild.getHeight() - i5);
        announcements.scroll = Math.min(announcements.scroll, announcements.maxScroll);
        this.c.save();
        this.c.clipRect(28, i2, 500, i4);
        float f = i2;
        this.c.translate(28.0f, f - announcements.scroll);
        staticLayoutBuild.draw(this.c);
        this.c.restore();
        if (announcements.maxScroll > 0.0f) {
            float f2 = i5;
            float height2 = (f2 * f2) / staticLayoutBuild.getHeight();
            box(509.0f, (((f2 - height2) * announcements.scroll) / announcements.maxScroll) + f, 3.0f, height2, 1.5f, this.muted);
        }
        if (this.announcement.label != null) {
            textPaint.setTextSize(18.0f);
            primaryButton(new RectF(28.0f, iHeight - 74, 500.0f, iHeight - 22), TextUtils.ellipsize(this.announcement.label, textPaint, 430.0f, TextUtils.TruncateAt.END).toString());
        }
    }

    private void notice() {
        float f = 590;
        float f2 = 326;
        box(1.0f, 1.0f, f, f2, 28.0f, this.d.night ? -15392203 : -657156);
        this.ink.setStyle(Paint.Style.STROKE);
        this.ink.setStrokeWidth(1.0f);
        box(1.0f, 1.0f, f, f2, 28.0f, this.d.night ? 1120462591 : -1073741825);
        this.ink.setStyle(Paint.Style.FILL);
        this.ink.setTypeface(MEDIUM);
        text("免责声明", 34.0f, 40.0f, 24.0f, this.fg, Paint.Align.LEFT);
        text("仅限停车时使用，驾驶过程中请勿使用", 34.0f, 81.0f, 21.0f, this.d.night ? -11366 : -7651066, Paint.Align.LEFT);
        this.ink.setTypeface(Typeface.DEFAULT);
        text("仅供个人体验，请勿商用。车况请以仪表为准。", 34.0f, 118.0f, 17.0f, this.fg, Paint.Align.LEFT);
        text("若出现问题，请停用本软件。", 34.0f, 146.0f, 17.0f, this.fg, Paint.Align.LEFT);
        text("车辆模型来源公开网络，如有侵权，请联系删除", 34.0f, 174.0f, 17.0f, this.fg, Paint.Align.LEFT);
        box(34.0f, 192.0f, 524, 1.0f, 0.0f, this.d.night ? 620756991 : 420488250);
        text("仅读取已授权车况，不控制车辆。", 34.0f, 210.0f, 16.0f, this.muted, Paint.Align.LEFT);
        text("同意后将联网获取公告并上报部分使用日志，诊断日志需另行确认。", 34.0f, 234.0f, 15.0f, this.muted, Paint.Align.LEFT);
        primaryButton(Desk.AGREE, "我同意");
    }

    private void palette() {
        boolean z = this.d.night;
        this.primary = z ? -3873537 : -15254688;
        int i = WHITE;
        this.onPrimary = z ? -15717560 : WHITE;
        if (!z) {
            i = -15260875;
        }
        this.fg = i;
        this.muted = z ? -5062447 : -11378058;
        this.accent = z ? -5972737 : -15705709;
        this.track = z ? 1795493144 : 309364387;
        this.selected = z ? -13285282 : -197121;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:104:0x02ec  */
    /* JADX WARN: Code duplicated, block: B:105:0x034d  */
    /* JADX WARN: Code duplicated, block: B:108:0x03c7  */
    /* JADX WARN: Code duplicated, block: B:109:0x03ca  */
    /* JADX WARN: Code duplicated, block: B:113:0x03fb A[LOOP:0: B:111:0x03f2->B:113:0x03fb, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:116:0x0409  */
    /* JADX WARN: Code duplicated, block: B:119:0x044c  */
    /* JADX WARN: Code duplicated, block: B:120:0x0451  */
    /* JADX WARN: Code duplicated, block: B:123:0x0462  */
    /* JADX WARN: Code duplicated, block: B:124:0x0466  */
    /* JADX WARN: Code duplicated, block: B:127:0x04aa  */
    /* JADX WARN: Code duplicated, block: B:128:0x04c0  */
    /* JADX WARN: Code duplicated, block: B:130:0x04c4  */
    /* JADX WARN: Code duplicated, block: B:131:0x04c7  */
    /* JADX WARN: Code duplicated, block: B:134:0x04cf A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:135:0x04d1  */
    /* JADX WARN: Code duplicated, block: B:136:0x04d5  */
    /* JADX WARN: Code duplicated, block: B:137:0x04d9  */
    /* JADX WARN: Code duplicated, block: B:162:0x05ec  */
    /* JADX WARN: Code duplicated, block: B:164:0x05f8  */
    /* JADX WARN: Code duplicated, block: B:165:0x05fc  */
    /* JADX WARN: Code duplicated, block: B:168:0x0615 A[LOOP:2: B:167:0x0613->B:168:0x0615, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:169:0x0623 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:38:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:39:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:44:0x0105  */
    /* JADX WARN: Code duplicated, block: B:51:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:55:0x01d7 A[Catch: all -> 0x01ff, TRY_LEAVE, TryCatch #2 {all -> 0x01ff, blocks: (B:53:0x01d1, B:55:0x01d7, B:59:0x01f9, B:60:0x01fe), top: B:173:0x01d1, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:57:0x01f5 A[Catch: IOException -> 0x020d, TRY_ENTER, TRY_LEAVE, TryCatch #1 {IOException -> 0x020d, blocks: (B:52:0x01cb, B:57:0x01f5, B:69:0x020c, B:68:0x0209, B:64:0x0203, B:53:0x01d1, B:55:0x01d7, B:59:0x01f9, B:60:0x01fe), top: B:172:0x01cb, inners: #0, #2 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x01f9 A[Catch: all -> 0x01ff, TRY_ENTER, TryCatch #2 {all -> 0x01ff, blocks: (B:53:0x01d1, B:55:0x01d7, B:59:0x01f9, B:60:0x01fe), top: B:173:0x01d1, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:73:0x022c  */
    /* JADX WARN: Code duplicated, block: B:75:0x0234  */
    /* JADX WARN: Code duplicated, block: B:77:0x0238 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:78:0x023a  */
    /* JADX WARN: Code duplicated, block: B:80:0x023e  */
    /* JADX WARN: Code duplicated, block: B:82:0x0244  */
    /* JADX WARN: Code duplicated, block: B:84:0x0248  */
    /* JADX WARN: Code duplicated, block: B:86:0x024e  */
    /* JADX WARN: Code duplicated, block: B:88:0x0256  */
    /* JADX WARN: Code duplicated, block: B:90:0x027e  */
    /* JADX WARN: Code duplicated, block: B:91:0x0281  */
    /* JADX WARN: Code duplicated, block: B:94:0x0299  */
    /* JADX WARN: Code duplicated, block: B:95:0x029c  */
    /* JADX WARN: Code duplicated, block: B:98:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:99:0x02ac  */
    /* JADX WARN: Instruction removed from duplicated block: B:104:0x02ec, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:127:0x04aa, please report this as an issue */
    private void panel() {
        String str;
        String str2;
        int i;
        float f;
        Desk.Panel panelPanelFor;
        int i2;
        int i3;
        float f2;
        int i4;
        int i5;
        int i6;
        String str3;
        int i7;
        CarState carState;
        String str4;
        int i8;
        int i9;
        int i10;
        InputStream inputStreamOpen;
        Bitmap bitmapDecodeStream;
        boolean z = this.d.night;
        int iPanelHeight = this.d.panelHeight(this.viewer);
        int iPanelWidth = this.d.panelWidth();
        this.ink.setColor(-1);
        this.ink.setShader(new LinearGradient(30.0f, 0.0f, 389.0f, iPanelHeight, z ? -98159545 : -84411649, z ? -99608023 : -102240522, Shader.TileMode.CLAMP));
        this.c.drawRoundRect(1.0f, 1.0f, iPanelWidth - 1, iPanelHeight - 1, 30.0f, 30.0f, this.ink);
        this.ink.setShader(null);
        this.ink.setStyle(Paint.Style.STROKE);
        this.ink.setStrokeWidth(1.0f);
        box(1.0f, 1.0f, iPanelWidth - 2, iPanelHeight - 2, 30.0f, z ? 1120462591 : -1073741825);
        this.ink.setStyle(Paint.Style.FILL);
        this.ink.setTypeface(MEDIUM);
        boolean z2 = this.d.reports.page != Reports.Page.NONE;
        if (this.d.editingPaint()) {
            str = "自定义车漆";
        } else {
            if (this.d.tipping) {
                str2 = "";
            } else {
                boolean z3 = this.d.diagnostics;
                if (z2) {
                    if (z3) {
                        str = "上传日志";
                    } else {
                        str2 = "检查更新";
                    }
                } else if (z3) {
                    str2 = "车况诊断";
                } else if (this.d.draft != null) {
                    str2 = "车牌号";
                } else {
                    str = "设置";
                }
            }
            if (this.d.mainPanel()) {
                i = 37;
            } else {
                i = 44;
            }
            int i11 = i;
            if (this.d.diagnostics || z2) {
                f = 28.0f;
            } else {
                f = 52.0f;
            }
            text(str2, f, i11, 24.0f, this.fg, Paint.Align.LEFT);
            this.ink.setTypeface(Typeface.DEFAULT);
            box(iPanelWidth - 63, i11 - 18, 36.0f, 36.0f, 18.0f, this.track);
            this.ink.setColor(this.muted);
            this.ink.setStrokeWidth(1.7f);
            this.ink.setStrokeCap(Paint.Cap.ROUND);
            float f3 = iPanelWidth - 51;
            float f4 = i11 - 6;
            float f5 = iPanelWidth - 39;
            float f6 = i11 + 6;
            this.c.drawLine(f3, f4, f5, f6, this.ink);
            this.c.drawLine(f5, f4, f3, f6, this.ink);
            if (this.d.diagnostics && !z2) {
                this.c.drawLine(36.0f, 37.0f, 29.0f, 44.0f, this.ink);
                this.c.drawLine(29.0f, 44.0f, 36.0f, 51.0f, this.ink);
            }
            this.ink.setStrokeCap(Paint.Cap.BUTT);
            if (this.d.tipping) {
                box(56.0f, 76.0f, 332.0f, 332.0f, 18.0f, -1);
                try {
                    inputStreamOpen = this.assets.open("");
                    try {
                        bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen);
                        if (bitmapDecodeStream != null) {
                            throw new IOException("");
                        }
                        this.ink.setColor(-1);
                        this.c.drawBitmap(bitmapDecodeStream, (Rect) null, new Rect(66, 86, 378, 398), this.ink);
                        bitmapDecodeStream.recycle();
                        if (inputStreamOpen != null) {
                            inputStreamOpen.close();
                        }
                        primaryButton(new RectF(28.0f, 416.0f, 416.0f, 468.0f), "返回设置");
                        return;
                    } catch (Throwable th) {
                        if (inputStreamOpen == null) {
                            throw th;
                        }
                        try {
                            inputStreamOpen.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                } catch (IOException unused) {
                    center("赞赏码暂不可用", 222.0f, 242.0f, 18.0f, -12303292);
                }
            } else {
                if (this.d.editingPaint()) {
                    paintEditor();
                    return;
                }
                if (z2) {
                    reportPage();
                    return;
                }
                if (this.d.draft != null) {
                    keyboard();
                    return;
                }
                if (this.d.diagnostics) {
                    diagnostics(this.d.state);
                    return;
                }
                panelPanelFor = this.d.panelFor(this.viewer);
                float fCenterY = Desk.CLOCK_SWITCH.centerY();
                text("时钟", 225.0f, fCenterY, 16.0f, this.fg, Paint.Align.LEFT);
                float f7 = fCenterY - 14.0f;
                if (this.d.showClock) {
                    i2 = this.primary;
                } else {
                    i2 = this.track;
                }
                box(270.0f, f7, 52.0f, 28.0f, 14.0f, i2);
                Paint paint = this.ink;
                if (this.d.showClock) {
                    i3 = this.onPrimary;
                } else {
                    i3 = this.muted;
                }
                paint.setColor(i3);
                Canvas canvas = this.c;
                if (this.d.showClock) {
                    f2 = 308.0f;
                } else {
                    f2 = 284.0f;
                }
                canvas.drawCircle(f2, fCenterY, 11.0f, this.ink);
                if (this.d.catalog.selectable()) {
                    text("车型", 28.0f, panelPanelFor.model, 17.0f, this.fg, Paint.Align.LEFT);
                    box(116.0f, panelPanelFor.model - 21, 300.0f, 42.0f, 14.0f, this.track);
                    if (this.loading != null) {
                        text("正在载入" + this.loading.name + "…", 133.0f, panelPanelFor.model, 16.0f, this.accent, Paint.Align.LEFT);
                        this.ink.setStyle(Paint.Style.STROKE);
                        this.ink.setStrokeWidth(2.5f);
                        this.c.drawArc(358.0f, (float) (panelPanelFor.model + (-9)), 376.0f, (float) (panelPanelFor.model + 9), -65.0f, 265.0f, false, this.ink);
                        this.ink.setStyle(Paint.Style.FILL);
                    } else {
                        text(this.d.model.name, 133.0f, panelPanelFor.model, 17.0f, this.fg, Paint.Align.LEFT);
                        this.ink.setStrokeWidth(2.0f);
                        this.ink.setStrokeCap(Paint.Cap.ROUND);
                        this.c.drawLine(362.0f, panelPanelFor.model - 3, 368.0f, panelPanelFor.model + 3, this.ink);
                        this.c.drawLine(368.0f, panelPanelFor.model + 3, 374.0f, panelPanelFor.model - 3, this.ink);
                        this.ink.setStrokeCap(Paint.Cap.BUTT);
                    }
                }
                segments("画质", panelPanelFor.quality, !this.d.hd ? 1 : 0, "高清", "平衡");
                int i12 = panelPanelFor.colors;
                if (this.viewer) {
                    i4 = 41;
                } else {
                    i4 = 38;
                }
                float f8 = i12 - i4;
                text("车身颜色", 28.0f, f8, 17.0f, this.fg, Paint.Align.LEFT);
                text(this.d.paintName(), 394.0f, f8, 16.0f, this.muted, Paint.Align.RIGHT);
                for (i5 = 0; i5 < this.d.paints.colors.length; i5++) {
                    swatch(i5, panelPanelFor.colors);
                }
                if (this.d.custom != null) {
                    swatch(this.d.paints.colors.length, panelPanelFor.colors);
                }
                text("场景", 28.0f, panelPanelFor.scene, 17.0f, this.fg, Paint.Align.LEFT);
                scene(this.d.theme, panelPanelFor.scene, false);
                segments("昼夜", panelPanelFor.day, this.d.mode, Desk.MODES);
                i6 = !this.d.plate.isEmpty() ? 1 : 0;
                int i13 = panelPanelFor.plate;
                if (i6 != 0) {
                    str3 = this.d.plate;
                } else {
                    str3 = "车牌号";
                }
                segments("车牌", i13, i6, "DiLink", str3);
                int i14 = panelPanelFor.diagnosticY;
                if (z) {
                    i7 = 620756991;
                } else {
                    i7 = 420488250;
                }
                box(24.0f, panelPanelFor.footer, 392.0f, 1.0f, 0.0f, i7);
                text("版本号：v0.1.6", 28.0f, panelPanelFor.authorY, 16.0f, this.fg, Paint.Align.LEFT);
                versionText(" ", 28, panelPanelFor.updateY, 230);
                footerAction("", panelPanelFor.authorY);
                footerAction("检查更新", panelPanelFor.updateY);
                carState = this.d.state;
                if (carState.online) {
                    str4 = "已读取 " + carState.count + " 项";
                } else if (carState.canRequest) {
                    str4 = "等待只读授权";
                } else {
                    str4 = "暂无法获取车况数据";
                }
                Paint paint2 = this.ink;
                if (carState.online) {
                    i8 = this.muted;
                } else if (z) {
                    i8 = -11282770;
                } else {
                    i8 = -15433378;
                }
                paint2.setColor(i8);
                float f9 = i14;
                this.c.drawCircle(32.0f, f9, 3.5f, this.ink);
                text(str4, 46.0f, f9, 15.0f, this.muted, Paint.Align.LEFT);
                footerAction("车况诊断", i14);
                primaryButton(panelPanelFor.confirm, "确认设置");
                if (!this.d.models && this.loading == null) {
                    int i15 = panelPanelFor.model;
                    int size = this.d.catalog.models.size();
                    this.ink.setShadowLayer(10.0f, 0.0f, 5.0f, 1225925430);
                    box(116.0f, i15 + 28, 300.0f, (size * 46) + 8, 16.0f, z ? -14931392 : -525313);
                    this.ink.clearShadowLayer();
                    box(122.0f, i15 + 33 + (Math.max(0, this.d.catalog.models.indexOf(this.d.model)) * 46), 268.0f, 44.0f, 12.0f, this.selected);
                    for (int i16 = 0; i16 < size; i16++) {
                        VehicleEntry vehicleEntry = this.d.catalog.models.get(i16);
                        boolean z4 = vehicleEntry == this.d.model;
                        int i17 = i15 + 55 + (i16 * 46);
                        float f10 = i17;
                        text(vehicleEntry.name, 144.0f, f10, 16.0f, z4 ? this.accent : this.fg, Paint.Align.LEFT);
                        if (z4) {
                            this.ink.setColor(this.accent);
                            this.ink.setStrokeWidth(2.0f);
                            float f11 = i17 + 5;
                            this.c.drawLine(360.0f, f10, 365.0f, f11, this.ink);
                            this.c.drawLine(365.0f, f11, 375.0f, i17 - 5, this.ink);
                        }
                    }
                    return;
                }
                if (this.d.dropdown) {
                    this.ink.setShadowLayer(10.0f, 0.0f, 5.0f, 1225925430);
                    float f12 = panelPanelFor.scene + 23;
                    if (z) {
                        i9 = -14931392;
                    } else {
                        i9 = -525313;
                    }
                    box(116.0f, f12, 300.0f, 166.0f, 19.0f, i9);
                    this.ink.clearShadowLayer();
                    for (i10 = 0; i10 < 3; i10++) {
                        scene(i10, panelPanelFor.scene + 53 + (i10 * 53), true);
                    }
                }
            }
        }
        str2 = str;
        if (this.d.mainPanel()) {
            i = 37;
        } else {
            i = 44;
        }
        int i18 = i;
        if (this.d.diagnostics) {
            f = 28.0f;
        } else {
            f = 28.0f;
        }
        text(str2, f, i18, 24.0f, this.fg, Paint.Align.LEFT);
        this.ink.setTypeface(Typeface.DEFAULT);
        box(iPanelWidth - 63, i18 - 18, 36.0f, 36.0f, 18.0f, this.track);
        this.ink.setColor(this.muted);
        this.ink.setStrokeWidth(1.7f);
        this.ink.setStrokeCap(Paint.Cap.ROUND);
        float f13 = iPanelWidth - 51;
        float f14 = i18 - 6;
        float f15 = iPanelWidth - 39;
        float f16 = i18 + 6;
        this.c.drawLine(f13, f14, f15, f16, this.ink);
        this.c.drawLine(f15, f14, f13, f16, this.ink);
        if (this.d.diagnostics) {
            this.c.drawLine(36.0f, 37.0f, 29.0f, 44.0f, this.ink);
            this.c.drawLine(29.0f, 44.0f, 36.0f, 51.0f, this.ink);
        }
        this.ink.setStrokeCap(Paint.Cap.BUTT);
        if (this.d.tipping) {
            box(56.0f, 76.0f, 332.0f, 332.0f, 18.0f, -1);
            inputStreamOpen = this.assets.open("");
            bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen);
            if (bitmapDecodeStream != null) {
                throw new IOException("");
            }
            this.ink.setColor(-1);
            this.c.drawBitmap(bitmapDecodeStream, (Rect) null, new Rect(66, 86, 378, 398), this.ink);
            bitmapDecodeStream.recycle();
            if (inputStreamOpen != null) {
                inputStreamOpen.close();
            }
            primaryButton(new RectF(28.0f, 416.0f, 416.0f, 468.0f), "返回设置");
            return;
        }
        if (this.d.editingPaint()) {
            paintEditor();
            return;
        }
        if (z2) {
            reportPage();
            return;
        }
        if (this.d.draft != null) {
            keyboard();
            return;
        }
        if (this.d.diagnostics) {
            diagnostics(this.d.state);
            return;
        }
        panelPanelFor = this.d.panelFor(this.viewer);
        float fCenterY2 = Desk.CLOCK_SWITCH.centerY();
        text("时钟", 225.0f, fCenterY2, 16.0f, this.fg, Paint.Align.LEFT);
        float f17 = fCenterY2 - 14.0f;
        if (this.d.showClock) {
            i2 = this.primary;
        } else {
            i2 = this.track;
        }
        box(270.0f, f17, 52.0f, 28.0f, 14.0f, i2);
        Paint paint3 = this.ink;
        if (this.d.showClock) {
            i3 = this.onPrimary;
        } else {
            i3 = this.muted;
        }
        paint3.setColor(i3);
        Canvas canvas2 = this.c;
        if (this.d.showClock) {
            f2 = 308.0f;
        } else {
            f2 = 284.0f;
        }
        canvas2.drawCircle(f2, fCenterY2, 11.0f, this.ink);
        if (this.d.catalog.selectable()) {
            text("车型", 28.0f, panelPanelFor.model, 17.0f, this.fg, Paint.Align.LEFT);
            box(116.0f, panelPanelFor.model - 21, 300.0f, 42.0f, 14.0f, this.track);
            if (this.loading != null) {
                text("正在载入" + this.loading.name + "…", 133.0f, panelPanelFor.model, 16.0f, this.accent, Paint.Align.LEFT);
                this.ink.setStyle(Paint.Style.STROKE);
                this.ink.setStrokeWidth(2.5f);
                this.c.drawArc(358.0f, (float) (panelPanelFor.model + (-9)), 376.0f, (float) (panelPanelFor.model + 9), -65.0f, 265.0f, false, this.ink);
                this.ink.setStyle(Paint.Style.FILL);
            } else {
                text(this.d.model.name, 133.0f, panelPanelFor.model, 17.0f, this.fg, Paint.Align.LEFT);
                this.ink.setStrokeWidth(2.0f);
                this.ink.setStrokeCap(Paint.Cap.ROUND);
                this.c.drawLine(362.0f, panelPanelFor.model - 3, 368.0f, panelPanelFor.model + 3, this.ink);
                this.c.drawLine(368.0f, panelPanelFor.model + 3, 374.0f, panelPanelFor.model - 3, this.ink);
                this.ink.setStrokeCap(Paint.Cap.BUTT);
            }
        }
        segments("画质", panelPanelFor.quality, !this.d.hd ? 1 : 0, "高清", "平衡");
        int i19 = panelPanelFor.colors;
        if (this.viewer) {
            i4 = 41;
        } else {
            i4 = 38;
        }
        float f18 = i19 - i4;
        text("车身颜色", 28.0f, f18, 17.0f, this.fg, Paint.Align.LEFT);
        text(this.d.paintName(), 394.0f, f18, 16.0f, this.muted, Paint.Align.RIGHT);
        while (i5 < this.d.paints.colors.length) {
            swatch(i5, panelPanelFor.colors);
        }
        if (this.d.custom != null) {
            swatch(this.d.paints.colors.length, panelPanelFor.colors);
        }
        text("场景", 28.0f, panelPanelFor.scene, 17.0f, this.fg, Paint.Align.LEFT);
        scene(this.d.theme, panelPanelFor.scene, false);
        segments("昼夜", panelPanelFor.day, this.d.mode, Desk.MODES);
        i6 = !this.d.plate.isEmpty() ? 1 : 0;
        int i110 = panelPanelFor.plate;
        if (i6 != 0) {
            str3 = this.d.plate;
        } else {
            str3 = "车牌号";
        }
        segments("车牌", i110, i6, "DiLink", str3);
        int i111 = panelPanelFor.diagnosticY;
        if (z) {
            i7 = 620756991;
        } else {
            i7 = 420488250;
        }
        box(24.0f, panelPanelFor.footer, 392.0f, 1.0f, 0.0f, i7);
        text("版本号：v0.1.6", 28.0f, panelPanelFor.authorY, 16.0f, this.fg, Paint.Align.LEFT);
        versionText(" ", 28, panelPanelFor.updateY, 230);
        footerAction("", panelPanelFor.authorY);
        footerAction("检查更新", panelPanelFor.updateY);
        carState = this.d.state;
        if (carState.online) {
            str4 = "已读取 " + carState.count + " 项";
        } else if (carState.canRequest) {
            str4 = "等待只读授权";
        } else {
            str4 = "暂无法获取车况数据";
        }
        Paint paint4 = this.ink;
        if (carState.online) {
            i8 = this.muted;
        } else if (z) {
            i8 = -11282770;
        } else {
            i8 = -15433378;
        }
        paint4.setColor(i8);
        float f19 = i111;
        this.c.drawCircle(32.0f, f19, 3.5f, this.ink);
        text(str4, 46.0f, f19, 15.0f, this.muted, Paint.Align.LEFT);
        footerAction("车况诊断", i111);
        primaryButton(panelPanelFor.confirm, "确认设置");
        if (!this.d.models) {
        }
        if (this.d.dropdown) {
            this.ink.setShadowLayer(10.0f, 0.0f, 5.0f, 1225925430);
            float f110 = panelPanelFor.scene + 23;
            if (z) {
                i9 = -14931392;
            } else {
                i9 = -525313;
            }
            box(116.0f, f110, 300.0f, 166.0f, 19.0f, i9);
            this.ink.clearShadowLayer();
            while (i10 < 3) {
                scene(i10, panelPanelFor.scene + 53 + (i10 * 53), true);
            }
        }
    }

    private void versionText(String str, int i, int i2, int i3) {
        this.ink.setTextSize(16.0f);
        Paint paint = this.ink;
        paint.setTextScaleX(Math.min(1.0f, i3 / paint.measureText(str)));
        text(str, i, i2, 16.0f, this.fg, Paint.Align.LEFT);
        this.ink.setTextScaleX(1.0f);
    }

    private void footerAction(String str, int i) {
        float f = i;
        text(str, 396, f, 16.0f, this.accent, Paint.Align.RIGHT);
        this.ink.setStrokeWidth(1.7f);
        this.ink.setStrokeCap(Paint.Cap.ROUND);
        float f2 = 409;
        float f3 = 414;
        this.c.drawLine(f2, i - 5, f3, f, this.ink);
        this.c.drawLine(f3, f, f2, i + 5, this.ink);
        this.ink.setStrokeCap(Paint.Cap.BUTT);
    }

    private void diagnostics(CarState carState) {
        String[] strArr = {"UiPlus 宿主", "只读授权", "车况订阅", "有效字段"};
        String[] strArr2 = {carState.host, carState.access, carState.stream, carState.count + " / " + Readings.count()};
        box(22.0f, 83.0f, 400.0f, 254.0f, 18.0f, this.track);
        int i = 0;
        while (i < 4) {
            int i2 = i * 62;
            float f = i2 + 111;
            text(strArr[i], 40.0f, f, 17.0f, this.muted, Paint.Align.LEFT);
            text(strArr2[i], 402.0f, f, 17.0f, this.fg, Paint.Align.RIGHT);
            i++;
            if (i < 4) {
                box(40.0f, i2 + 142, 362.0f, 1.0f, 0.0f, this.d.night ? 620756991 : 420488250);
            }
        }
        boolean z = carState.canRequest;
        float f2 = z ? 118 : 186;
        box(24.0f, 394.0f, f2, 55.0f, 15.0f, this.track);
        center("重新检测", (f2 * 0.5f) + 24.0f, 421.0f, 16.0f, this.fg);
        box(z ? 152.0f : 222.0f, 394.0f, z ? 118.0f : 198.0f, 55.0f, 15.0f, z ? this.track : this.primary);
        center("上传日志", z ? 211.0f : 321.0f, 421.0f, 16.0f, z ? this.fg : this.onPrimary);
        if (z) {
            box(280.0f, 394.0f, 140.0f, 55.0f, 15.0f, this.primary);
            center("授权读取车况", 350.0f, 421.0f, 16.0f, this.onPrimary);
        }
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0079  */
    /* JADX WARN: Code duplicated, block: B:25:0x0095  */
    /* JADX WARN: Code duplicated, block: B:27:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:29:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:30:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:32:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:33:0x0110  */
    /* JADX WARN: Code duplicated, block: B:36:0x0115  */
    /* JADX WARN: Code duplicated, block: B:37:0x0118  */
    /* JADX WARN: Code duplicated, block: B:41:0x012d  */
    /* JADX WARN: Code duplicated, block: B:42:0x0135  */
    private void reportPage() {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        boolean z;
        float fMin;
        int i;
        Reports reports = this.d.reports;
        if (this.d.diagnostics && Reports.awaitingUpload(reports.page)) {
            uploadPage(reports);
        }
        String str7 = "返回";
        String str8 = "知道了";
        switch (AnonymousClass1.$SwitchMap$com$vino$car3dwall$Reports$Page[reports.page.ordinal()]) {
            case 1:
                str = "正在上传…";
                str5 = str7;
                str4 = "";
                str3 = str4;
                str2 = str;
                if (!this.d.diagnostics) {
                    center(str2, 222.0f, 108.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 150.0f, 18.0f, this.accent);
                    if (reports.page != Reports.Page.LATEST) {
                        center("当前版本  v0.1.6", 222.0f, 185.0f, 16.0f, this.muted);
                    }
                    box(65.0f, 213.0f, 314.0f, 46.0f, 14.0f, this.track);
                    center("项目主页：byd-mycar", 222.0f, 236.0f, 16.0f, this.accent);
                    box(28.0f, 276.0f, 388.0f, 1.0f, 0.0f, this.track);
                    center("车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 16.0f, this.muted);
                } else {
                    center(str2, 222.0f, 171.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 226.0f, 16.0f, this.muted);
                    if (reports.page == Reports.Page.SENT) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (z) {
                        fMin = Math.min(32.0f, 520.0f / Math.max(1, str3.length()));
                    } else {
                        fMin = 16.0f;
                    }
                    float f = fMin;
                    if (z) {
                        i = this.accent;
                    } else {
                        i = this.muted;
                    }
                    center(str3, 222.0f, 273.0f, f, i);
                }
                if (!Desk.splitReport(reports.page)) {
                    primaryButton(Desk.REPORT_DONE, str5);
                } else {
                    pairedButtons(Desk.UPLOAD_CANCEL, Desk.UPLOAD_SEND, str5, true);
                }
                break;
            case 2:
                str2 = "上传成功";
                str3 = reports.detail;
                str4 = "诊断编号";
                str5 = str8;
                if (!this.d.diagnostics) {
                    center(str2, 222.0f, 108.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 150.0f, 18.0f, this.accent);
                    if (reports.page != Reports.Page.LATEST) {
                        center("当前版本  v0.1.6", 222.0f, 185.0f, 16.0f, this.muted);
                    }
                    box(65.0f, 213.0f, 314.0f, 46.0f, 14.0f, this.track);
                    center("项目主页：byd-mycar", 222.0f, 236.0f, 16.0f, this.accent);
                    box(28.0f, 276.0f, 388.0f, 1.0f, 0.0f, this.track);
                    center("车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 16.0f, this.muted);
                } else {
                    center(str2, 222.0f, 171.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 226.0f, 16.0f, this.muted);
                    if (reports.page == Reports.Page.SENT) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (z) {
                        fMin = Math.min(32.0f, 520.0f / Math.max(1, str3.length()));
                    } else {
                        fMin = 16.0f;
                    }
                    float f2 = fMin;
                    if (z) {
                        i = this.accent;
                    } else {
                        i = this.muted;
                    }
                    center(str3, 222.0f, 273.0f, f2, i);
                }
                if (!Desk.splitReport(reports.page)) {
                    primaryButton(Desk.REPORT_DONE, str5);
                } else {
                    pairedButtons(Desk.UPLOAD_CANCEL, Desk.UPLOAD_SEND, str5, true);
                }
                break;
            case 3:
            case 4:
                str = reports.detail;
                str7 = "重试";
                str5 = str7;
                str4 = "";
                str3 = str4;
                str2 = str;
                if (!this.d.diagnostics) {
                    center(str2, 222.0f, 108.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 150.0f, 18.0f, this.accent);
                    if (reports.page != Reports.Page.LATEST) {
                        center("当前版本  v0.1.6", 222.0f, 185.0f, 16.0f, this.muted);
                    }
                    box(65.0f, 213.0f, 314.0f, 46.0f, 14.0f, this.track);
                    center("项目主页：byd-mycar", 222.0f, 236.0f, 16.0f, this.accent);
                    box(28.0f, 276.0f, 388.0f, 1.0f, 0.0f, this.track);
                    center("车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 16.0f, this.muted);
                } else {
                    center(str2, 222.0f, 171.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 226.0f, 16.0f, this.muted);
                    if (reports.page == Reports.Page.SENT) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (z) {
                        fMin = Math.min(32.0f, 520.0f / Math.max(1, str3.length()));
                    } else {
                        fMin = 16.0f;
                    }
                    float f3 = fMin;
                    if (z) {
                        i = this.accent;
                    } else {
                        i = this.muted;
                    }
                    center(str3, 222.0f, 273.0f, f3, i);
                }
                if (!Desk.splitReport(reports.page)) {
                    primaryButton(Desk.REPORT_DONE, str5);
                } else {
                    pairedButtons(Desk.UPLOAD_CANCEL, Desk.UPLOAD_SEND, str5, true);
                }
                break;
            case 5:
                str2 = reports.detail;
                str4 = "";
                str3 = str4;
                str5 = str8;
                if (!this.d.diagnostics) {
                    center(str2, 222.0f, 108.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 150.0f, 18.0f, this.accent);
                    if (reports.page != Reports.Page.LATEST) {
                        center("当前版本  v0.1.6", 222.0f, 185.0f, 16.0f, this.muted);
                    }
                    box(65.0f, 213.0f, 314.0f, 46.0f, 14.0f, this.track);
                    center("项目主页：byd-mycar", 222.0f, 236.0f, 16.0f, this.accent);
                    box(28.0f, 276.0f, 388.0f, 1.0f, 0.0f, this.track);
                    center("车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 16.0f, this.muted);
                } else {
                    center(str2, 222.0f, 171.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 226.0f, 16.0f, this.muted);
                    if (reports.page == Reports.Page.SENT) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (z) {
                        fMin = Math.min(32.0f, 520.0f / Math.max(1, str3.length()));
                    } else {
                        fMin = 16.0f;
                    }
                    float f4 = fMin;
                    if (z) {
                        i = this.accent;
                    } else {
                        i = this.muted;
                    }
                    center(str3, 222.0f, 273.0f, f4, i);
                }
                if (!Desk.splitReport(reports.page)) {
                    primaryButton(Desk.REPORT_DONE, str5);
                } else {
                    pairedButtons(Desk.UPLOAD_CANCEL, Desk.UPLOAD_SEND, str5, true);
                }
                break;
            case 6:
                str = "正在检查更新…";
                str5 = str7;
                str4 = "";
                str3 = str4;
                str2 = str;
                if (!this.d.diagnostics) {
                    center(str2, 222.0f, 108.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 150.0f, 18.0f, this.accent);
                    if (reports.page != Reports.Page.LATEST) {
                        center("当前版本  v0.1.6", 222.0f, 185.0f, 16.0f, this.muted);
                    }
                    box(65.0f, 213.0f, 314.0f, 46.0f, 14.0f, this.track);
                    center("项目主页：byd-mycar", 222.0f, 236.0f, 16.0f, this.accent);
                    box(28.0f, 276.0f, 388.0f, 1.0f, 0.0f, this.track);
                    center("车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 16.0f, this.muted);
                } else {
                    center(str2, 222.0f, 171.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 226.0f, 16.0f, this.muted);
                    if (reports.page == Reports.Page.SENT) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (z) {
                        fMin = Math.min(32.0f, 520.0f / Math.max(1, str3.length()));
                    } else {
                        fMin = 16.0f;
                    }
                    float f5 = fMin;
                    if (z) {
                        i = this.accent;
                    } else {
                        i = this.muted;
                    }
                    center(str3, 222.0f, 273.0f, f5, i);
                }
                if (!Desk.splitReport(reports.page)) {
                    primaryButton(Desk.REPORT_DONE, str5);
                } else {
                    pairedButtons(Desk.UPLOAD_CANCEL, Desk.UPLOAD_SEND, str5, true);
                }
                break;
            case 7:
                str6 = "小迪桌面  " + reports.detail;
                str2 = "已是最新版本";
                str4 = str6;
                str3 = "";
                str5 = str8;
                if (!this.d.diagnostics) {
                    center(str2, 222.0f, 108.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 150.0f, 18.0f, this.accent);
                    if (reports.page != Reports.Page.LATEST) {
                        center("当前版本  v0.1.6", 222.0f, 185.0f, 16.0f, this.muted);
                    }
                    box(65.0f, 213.0f, 314.0f, 46.0f, 14.0f, this.track);
                    center("项目主页：byd-mycar", 222.0f, 236.0f, 16.0f, this.accent);
                    box(28.0f, 276.0f, 388.0f, 1.0f, 0.0f, this.track);
                    center("车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 16.0f, this.muted);
                } else {
                    center(str2, 222.0f, 171.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 226.0f, 16.0f, this.muted);
                    if (reports.page == Reports.Page.SENT) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (z) {
                        fMin = Math.min(32.0f, 520.0f / Math.max(1, str3.length()));
                    } else {
                        fMin = 16.0f;
                    }
                    float f6 = fMin;
                    if (z) {
                        i = this.accent;
                    } else {
                        i = this.muted;
                    }
                    center(str3, 222.0f, 273.0f, f6, i);
                }
                if (!Desk.splitReport(reports.page)) {
                    primaryButton(Desk.REPORT_DONE, str5);
                } else {
                    pairedButtons(Desk.UPLOAD_CANCEL, Desk.UPLOAD_SEND, str5, true);
                }
                break;
            case 8:
                str6 = "可用版本  v" + reports.detail;
                str2 = "发现新版本";
                str8 = "前往下载";
                str4 = str6;
                str3 = "";
                str5 = str8;
                if (!this.d.diagnostics) {
                    center(str2, 222.0f, 108.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 150.0f, 18.0f, this.accent);
                    if (reports.page != Reports.Page.LATEST) {
                        center("当前版本  v0.1.6", 222.0f, 185.0f, 16.0f, this.muted);
                    }
                    box(65.0f, 213.0f, 314.0f, 46.0f, 14.0f, this.track);
                    center("项目主页：byd-mycar", 222.0f, 236.0f, 16.0f, this.accent);
                    box(28.0f, 276.0f, 388.0f, 1.0f, 0.0f, this.track);
                    center("车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 16.0f, this.muted);
                } else {
                    center(str2, 222.0f, 171.0f, 23.0f, this.fg);
                    center(str4, 222.0f, 226.0f, 16.0f, this.muted);
                    if (reports.page == Reports.Page.SENT) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (z) {
                        fMin = Math.min(32.0f, 520.0f / Math.max(1, str3.length()));
                    } else {
                        fMin = 16.0f;
                    }
                    float f7 = fMin;
                    if (z) {
                        i = this.accent;
                    } else {
                        i = this.muted;
                    }
                    center(str3, 222.0f, 273.0f, f7, i);
                }
                if (!Desk.splitReport(reports.page)) {
                    primaryButton(Desk.REPORT_DONE, str5);
                } else {
                    pairedButtons(Desk.UPLOAD_CANCEL, Desk.UPLOAD_SEND, str5, true);
                }
                break;
        }
    }

    /* JADX INFO: renamed from: com.vino.car3dwall.Hud$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$vino$car3dwall$Reports$Page;

        static {
            int[] iArr = new int[Reports.Page.values().length];
            $SwitchMap$com$vino$car3dwall$Reports$Page = iArr;
            try {
                iArr[Reports.Page.UPLOADING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.SENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.FAILED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.CHECK_FAILED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.OPEN_FAILED.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.CHECKING.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.LATEST.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.UPDATE.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
        }
    }

    private void uploadPage(Reports reports) {
        Journal.Archive archivePreparedArchive = reports.preparedArchive();
        this.confirmation = reports.prompt();
        if (archivePreparedArchive == null) {
            center("正在整理日志…", 222.0f, 171.0f, 23.0f, this.fg);
        } else {
            center("上传本机诊断日志？", 222.0f, 171.0f, 23.0f, this.fg);
            center("包含设备、性能、授权状态及错误记录", 222.0f, 226.0f, 16.0f, this.muted);
            center("最近两小时使用记录  ·  " + ("压缩后约 " + ((archivePreparedArchive.gzip.length + 1023) / 1024) + " KB"), 222.0f, 273.0f, 16.0f, this.muted);
        }
        RectF rectF = Desk.UPLOAD_CANCEL;
        RectF rectF2 = Desk.UPLOAD_SEND;
        box(rectF.left, rectF.top, rectF.width(), rectF.height(), 16.0f, this.track);
        center("取消", rectF.centerX(), rectF.centerY(), 17.0f, this.fg);
        if (this.confirmation != null) {
            primaryButton(rectF2, "确认上传");
        } else {
            box(rectF2.left, rectF2.top, rectF2.width(), rectF2.height(), 16.0f, this.track);
            center("准备中", rectF2.centerX(), rectF2.centerY(), 17.0f, this.muted);
        }
    }

    private void pairedButtons(RectF rectF, RectF rectF2, String str, boolean z) {
        box(rectF.left, rectF.top, rectF.width(), rectF.height(), 16.0f, this.track);
        center("取消", rectF.centerX(), rectF.centerY(), 17.0f, this.fg);
        if (z) {
            primaryButton(rectF2, str);
        } else {
            box(rectF2.left, rectF2.top, rectF2.width(), rectF2.height(), 16.0f, this.track);
            center(str, rectF2.centerX(), rectF2.centerY(), 17.0f, this.muted);
        }
    }

    private void keyboard() {
        int i = 0;
        while (i < 8) {
            int i2 = i * 49;
            box(i2 + 27, 99.0f, 45.0f, 52.0f, 10.0f, i == this.d.cursor ? this.primary : this.track);
            int i3 = i + 1;
            center(this.d.draft.substring(i, i3), i2 + 49.5f, 125.0f, 22.0f, i == this.d.cursor ? this.onPrimary : this.fg);
            i = i3;
        }
        String strKeys = this.d.keys();
        int i4 = 0;
        while (i4 < strKeys.length()) {
            int i5 = (i4 / 7) * 54;
            float f = ((i4 % 7) * 57) + 24;
            box(f, i5 + 185, 51.0f, 47.0f, 10.0f, this.selected);
            int i6 = i4 + 1;
            center(strKeys.substring(i4, i6), f + 25.5f, i5 + 208, 20.0f, this.fg);
            i4 = i6;
        }
        pairedButtons(Desk.PLATE_CANCEL, Desk.PLATE_SAVE, "完成", this.d.draft.indexOf(32) == -1);
    }
}
