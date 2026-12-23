package com.vino.car3dwall;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.opengl.GLES30;
import android.opengl.GLUtils;
import android.os.SystemClock;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import java.io.IOException;
import java.io.InputStream;
import java.util.Calendar;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
final class Hud {
    private static final String HEX = "0123456789ABCDEF";
    private static final int[] HUES = {-65536, -256, -16711936, -16711681, -16776961, -65281, -65536};
    private static final int MODE_ANNOUNCEMENT = 4;
    private static final int MODE_DIAGNOSTICS = 6;
    private static final int MODE_HIDDEN = 9;
    private static final int MODE_HOME = 0;
    private static final int MODE_NOTICE = 3;
    private static final int MODE_PAINT = 7;
    private static final int MODE_PLATE = 8;
    private static final int MODE_REPORT = 5;
    private static final int MODE_SETTINGS = 1;
    private static final int MODE_TYRES = 2;
    private final AssetManager assets;
    private Canvas c;
    private UploadConfirmation confirmation;
    private final Desk d;
    private final GL.Program gl;
    private long lastFpsUpdateMs;
    private long lastFrameMs;
    private Bitmap layer;
    VehicleEntry loading;
    private Notice reported;
    private int viewH;
    private int viewW;
    private boolean viewer;
    private final Paint p = new Paint(MODE_SETTINGS);
    private final Paint tp = new Paint(MODE_SETTINGS);
    private final Bitmap[] thumbs = new Bitmap[MODE_DIAGNOSTICS];
    private final Bitmap[] platePreviews = new Bitmap[MODE_DIAGNOSTICS];
    private final int[] tyreTex = new int[MODE_ANNOUNCEMENT];
    private final int[] tyreW = new int[MODE_ANNOUNCEMENT];
    private final int[] tyreH = new int[MODE_ANNOUNCEMENT];
    private final String[] tyreCache = new String[MODE_ANNOUNCEMENT];
    private int mode = -1;
    private int revision = -1;
    private float measuredFps = 60.0f;
    private int displayFps = 60;
    private int lastRenderedFps = -1;
    private final int tex = GL.texture(false);

    private int blendAlpha(int i, int i2) {
        return (i & 16777215) | (i2 << 24);
    }

    Hud(AssetManager assetManager, Desk desk) throws IOException {
        this.assets = assetManager;
        this.d = desk;
        this.gl = new GL.Program(assetManager, "hud", "hud");
    }

    void close() {
        this.gl.close();
        GLES30.glDeleteTextures(MODE_SETTINGS, new int[]{this.tex}, MODE_HOME);
        Bitmap bitmap = this.layer;
        if (bitmap != null) {
            bitmap.recycle();
            this.layer = null;
        }
        Bitmap[] bitmapArr = this.thumbs;
        int length = bitmapArr.length;
        for (int i = MODE_HOME; i < length; i += MODE_SETTINGS) {
            Bitmap bitmap2 = bitmapArr[i];
            if (bitmap2 != null) {
                bitmap2.recycle();
            }
        }
        Bitmap[] bitmapArr2 = this.platePreviews;
        int length2 = bitmapArr2.length;
        for (int i2 = MODE_HOME; i2 < length2; i2 += MODE_SETTINGS) {
            Bitmap bitmap3 = bitmapArr2[i2];
            if (bitmap3 != null) {
                bitmap3.recycle();
            }
        }
        int i3 = MODE_HOME;
        while (true) {
            int[] iArr = this.tyreTex;
            if (i3 >= iArr.length) {
                return;
            }
            int i4 = iArr[i3];
            if (i4 != 0) {
                GLES30.glDeleteTextures(MODE_SETTINGS, new int[]{i4}, MODE_HOME);
                this.tyreTex[i3] = MODE_HOME;
            }
            this.tyreCache[i3] = null;
            i3 += MODE_SETTINGS;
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
        for (int i = MODE_HOME; i < MODE_PLATE; i += MODE_SETTINGS) {
            int iIndexOf = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼ABCDEFGHJKLMNPQRSTUVWXYZ0123456789".indexOf(str.charAt(i));
            if (iIndexOf >= 0) {
                int i2 = (iIndexOf % MODE_PLATE) * 128;
                int i3 = (iIndexOf / MODE_PLATE) * 200;
                int i4 = iArr[i] * MODE_TYRES;
                canvas.drawBitmap(bitmapImage2, new Rect(i2, i3, i2 + 128, i3 + 200), new Rect(i4 - 64, 40, i4 + 64, 240), new Paint(MODE_TYRES));
            }
        }
        bitmapImage2.recycle();
        return bitmapCopy;
    }

    void presented(long j) {
        if (this.d.reports == null) {
            return;
        }
        Notice notice = this.d.reports.notices.active;
        if (notice != null && notice != this.reported) {
            this.reported = notice;
            this.d.reports.notices.presented(notice);
        }
        if (this.confirmation == null || this.d.reveal <= 0.0f) {
            return;
        }
        this.confirmation.presented(j);
    }

    void draw(int i, int i2, boolean z, boolean z2) {
        synchronized (this.d) {
            long jUptimeMillis = SystemClock.uptimeMillis();
            long j = this.lastFrameMs;
            if (j > 0) {
                long j2 = jUptimeMillis - j;
                if (j2 > 0 && j2 < 250) {
                    float f = (this.measuredFps * 0.9f) + ((1000.0f / j2) * 0.1f);
                    this.measuredFps = f;
                    this.measuredFps = Math.max(1.0f, Math.min(120.0f, f));
                }
            }
            this.lastFrameMs = jUptimeMillis;
            if (this.lastFpsUpdateMs == 0) {
                this.lastFpsUpdateMs = jUptimeMillis;
            }
            if (jUptimeMillis - this.lastFpsUpdateMs >= 1000) {
                this.displayFps = Math.max(MODE_SETTINGS, Math.min(120, Math.round(this.measuredFps)));
                this.lastFpsUpdateMs = jUptimeMillis;
            }
            int iResolveMode = resolveMode(z2);
            if (this.d.reports != null) {
                Notice notice = this.d.reports.notices.active;
            }
            GLES30.glBindTexture(3553, this.tex);
            boolean z3 = (iResolveMode != 0 || this.displayFps == this.lastRenderedFps) ? MODE_HOME : MODE_SETTINGS;
            if (this.mode != iResolveMode || this.revision != this.d.revision || this.viewer != z || this.viewW != i || this.viewH != i2 || z3) {
                this.viewW = i;
                this.viewH = i2;
                this.mode = iResolveMode;
                this.revision = this.d.revision;
                this.viewer = z;
                this.confirmation = null;
                if (!this.d.agreed) {
                    this.mode = MODE_NOTICE;
                }
                renderLayer(i, i2, this.mode);
                if (this.mode == 0) {
                    this.lastRenderedFps = this.displayFps;
                }
                GLES30.glBindTexture(3553, this.tex);
                GLUtils.texImage2D(3553, MODE_HOME, this.layer, MODE_HOME);
            }
            float fMax = this.mode == MODE_SETTINGS ? Math.max(0.0f, Math.min(1.0f, this.d.reveal)) : 1.0f;
            if (fMax <= 0.001f) {
                return;
            }
            this.gl.use();
            GLES30.glEnable(3042);
            GLES30.glBlendFunc(MODE_SETTINGS, 771);
            GLES30.glUniform4f(this.gl.u("rect"), 0.0f, 0.0f, 1.0f, 1.0f);
            this.gl.scalar("opacity", fMax);
            GLES30.glDrawArrays(MODE_REPORT, MODE_HOME, MODE_ANNOUNCEMENT);
            GLES30.glDisable(3042);
            int i3 = this.mode;
            if (i3 == 0 || i3 == MODE_TYRES) {
                drawTyreOverlays(i, i2);
            }
        }
    }

    private int resolveMode(boolean z) {
        if (!this.d.agreed) {
            return MODE_NOTICE;
        }
        if (this.d.reports != null && this.d.reports.notices.active != null) {
            return MODE_ANNOUNCEMENT;
        }
        if (this.d.reports != null && this.d.reports.page != Reports.Page.NONE) {
            return MODE_REPORT;
        }
        if (this.d.diagnostics) {
            return MODE_DIAGNOSTICS;
        }
        if (this.d.editor != null) {
            return MODE_PAINT;
        }
        if (this.d.draft != null) {
            return MODE_PLATE;
        }
        if (this.d.open || this.d.reveal > 0.001f) {
            return MODE_SETTINGS;
        }
        if (z) {
            return MODE_TYRES;
        }
        return this.d.hudHidden ? MODE_HIDDEN : MODE_HOME;
    }

    private void renderLayer(int i, int i2, int i3) {
        Bitmap bitmap = this.layer;
        if (bitmap == null || bitmap.getWidth() != i || this.layer.getHeight() != i2) {
            Bitmap bitmap2 = this.layer;
            if (bitmap2 != null) {
                bitmap2.recycle();
            }
            this.layer = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
            this.c = null;
        }
        Canvas canvas = this.c;
        if (canvas == null) {
            this.c = new Canvas(this.layer);
        } else {
            canvas.setBitmap(this.layer);
        }
        this.c.setMatrix(null);
        this.layer.eraseColor(MODE_HOME);
        float fScale = HudLayout.scale(i, i2);
        float fVw = HudLayout.vw(i, i2);
        switch (i3) {
            case MODE_SETTINGS /* 1 */:
                this.c.scale(fScale, fScale);
                drawSettings(this.c, fVw);
                break;
            case MODE_TYRES /* 2 */:
                this.c.scale(fScale, fScale);
                drawTyres(this.c, fVw);
                break;
            case MODE_NOTICE /* 3 */:
                drawNoticeLayer(this.c, i, i2);
                break;
            case MODE_ANNOUNCEMENT /* 4 */:
                drawAnnouncementLayer(this.c, i, i2);
                break;
            case MODE_REPORT /* 5 */:
                this.c.scale(fScale, fScale);
                drawReportCard(this.c, fVw);
                break;
            case MODE_DIAGNOSTICS /* 6 */:
                this.c.scale(fScale, fScale);
                drawDiagnosticsCard(this.c, fVw);
                break;
            case MODE_PAINT /* 7 */:
                this.c.scale(fScale, fScale);
                drawPaintCard(this.c, fVw);
                break;
            case MODE_PLATE /* 8 */:
                this.c.scale(fScale, fScale);
                drawPlateCard(this.c, fVw);
                break;
            case MODE_HIDDEN /* 9 */:
                this.c.scale(fScale, fScale);
                drawRestorePill(this.c, fVw);
                break;
            default:
                this.c.scale(fScale, fScale);
                drawHome(this.c, fVw);
                break;
        }
    }

    private void drawHome(Canvas canvas, float f) {
        boolean z = this.d.night;
        drawTopTelemetry(canvas, f, z);
        if (this.d.showClock || this.d.showDate) {
            Calendar calendar = Calendar.getInstance();
            if (this.d.showClock) {
                UiTheme.textNumeric(canvas, this.tp, String.format(Locale.US, "%02d:%02d", Integer.valueOf(calendar.get(11)), Integer.valueOf(calendar.get(12))), 42.0f, 194.0f, 88.0f, UiTheme.ink(z), UiTheme.display(), Paint.Align.LEFT);
            }
            if (this.d.showDate) {
                UiTheme.text(canvas, this.tp, String.format(Locale.CHINA, "%s · %d月%d日", weekDay(calendar.get(MODE_PAINT)), Integer.valueOf(calendar.get(MODE_TYRES) + MODE_SETTINGS), Integer.valueOf(calendar.get(MODE_REPORT))), 46.0f, this.d.showClock ? 232.0f : 160.0f, 20.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
                if (this.d.showClock) {
                    UiTheme.text(canvas, this.tp, this.d.sceneStatusText(), 46.0f, 260.0f, 14.5f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
                }
            }
        }
        if (this.d.showWeather) {
            drawWeatherCard(canvas, f, z);
        }
        if (this.d.showDock) {
            drawMiniCard(canvas, f, z);
            drawDock(canvas, f, z);
        } else {
            RectF rectFFallbackSettings = HudLayout.fallbackSettings(f);
            UiTheme.card(canvas, this.p, rectFFallbackSettings, 18.0f, UiTheme.card(z), UiTheme.cardStroke(z));
            UiTheme.dockIcon(canvas, this.p, MODE_NOTICE, rectFFallbackSettings.centerX(), rectFFallbackSettings.centerY(), 22.0f, UiTheme.accent(z));
        }
    }

    private void drawRestorePill(Canvas canvas, float f) {
        boolean z = this.d.night;
        RectF rectFRestorePill = HudLayout.restorePill(f);
        UiTheme.card(canvas, this.p, rectFRestorePill, 19.0f, UiTheme.cardElevated(z), UiTheme.cardStroke(z));
        UiTheme.dockIcon(canvas, this.p, MODE_REPORT, rectFRestorePill.left + 25.0f, rectFRestorePill.centerY(), 16.0f, UiTheme.accent(z));
        UiTheme.text(canvas, this.tp, "显示桌面组件", rectFRestorePill.left + 43.0f, rectFRestorePill.centerY() + 5.0f, 14.5f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
    }

    private String weekDay(int i) {
        return new String[]{"周日", "周一", "周二", "周三", "周四", "周五", "周六"}[Math.max(MODE_HOME, Math.min(MODE_DIAGNOSTICS, i - 1))];
    }

    /* JADX WARN: Failed to calculate best type for var: r13v2 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r13v2 ??, new type: float[]
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 6 more
     */
    /* JADX WARN: Failed to calculate best type for var: r13v2 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r13v2 ??, new type: float[]
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r14v4 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r14v4 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 6 more
     */
    /* JADX WARN: Failed to calculate best type for var: r14v4 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r14v4 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r18v0 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r18v0 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 6 more
     */
    /* JADX WARN: Failed to calculate best type for var: r18v0 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r18v0 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r18v1 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r18v1 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r18v2 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r18v2 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r22v0 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r22v0 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r22v1 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r22v1 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v19 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v19 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v20 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v20 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v21 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v21 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v22 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v22 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v23 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v23 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v24 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v24 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v25 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v25 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v29 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v29 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v32 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v32 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v33 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v33 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v34 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v34 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r2v43 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v43 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r30v0 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r30v0 ??, new type: android.graphics.Canvas
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r31v0 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r31v0 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r3v11 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r3v11 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r3v12 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r3v12 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r3v19 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r3v19 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r3v21 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r3v21 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r3v26 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r3v26 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to calculate best type for var: r3v27 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r3v27 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$1(TypeInferenceVisitor.java:103)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 7 more
     */
    /* JADX WARN: Failed to set immutable type for var: r30v0 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r30v0 ??, new type: android.graphics.Canvas
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.applyWithWiderIgnSame(TypeUpdate.java:73)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setImmutableType(TypeInferenceVisitor.java:111)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$0(TypeInferenceVisitor.java:102)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:102)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 6 more
     */
    /* JADX WARN: Failed to set immutable type for var: r31v0 ??
    jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r31v0 ??, new type: float
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.applyWithWiderIgnSame(TypeUpdate.java:73)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setImmutableType(TypeInferenceVisitor.java:111)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$0(TypeInferenceVisitor.java:102)
    	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:102)
    	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
    Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
    	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
    	... 6 more
     */
    /*  JADX ERROR: Types fix failed
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r14v4 ??, new type: float
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryPossibleTypes(FixTypesVisitor.java:186)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:245)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
        Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
        	... 5 more
        */
    private void drawTopTelemetry(android.graphics.Canvas r30, float r31, boolean r32) {
        /*
            Method dump skipped, instruction units count: 735
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.vino.car3dwall.Hud.drawTopTelemetry(android.graphics.Canvas, float, boolean):void");
    }

    private float clamp(float f, float f2, float f3) {
        return Math.max(f2, Math.min(f3, f));
    }

    private void drawMiniCard(Canvas canvas, float f, boolean z) {
        RectF rectFMiniCard = HudLayout.miniCard(f);
        UiTheme.glass(canvas, this.p, rectFMiniCard, 22.0f, z, false);
        RectF rectFMiniThumb = HudLayout.miniThumb(f);
        canvas.save();
        Path path = new Path();
        path.addRoundRect(rectFMiniThumb, 16.0f, 16.0f, Path.Direction.CW);
        canvas.clipPath(path);
        Bitmap bitmapThumb = thumb(this.d.theme, z);
        if (bitmapThumb != null) {
            drawCenterCrop(canvas, bitmapThumb, rectFMiniThumb);
        } else {
            UiTheme.reset(this.p);
            this.p.setColor(UiTheme.track(z));
            canvas.drawRect(rectFMiniThumb, this.p);
        }
        canvas.restore();
        UiTheme.outline(canvas, this.p, rectFMiniThumb, 16.0f, UiTheme.cardStroke(z), 1.0f);
        float f2 = rectFMiniCard.left + 118.0f;
        UiTheme.text(canvas, this.tp, "当前壁纸", f2, rectFMiniCard.top + 28.0f, 11.5f, UiTheme.muted(z), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, Desk.SCENES[this.d.theme], f2, 54.0f + rectFMiniCard.top, 18.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, (z ? "夜间" : "白天") + " · " + (this.d.hd ? "高清" : "平衡"), f2, 74.0f + rectFMiniCard.top, 12.5f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
        drawMiniArrow(canvas, HudLayout.miniPrev(f), false, z);
        drawMiniDayNight(canvas, HudLayout.miniCenter(f), z);
        drawMiniArrow(canvas, HudLayout.miniNext(f), true, z);
        RectF rectF = new RectF(rectFMiniCard.left + 10.0f, rectFMiniCard.bottom - 10.0f, rectFMiniCard.right - 12.0f, rectFMiniCard.bottom - 7.0f);
        UiTheme.card(canvas, this.p, rectF, 1.5f, UiTheme.track(z), MODE_HOME);
        UiTheme.card(canvas, this.p, new RectF(rectF.left, rectF.top, rectF.left + (rectF.width() * ((this.d.theme + 1.0f) / Desk.SCENES.length)), rectF.bottom), 1.5f, UiTheme.highlight(z), MODE_HOME);
    }

    private void drawMiniArrow(Canvas canvas, RectF rectF, boolean z, boolean z2) {
        UiTheme.reset(this.p);
        this.p.setColor(UiTheme.track(z2));
        canvas.drawCircle(rectF.centerX(), rectF.centerY(), rectF.width() * 0.5f, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(1.9f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setStrokeJoin(Paint.Join.ROUND);
        this.p.setColor(UiTheme.muted(z2));
        float fCenterX = rectF.centerX();
        float fCenterY = rectF.centerY();
        float f = z ? 1.0f : -1.0f;
        float f2 = fCenterX - (3.0f * f);
        float f3 = fCenterX + (f * 2.0f);
        canvas.drawLine(f2, fCenterY - 5.0f, f3, fCenterY, this.p);
        canvas.drawLine(f3, fCenterY, f2, fCenterY + 5.0f, this.p);
    }

    private void drawMiniDayNight(Canvas canvas, RectF rectF, boolean z) {
        UiTheme.reset(this.p);
        this.p.setColor(UiTheme.accent(z));
        canvas.drawCircle(rectF.centerX(), rectF.centerY(), rectF.width() * 0.5f, this.p);
        int iAccentInk = UiTheme.accentInk(z);
        if (z) {
            drawSunIcon(canvas, rectF.centerX(), rectF.centerY(), 9.0f, iAccentInk);
            return;
        }
        UiTheme.reset(this.p);
        this.p.setColor(iAccentInk);
        canvas.drawCircle(rectF.centerX(), rectF.centerY(), 7.0f, this.p);
        this.p.setColor(UiTheme.accent(z));
        canvas.drawCircle(rectF.centerX() + 3.5f, rectF.centerY() - 2.5f, 6.0f, this.p);
    }

    private void drawWeatherCard(Canvas canvas, float f, boolean z) {
        RectF rectFStatusRect = HudLayout.statusRect(f);
        UiTheme.glass(canvas, this.p, rectFStatusRect, 22.0f, z, false);
        float f2 = 38.0f + rectFStatusRect.left;
        float fCenterY = rectFStatusRect.centerY() - 2.0f;
        if (this.d.theme == MODE_TYRES) {
            drawSnowIcon(canvas, f2, fCenterY, 15.0f, UiTheme.accent(z));
        } else {
            drawSunIcon(canvas, f2, fCenterY, 14.0f, this.d.theme == MODE_SETTINGS ? UiTheme.warn(z) : UiTheme.accent(z));
        }
        UiTheme.text(canvas, this.tp, this.d.weatherTitle(), rectFStatusRect.left + 68.0f, rectFStatusRect.top + 39.0f, 20.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, this.d.sceneStatusText(), rectFStatusRect.left + 68.0f, rectFStatusRect.top + 63.0f, 12.5f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
    }

    private void drawSunIcon(Canvas canvas, float f, float f2, float f3, int i) {
        UiTheme.reset(this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.2f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setColor(i);
        canvas.drawCircle(f, f2, 0.55f * f3, this.p);
        for (int i2 = MODE_HOME; i2 < MODE_PLATE; i2 += MODE_SETTINGS) {
            double d = (((double) i2) * 3.141592653589793d) / 4.0d;
            float fCos = ((float) Math.cos(d)) * f3;
            float fSin = ((float) Math.sin(d)) * f3;
            canvas.drawLine(f + (fCos * 0.86f), f2 + (0.86f * fSin), f + (fCos * 1.22f), f2 + (fSin * 1.22f), this.p);
        }
    }

    private void drawSnowIcon(Canvas canvas, float f, float f2, float f3, int i) {
        UiTheme.reset(this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.2f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setColor(i);
        for (int i2 = MODE_HOME; i2 < MODE_NOTICE; i2 += MODE_SETTINGS) {
            double d = (((double) i2) * 3.141592653589793d) / 3.0d;
            float fCos = ((float) Math.cos(d)) * f3;
            float fSin = ((float) Math.sin(d)) * f3;
            canvas.drawLine(f - fCos, f2 - fSin, f + fCos, f2 + fSin, this.p);
        }
        canvas.drawCircle(f, f2, 2.2f, this.p);
    }

    private void drawDock(Canvas canvas, float f, boolean z) {
        int length = this.d.dockOrder.length;
        RectF rectFDock = HudLayout.dock(f, length);
        UiTheme.glass(canvas, this.p, rectFDock, 30.0f, z, false);
        for (int i = MODE_HOME; i < length; i += MODE_SETTINGS) {
            RectF rectFDockItem = HudLayout.dockItem(f, length, i);
            int i2 = this.d.dockOrder[i];
            boolean z2 = i2 == 0 ? true : MODE_HOME;
            if (i == length - 1) {
                UiTheme.reset(this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(1.0f);
                this.p.setColor(UiTheme.divider(z));
                canvas.drawLine(rectFDockItem.left - 5.0f, rectFDock.top + 16.0f, rectFDockItem.left - 5.0f, rectFDock.bottom - 16.0f, this.p);
            }
            UiTheme.dockIcon(canvas, this.p, i2, rectFDockItem.centerX(), rectFDockItem.top + 23.0f, 21.0f, z2 ? UiTheme.ink(z) : UiTheme.muted(z));
            UiTheme.centered(canvas, this.tp, Desk.DOCK_NAMES[i2], rectFDockItem.centerX(), rectFDockItem.bottom - 13.0f, 12.5f, z2 ? UiTheme.ink(z) : UiTheme.muted(z), z2 ? UiTheme.medium() : UiTheme.regular());
        }
    }

    private void drawTyres(Canvas canvas, float f) {
        String str;
        boolean z = this.d.night;
        RectF rectF = new RectF(32.0f, 196.0f, 384.0f, 330.0f);
        UiTheme.glass(canvas, this.p, rectF, 22.0f, z, false);
        UiTheme.text(canvas, this.tp, "胎压监测", rectF.left + 22.0f, rectF.top + 38.0f, 20.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        if (!this.d.showTyreLabels) {
            str = "胎压标注已关闭，可在“组件”中重新开启。";
        } else {
            Objects.requireNonNull(this.d.state);
            str = "等待读取胎压；数值将直接显示在轮胎上。";
        }
        UiTheme.text(canvas, this.tp, str, rectF.left + 22.0f, rectF.top + 70.0f, 14.5f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "拖动车辆旋转可查看另一侧轮胎", rectF.left + 22.0f, rectF.top + 98.0f, 14.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
    }

    private void drawSettings(Canvas canvas, float f) {
        boolean z = this.d.night;
        UiTheme.reset(this.p);
        this.p.setColor(UiTheme.scrim(z));
        canvas.drawRect(0.0f, 0.0f, f, 720.0f, this.p);
        RectF rectFDrawer = HudLayout.drawer(f);
        UiTheme.glass(canvas, this.p, rectFDrawer, 30.0f, z, true);
        UiTheme.text(canvas, this.tp, "壁纸与桌面", 24.0f + rectFDrawer.left, rectFDrawer.top + 48.0f, 25.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        RectF rectFCloseRect = HudLayout.closeRect(f);
        UiTheme.card(canvas, this.p, rectFCloseRect, 20.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.reset(this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.0f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setColor(UiTheme.muted(z));
        float fCenterX = rectFCloseRect.centerX();
        float fCenterY = rectFCloseRect.centerY();
        float f2 = fCenterX - 6.0f;
        float f3 = fCenterY - 6.0f;
        float f4 = fCenterX + 6.0f;
        float f5 = 6.0f + fCenterY;
        canvas.drawLine(f2, f3, f4, f5, this.p);
        canvas.drawLine(f4, f3, f2, f5, this.p);
        String[] strArr = {"场景", "外观", "组件", "系统"};
        int i = MODE_HOME;
        while (i < MODE_ANNOUNCEMENT) {
            RectF rectFTabRect = HudLayout.tabRect(f, i);
            boolean z2 = this.d.tab == i ? MODE_SETTINGS : MODE_HOME;
            if (z2) {
                UiTheme.card(canvas, this.p, rectFTabRect, 16.0f, UiTheme.selected(z), MODE_HOME);
            }
            UiTheme.centered(canvas, this.tp, strArr[i], rectFTabRect.centerX(), rectFTabRect.centerY(), 15.0f, z2 ? UiTheme.accent(z) : UiTheme.muted(z), z2 ? UiTheme.medium() : UiTheme.regular());
            i += MODE_SETTINGS;
        }
        int i2 = this.d.tab;
        if (i2 == MODE_SETTINGS) {
            drawLookTab(canvas, f, z);
            return;
        }
        if (i2 == MODE_TYRES) {
            drawWidgetsTab(canvas, f, z);
        } else if (i2 == MODE_NOTICE) {
            drawSystemTab(canvas, f, z);
        } else {
            drawSceneTab(canvas, f, z);
        }
    }

    private void drawSceneTab(Canvas canvas, float f, boolean z) {
        RectF rectFContent = HudLayout.content(f);
        UiTheme.text(canvas, this.tp, "动态壁纸", rectFContent.left, rectFContent.top + 14.0f, 15.0f, UiTheme.muted(z), UiTheme.medium(), Paint.Align.LEFT);
        int i = MODE_HOME;
        while (true) {
            if (i >= Desk.SCENES.length) {
                break;
            }
            RectF rectFWallpaperCard = HudLayout.wallpaperCard(f, i);
            boolean z2 = this.d.theme != i ? MODE_HOME : true;
            UiTheme.glass(canvas, this.p, rectFWallpaperCard, 20.0f, z, false);
            Bitmap bitmapThumb = thumb(i, z);
            RectF rectF = new RectF(rectFWallpaperCard.left, rectFWallpaperCard.top, rectFWallpaperCard.right, rectFWallpaperCard.top + 108.0f);
            canvas.save();
            Path path = new Path();
            path.addRoundRect(rectFWallpaperCard, 20.0f, 20.0f, Path.Direction.CW);
            canvas.clipPath(path);
            if (bitmapThumb != null) {
                drawCenterCrop(canvas, bitmapThumb, rectF);
            } else {
                UiTheme.reset(this.p);
                this.p.setColor(UiTheme.track(z));
                canvas.drawRect(rectF, this.p);
            }
            UiTheme.reset(this.p);
            this.p.setColor(z ? 1711276032 : 872415231);
            canvas.drawRect(rectF, this.p);
            canvas.restore();
            UiTheme.card(canvas, this.p, rectFWallpaperCard, 20.0f, MODE_HOME, MODE_HOME);
            UiTheme.centered(canvas, this.tp, Desk.SCENES[i], rectFWallpaperCard.centerX(), rectFWallpaperCard.bottom - 18.0f, 14.5f, z2 ? UiTheme.accent(z) : UiTheme.ink(z), UiTheme.medium());
            if (z2) {
                UiTheme.outline(canvas, this.p, rectFWallpaperCard, 20.0f, UiTheme.accent(z), 2.4f);
                UiTheme.reset(this.p);
                this.p.setColor(UiTheme.accent(z));
                canvas.drawCircle(rectFWallpaperCard.right - 17.0f, rectFWallpaperCard.top + 17.0f, 11.0f, this.p);
                UiTheme.check(canvas, this.p, rectFWallpaperCard.right - 17.0f, 17.0f + rectFWallpaperCard.top, 11.0f, UiTheme.accentInk(z), 2.0f);
            } else {
                UiTheme.outline(canvas, this.p, rectFWallpaperCard, 20.0f, UiTheme.cardStroke(z), 1.0f);
            }
            i += MODE_SETTINGS;
        }
        UiTheme.text(canvas, this.tp, "昼夜模式", rectFContent.left, rectFContent.top + 220.0f, 15.0f, UiTheme.muted(z), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(f, 232.0f), Desk.MODES, this.d.mode, z);
        UiTheme.text(canvas, this.tp, "渲染画质", rectFContent.left, rectFContent.top + 310.0f, 15.0f, UiTheme.muted(z), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(f, 322.0f), new String[]{"高清", "平衡"}, !this.d.hd ? 1 : 0, z);
        UiTheme.text(canvas, this.tp, "平衡模式省电；高清模式启用超采样。", rectFContent.left, rectFContent.top + 406.0f, 13.5f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
        RectF rectFApplyWallpaper = HudLayout.applyWallpaper(f);
        boolean z3 = this.d.choose != null ? MODE_SETTINGS : false;
        UiTheme.card(canvas, this.p, rectFApplyWallpaper, 18.0f, z3 ? UiTheme.accent(z) : UiTheme.track(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, z3 ? "设为动态壁纸" : "已作为动态壁纸运行", rectFApplyWallpaper.centerX(), rectFApplyWallpaper.centerY(), 17.0f, z3 ? UiTheme.accentInk(z) : UiTheme.muted(z), UiTheme.medium());
    }

    private void drawSegmented(Canvas canvas, RectF rectF, String[] strArr, int i, boolean z) {
        UiTheme.card(canvas, this.p, rectF, 15.0f, UiTheme.track(z), MODE_HOME);
        float fWidth = rectF.width() / strArr.length;
        if (i >= 0 && i < strArr.length) {
            UiTheme.card(canvas, this.p, new RectF(rectF.left + (i * fWidth) + 3.0f, rectF.top + 3.0f, (rectF.left + ((i + MODE_SETTINGS) * fWidth)) - 3.0f, rectF.bottom - 3.0f), 12.0f, UiTheme.selected(z), MODE_HOME);
        }
        int i2 = MODE_HOME;
        while (i2 < strArr.length) {
            UiTheme.centered(canvas, this.tp, strArr[i2], rectF.left + ((i2 + 0.5f) * fWidth), rectF.centerY(), 15.0f, i2 == i ? UiTheme.accent(z) : UiTheme.muted(z), i2 == i ? UiTheme.medium() : UiTheme.regular());
            i2 += MODE_SETTINGS;
        }
    }

    private void drawLookTab(Canvas canvas, float f, boolean z) {
        Canvas canvas2;
        RectF rectFContent = HudLayout.content(f);
        UiTheme.text(canvas, this.tp, "车漆 · " + this.d.paintName(), rectFContent.left, 18.0f + rectFContent.top, 17.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        int length = this.d.paints.colors.length + (this.d.customAllowed() ? 1 : 0);
        int i = MODE_HOME;
        while (i < length) {
            RectF rectFSwatchCell = HudLayout.swatchCell(f, i);
            boolean z2 = i == this.d.paints.colors.length ? MODE_SETTINGS : false;
            boolean z3 = this.d.finish == i ? MODE_SETTINGS : false;
            float fCenterX = rectFSwatchCell.centerX();
            float fCenterY = rectFSwatchCell.centerY();
            if (z2 && this.d.custom == null) {
                UiTheme.card(canvas, this.p, new RectF(fCenterX - 20.0f, fCenterY - 20.0f, fCenterX + 20.0f, 20.0f + fCenterY), 20.0f, UiTheme.track(z), MODE_HOME);
                UiTheme.reset(this.p);
                this.p.setColor(UiTheme.accent(z));
                this.p.setStrokeWidth(2.5f);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                canvas.drawLine(fCenterX - 8.0f, fCenterY, fCenterX + 8.0f, fCenterY, this.p);
                canvas.drawLine(fCenterX, fCenterY - 8.0f, fCenterX, fCenterY + 8.0f, this.p);
            } else {
                Desk desk = this.d;
                int i2 = (z2 ? desk.custom : desk.paints.colors[i]).rgb;
                if (z3) {
                    canvas2 = canvas;
                    UiTheme.outline(canvas2, this.p, new RectF(fCenterX - 24.0f, fCenterY - 24.0f, fCenterX + 24.0f, 24.0f + fCenterY), 24.0f, UiTheme.accent(z), 2.0f);
                } else {
                    canvas2 = canvas;
                }
                UiTheme.reset(this.p);
                this.p.setColor(i2 | (-16777216));
                canvas2.drawCircle(fCenterX, fCenterY, 19.0f, this.p);
                UiTheme.outline(canvas2, this.p, new RectF(fCenterX - 19.0f, fCenterY - 19.0f, fCenterX + 19.0f, fCenterY + 19.0f), 19.0f, z ? 872415231 : 570425344, 1.0f);
                if (z3) {
                    UiTheme.check(canvas, this.p, fCenterX, fCenterY, 15.0f, Color.luminance(i2) > 0.5f ? -15918552 : -1, 2.2f);
                }
            }
            i += MODE_SETTINGS;
        }
        if (this.d.customAllowed()) {
            drawSecondaryAction(canvas, HudLayout.customPaintButton(f), "自定义车漆", z);
        } else {
            UiTheme.centered(canvas, this.tp, "当前车型使用原厂固定色", rectFContent.centerX(), 210.0f + rectFContent.top, 14.5f, UiTheme.muted(z), UiTheme.regular());
        }
        UiTheme.divider(canvas, this.p, rectFContent.left, rectFContent.right, 254.0f + rectFContent.top, UiTheme.divider(z));
        String str = (this.d.plate == null || this.d.plate.isEmpty()) ? "未设置 (DiLink)" : this.d.plate;
        UiTheme.text(canvas, this.tp, "车牌 · " + str, rectFContent.left, 280.0f + rectFContent.top, 17.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        drawSecondaryAction(canvas, HudLayout.plateEditButton(f), "更换车牌", z);
        drawSecondaryAction(canvas, HudLayout.plateClearButton(f), "清除车牌", z);
        UiTheme.divider(canvas, this.p, rectFContent.left, rectFContent.right, rectFContent.top + 358.0f, UiTheme.divider(z));
        Paint paint = this.tp;
        Objects.requireNonNull(this.d.model);
        UiTheme.text(canvas, paint, "车型 · ", rectFContent.left, rectFContent.top + 388.0f, 16.0f, UiTheme.ink(z), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "当前方案 · " + Desk.SCENES[this.d.theme] + " / " + Desk.MODES[this.d.mode] + " / " + (this.d.hd ? "高清" : "平衡"), rectFContent.left, 418.0f + rectFContent.top, 15.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "轻触车身可旋转，进入轮胎视角可查看胎压。", rectFContent.left, rectFContent.top + 448.0f, 14.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
    }

    private void drawWidgetsTab(Canvas canvas, float f, boolean z) {
        Hud hud = this;
        RectF rectFContent = HudLayout.content(f);
        String[] strArr = {"时钟", "日期", "车况状态", "右上角天气", "底部 Dock", "胎压标注（显示在轮胎上）"};
        boolean[] zArr = {hud.d.showClock, hud.d.showDate, hud.d.showStatus, hud.d.showWeather, hud.d.showDock, hud.d.showTyreLabels};
        for (int i = MODE_HOME; i < MODE_DIAGNOSTICS; i += MODE_SETTINGS) {
            RectF rectFWidgetRow = HudLayout.widgetRow(f, i);
            UiTheme.text(canvas, hud.tp, strArr[i], rectFWidgetRow.left, rectFWidgetRow.centerY() + 5.0f, 16.0f, UiTheme.ink(z), UiTheme.regular(), Paint.Align.LEFT);
            UiTheme.toggle(canvas, hud.p, HudLayout.widgetSwitch(f, i), zArr[i], z);
        }
        boolean z2 = z;
        UiTheme.divider(canvas, hud.p, rectFContent.left, rectFContent.right, rectFContent.top + 292.0f, UiTheme.divider(z2));
        UiTheme.text(canvas, hud.tp, "Dock 排序", rectFContent.left, rectFContent.top + 312.0f, 15.0f, UiTheme.muted(z2), UiTheme.medium(), Paint.Align.LEFT);
        int i2 = MODE_HOME;
        while (i2 < hud.d.dockOrder.length) {
            RectF rectFDockOrderRow = HudLayout.dockOrderRow(f, i2);
            Paint paint = hud.tp;
            int i3 = i2 + MODE_SETTINGS;
            UiTheme.text(canvas, paint, i3 + ".  " + Desk.DOCK_NAMES[hud.d.dockOrder[i2]], rectFDockOrderRow.left, rectFDockOrderRow.centerY() + 5.0f, 15.0f, UiTheme.ink(z2), UiTheme.regular(), Paint.Align.LEFT);
            hud.drawArrowButton(canvas, HudLayout.dockOrderButton(f, i2, true), true, i2 > 0 ? MODE_SETTINGS : MODE_HOME, z2);
            hud.drawArrowButton(canvas, HudLayout.dockOrderButton(f, i2, false), false, i2 < hud.d.dockOrder.length - MODE_SETTINGS ? MODE_SETTINGS : MODE_HOME, z);
            hud = this;
            z2 = z;
            i2 = i3;
        }
    }

    private void drawArrowButton(Canvas canvas, RectF rectF, boolean z, boolean z2, boolean z3) {
        UiTheme.card(canvas, this.p, rectF, 10.0f, UiTheme.track(z3), MODE_HOME);
        UiTheme.reset(this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.0f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setStrokeJoin(Paint.Join.ROUND);
        this.p.setColor(z2 ? UiTheme.accent(z3) : blendAlpha(UiTheme.muted(z3), 102));
        float fCenterX = rectF.centerX();
        float fCenterY = rectF.centerY();
        if (z) {
            float f = fCenterY + 3.0f;
            float f2 = fCenterY - 4.0f;
            canvas.drawLine(fCenterX - 6.0f, f, fCenterX, f2, this.p);
            canvas.drawLine(fCenterX, f2, fCenterX + 6.0f, f, this.p);
            return;
        }
        float f3 = fCenterY - 3.0f;
        float f4 = fCenterY + 4.0f;
        canvas.drawLine(fCenterX - 6.0f, f3, fCenterX, f4, this.p);
        canvas.drawLine(fCenterX, f4, fCenterX + 6.0f, f3, this.p);
    }

    private void drawSystemTab(Canvas canvas, float f, boolean z) {
        RectF rectFContent = HudLayout.content(f);
        UiTheme.text(canvas, this.tp, "帧率策略", rectFContent.left, rectFContent.top + 18.0f, 15.0f, UiTheme.muted(z), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(f, 34.0f), new String[]{"自动", "30 帧", "60 帧"}, this.d.fpsMode, z);
        UiTheme.text(canvas, this.tp, "雨雪粒子", rectFContent.left, rectFContent.top + 102.0f, 15.0f, UiTheme.muted(z), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(f, 118.0f), new String[]{"低", "标准", "高"}, this.d.snowQuality, z);
        UiTheme.text(canvas, this.tp, "自动：交互时 60fps，静止时 30fps；粒子档位影响 GPU 负载。", rectFContent.left, rectFContent.top + 180.0f, 13.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
        drawSecondaryAction(canvas, HudLayout.updateButton(f), "检查更新", z);
        drawSecondaryAction(canvas, HudLayout.diagnosticsButton(f), "车况诊断", z);
        UiTheme.text(canvas, this.tp, "小迪桌面 · v0.1.6", rectFContent.left, rectFContent.bottom - 14.0f, 14.0f, UiTheme.muted(z), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "com.kriszu", rectFContent.right, rectFContent.bottom - 14.0f, 14.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.RIGHT);
    }

    private void drawSecondaryAction(Canvas canvas, RectF rectF, String str, boolean z) {
        UiTheme.card(canvas, this.p, rectF, 15.0f, UiTheme.track(z), UiTheme.cardStroke(z));
        UiTheme.text(canvas, this.tp, str, rectF.left + 16.0f, rectF.centerY() + 5.5f, 16.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.reset(this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.0f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setStrokeJoin(Paint.Join.ROUND);
        this.p.setColor(UiTheme.accent(z));
        float f = rectF.right - 24.0f;
        float fCenterY = rectF.centerY();
        float f2 = f - 4.0f;
        float f3 = f + 2.0f;
        canvas.drawLine(f2, fCenterY - 6.0f, f3, fCenterY, this.p);
        canvas.drawLine(f3, fCenterY, f2, fCenterY + 6.0f, this.p);
    }

    private void drawPrimaryButton(Canvas canvas, RectF rectF, String str, boolean z, boolean z2) {
        UiTheme.card(canvas, this.p, rectF, 17.0f, z ? UiTheme.accent(z2) : UiTheme.track(z2), MODE_HOME);
        UiTheme.centered(canvas, this.tp, str, rectF.centerX(), rectF.centerY(), 17.0f, z ? UiTheme.accentInk(z2) : UiTheme.muted(z2), UiTheme.medium());
    }

    private void drawNoticeLayer(Canvas canvas, int i, int i2) {
        float fNoticeScale = Desk.noticeScale(i, i2, this.viewer);
        float fNoticeTop = Desk.noticeTop(i, i2, this.viewer);
        canvas.save();
        canvas.translate((i * 0.5f) - (296.0f * fNoticeScale), fNoticeTop);
        canvas.scale(fNoticeScale, fNoticeScale);
        boolean z = this.d.night;
        UiTheme.glass(canvas, this.p, new RectF(1.0f, 1.0f, 591.0f, 327.0f), 28.0f, z, true);
        UiTheme.text(canvas, this.tp, "免责声明", 34.0f, 48.0f, 24.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "仅限停车时使用，驾驶过程中请勿使用", 34.0f, 86.0f, 20.0f, UiTheme.warn(z), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "仅供个人体验，请勿商用。车况请以仪表为准。", 34.0f, 124.0f, 16.0f, UiTheme.ink(z), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "若出现问题，请停用本软件。", 34.0f, 152.0f, 16.0f, UiTheme.ink(z), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "车辆模型来源公开网络，如有侵权，请联系删除", 34.0f, 180.0f, 16.0f, UiTheme.ink(z), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.divider(canvas, this.p, 34.0f, 558.0f, 200.0f, UiTheme.divider(z));
        UiTheme.text(canvas, this.tp, "仅读取已授权车况，不控制车辆。", 34.0f, 224.0f, 15.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, this.tp, "同意后将联网获取公告并上报部分使用日志，诊断日志需另行确认。", 34.0f, 246.0f, 14.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
        drawPrimaryButton(canvas, Desk.AGREE, "我同意", true, z);
        canvas.restore();
    }

    private void drawAnnouncementLayer(Canvas canvas, int i, int i2) {
        Announcements announcements;
        Notice notice;
        int i3;
        if (this.d.reports == null || (notice = (announcements = this.d.reports.notices).active) == null) {
            return;
        }
        float fScale = announcements.scale(i, i2, this.viewer);
        float pVar = announcements.top(i, i2, this.viewer);
        float fHeight = announcements.height();
        canvas.save();
        canvas.translate((i * 0.5f) - (264.0f * fScale), pVar);
        canvas.scale(fScale, fScale);
        boolean z = this.d.night;
        UiTheme.glass(canvas, this.p, new RectF(0.0f, 0.0f, 528.0f, fHeight), 26.0f, z, true);
        Objects.requireNonNull(notice);
        int iAccent = UiTheme.accent(z);
        Paint paint = this.tp;
        Objects.requireNonNull(notice);
        UiTheme.text(canvas, paint, truncate("", 420.0f, 22.0f, UiTheme.medium()), 28.0f, 44.0f, 22.0f, iAccent, UiTheme.medium(), Paint.Align.LEFT);
        Objects.requireNonNull(notice);
        RectF rectF = Announcements.CLOSE;
        UiTheme.card(canvas, this.p, new RectF(rectF.left + 8.0f, rectF.top + 8.0f, rectF.right - 8.0f, rectF.bottom - 8.0f), 18.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.reset(this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.0f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setColor(UiTheme.muted(z));
        float fCenterX = rectF.centerX();
        float fCenterY = rectF.centerY();
        float f = fCenterX - 6.0f;
        float f2 = fCenterY - 6.0f;
        float f3 = fCenterX + 6.0f;
        float f4 = 6.0f + fCenterY;
        canvas.drawLine(f, f2, f3, f4, this.p);
        canvas.drawLine(f3, f4, f, f2, this.p);
        if (announcements.image != null) {
            Bitmap bitmap = announcements.image;
            RectF rectF2 = Announcements.IMAGE;
            float fMin = Math.min(rectF2.width() / bitmap.getWidth(), rectF2.height() / bitmap.getHeight());
            float width = bitmap.getWidth() * fMin * 0.5f;
            float height = bitmap.getHeight() * fMin * 0.5f;
            RectF rectF3 = new RectF(rectF2.centerX() - width, rectF2.centerY() - height, rectF2.centerX() + width, rectF2.centerY() + height);
            UiTheme.reset(this.p);
            this.p.setFilterBitmap(true);
            canvas.drawBitmap(bitmap, (Rect) null, rectF3, this.p);
            i3 = 286;
        } else {
            i3 = 76;
        }
        TextPaint textPaint = new TextPaint(MODE_SETTINGS);
        textPaint.setColor(UiTheme.ink(z));
        textPaint.setTextSize(17.0f);
        Objects.requireNonNull(notice);
        Objects.requireNonNull(notice);
        StaticLayout staticLayoutBuild = StaticLayout.Builder.obtain("", MODE_HOME, "".length(), textPaint, 472).setLineSpacing(4.0f, 1.0f).setIncludePad(false).build();
        int i4 = ((int) fHeight) - (notice.label == null ? 24 : 90);
        int iMax = Math.max(MODE_SETTINGS, i4 - i3);
        announcements.maxScroll = Math.max(0.0f, staticLayoutBuild.getHeight() - iMax);
        announcements.scroll = Math.min(announcements.scroll, announcements.maxScroll);
        canvas.save();
        float f5 = i3;
        canvas.clipRect(28.0f, f5, 500.0f, i4);
        canvas.translate(28.0f, f5 - announcements.scroll);
        staticLayoutBuild.draw(canvas);
        canvas.restore();
        if (announcements.maxScroll > 0.0f) {
            float fMax = Math.max(16.0f, (iMax * iMax) / Math.max(1.0f, staticLayoutBuild.getHeight()));
            float f6 = f5 + (((iMax - fMax) * announcements.scroll) / announcements.maxScroll);
            UiTheme.card(canvas, this.p, new RectF(509.0f, f6, 512.0f, fMax + f6), 1.5f, UiTheme.muted(z), MODE_HOME);
        }
        if (notice.label != null) {
            drawPrimaryButton(canvas, new RectF(28.0f, fHeight - 74.0f, 500.0f, fHeight - 22.0f), truncate(notice.label, 360.0f, 17.0f, UiTheme.medium()), true, z);
        }
        canvas.restore();
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:9:0x006a. Please report as an issue. */
    private void drawReportCard(Canvas canvas, float f) {
        String str;
        String str2;
        String str3;
        String str4;
        RectF rectFModal = HudLayout.modal(f, 476.0f);
        canvas.save();
        canvas.translate(rectFModal.left, rectFModal.top);
        boolean z = this.d.night;
        UiTheme.glass(canvas, this.p, new RectF(0.0f, 0.0f, 444.0f, 476.0f), 26.0f, z, true);
        drawCloseIcon(canvas, 388.0f, 44.0f, 18.0f, z);
        Reports reports = this.d.reports;
        if (this.d.diagnostics && Reports.awaitingUpload(reports.page)) {
            drawUploadPage(canvas, reports, z, 476.0f);
            canvas.restore();
            return;
        }
        boolean zSplitReport = Desk.splitReport(reports.page);
        boolean z2 = !this.d.diagnostics;
        String str5 = "知道了";
        String str6 = "";
        switch (AnonymousClass1.$SwitchMap$com$vino$car3dwall$Reports$Page[reports.page.ordinal()]) {
            case MODE_SETTINGS /* 1 */:
                str = "正在检查更新…";
                str2 = "";
                str3 = str2;
                str4 = "返回";
                break;
            case MODE_TYRES /* 2 */:
                str2 = "小迪桌面  " + reports.detail;
                str = "已是最新版本";
                str3 = "";
                str4 = "返回";
                break;
            case MODE_NOTICE /* 3 */:
                str5 = "前往下载";
                str2 = "可用版本  v" + reports.detail;
                str = "发现新版本";
                str4 = str5;
                str3 = str6;
                break;
            case MODE_ANNOUNCEMENT /* 4 */:
                str = reports.detail.isEmpty() ? "暂时无法检查更新" : reports.detail;
                str4 = "重试";
                str2 = "";
                str3 = str2;
                break;
            case MODE_REPORT /* 5 */:
                str = reports.detail.isEmpty() ? "上传失败，请稍后重试" : reports.detail;
                str4 = "重试";
                str2 = "";
                str3 = str2;
                break;
            case MODE_DIAGNOSTICS /* 6 */:
                str = reports.detail.isEmpty() ? "无法打开下载页面" : reports.detail;
                str4 = "知道了";
                str2 = "";
                str3 = str2;
                break;
            case MODE_PAINT /* 7 */:
                str6 = reports.detail;
                str = "上传成功";
                str2 = "诊断编号";
                z2 = MODE_HOME;
                str4 = str5;
                str3 = str6;
                break;
            case MODE_PLATE /* 8 */:
                str = "正在整理日志…";
                str2 = "";
                str3 = str2;
                str4 = "返回";
                break;
            case MODE_HIDDEN /* 9 */:
                str = "正在上传…";
                str2 = "";
                str3 = str2;
                str4 = "返回";
                break;
            default:
                str = "请稍候";
                str2 = "";
                str3 = str2;
                str4 = "返回";
                break;
        }
        if (z2) {
            UiTheme.centered(canvas, this.tp, str, 222.0f, 108.0f, 23.0f, UiTheme.ink(z), UiTheme.medium());
            if (!str2.isEmpty()) {
                UiTheme.centered(canvas, this.tp, str2, 222.0f, 148.0f, 17.0f, UiTheme.accent(z), UiTheme.regular());
            }
            UiTheme.centered(canvas, this.tp, "当前版本  v0.1.6", 222.0f, 184.0f, 15.0f, UiTheme.muted(z), UiTheme.regular());
            RectF rectF = new RectF(65.0f, 213.0f, 379.0f, 259.0f);
            UiTheme.card(canvas, this.p, rectF, 14.0f, UiTheme.track(z), UiTheme.cardStroke(z));
            UiTheme.centered(canvas, this.tp, "项目主页：byd-mycar", rectF.centerX(), rectF.centerY(), 15.0f, UiTheme.accent(z), UiTheme.medium());
            UiTheme.divider(canvas, this.p, 28.0f, 416.0f, 276.0f, UiTheme.divider(z));
            UiTheme.centered(canvas, this.tp, "车辆模型来源公开网络，如有侵权，请联系删除。", 222.0f, 318.0f, 14.5f, UiTheme.muted(z), UiTheme.regular());
        } else {
            UiTheme.centered(canvas, this.tp, str, 222.0f, 164.0f, 24.0f, UiTheme.ink(z), UiTheme.medium());
            if (!str2.isEmpty()) {
                UiTheme.centered(canvas, this.tp, str2, 222.0f, 216.0f, 16.0f, UiTheme.muted(z), UiTheme.regular());
            }
            if (!str3.isEmpty()) {
                UiTheme.centered(canvas, this.tp, str3, 222.0f, 268.0f, "SENT".equals(reports.page.name()) ? 26.0f : 17.0f, UiTheme.accent(z), "SENT".equals(reports.page.name()) ? UiTheme.medium() : UiTheme.regular());
            }
        }
        if (zSplitReport) {
            UiTheme.card(canvas, this.p, Desk.UPLOAD_CANCEL, 16.0f, UiTheme.track(z), MODE_HOME);
            UiTheme.centered(canvas, this.tp, "取消", Desk.UPLOAD_CANCEL.centerX(), Desk.UPLOAD_CANCEL.centerY(), 17.0f, UiTheme.ink(z), UiTheme.medium());
            drawPrimaryButton(canvas, Desk.UPLOAD_SEND, str4, true, z);
        } else {
            drawPrimaryButton(canvas, Desk.REPORT_DONE, str4, true, z);
        }
        canvas.restore();
    }

    /* JADX INFO: renamed from: com.vino.car3dwall.Hud$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$vino$car3dwall$Reports$Page;

        static {
            int[] iArr = new int[Reports.Page.values().length];
            $SwitchMap$com$vino$car3dwall$Reports$Page = iArr;
            try {
                iArr[Reports.Page.CHECKING.ordinal()] = Hud.MODE_SETTINGS;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.LATEST.ordinal()] = Hud.MODE_TYRES;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.UPDATE.ordinal()] = Hud.MODE_NOTICE;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.CHECK_FAILED.ordinal()] = Hud.MODE_ANNOUNCEMENT;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.FAILED.ordinal()] = Hud.MODE_REPORT;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.OPEN_FAILED.ordinal()] = Hud.MODE_DIAGNOSTICS;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.SENT.ordinal()] = Hud.MODE_PAINT;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.PACKING.ordinal()] = Hud.MODE_PLATE;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$vino$car3dwall$Reports$Page[Reports.Page.UPLOADING.ordinal()] = Hud.MODE_HIDDEN;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    private void drawUploadPage(Canvas canvas, Reports reports, boolean z, float f) {
        Journal.Archive archivePreparedArchive = reports.preparedArchive();
        this.confirmation = reports.prompt();
        UiTheme.centered(canvas, this.tp, archivePreparedArchive == null ? "正在整理日志…" : "上传本机诊断日志？", 222.0f, 164.0f, 23.0f, UiTheme.ink(z), UiTheme.medium());
        if (archivePreparedArchive != null) {
            UiTheme.centered(canvas, this.tp, "包含设备、性能、授权状态及错误记录", 222.0f, 216.0f, 16.0f, UiTheme.muted(z), UiTheme.regular());
            int length = (archivePreparedArchive.gzip.length + 1023) / 1024;
            UiTheme.centered(canvas, this.tp, "最近两小时使用记录  ·  压缩后约 " + length + " KB", 222.0f, 260.0f, 15.0f, UiTheme.muted(z), UiTheme.regular());
        }
        UiTheme.card(canvas, this.p, Desk.UPLOAD_CANCEL, 16.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, "取消", Desk.UPLOAD_CANCEL.centerX(), Desk.UPLOAD_CANCEL.centerY(), 17.0f, UiTheme.ink(z), UiTheme.medium());
        RectF rectF = Desk.UPLOAD_SEND;
        UploadConfirmation uploadConfirmation = this.confirmation;
        drawPrimaryButton(canvas, rectF, uploadConfirmation != null ? "确认上传" : "准备中", uploadConfirmation != null, z);
    }

    private void drawDiagnosticsCard(Canvas canvas, float f) {
        RectF rectFModal = HudLayout.modal(f, 476.0f);
        canvas.save();
        canvas.translate(rectFModal.left, rectFModal.top);
        boolean z = this.d.night;
        UiTheme.glass(canvas, this.p, new RectF(0.0f, 0.0f, 444.0f, 476.0f), 26.0f, z, true);
        UiTheme.reset(this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.0f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setStrokeJoin(Paint.Join.ROUND);
        this.p.setColor(UiTheme.muted(z));
        canvas.drawLine(38.0f, 38.0f, 28.0f, 44.0f, this.p);
        canvas.drawLine(28.0f, 44.0f, 38.0f, 50.0f, this.p);
        UiTheme.text(canvas, this.tp, "车况诊断", 54.0f, 50.0f, 21.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        drawCloseIcon(canvas, 388.0f, 44.0f, 18.0f, z);
        CarState carState = this.d.state;
        String[] strArr = {"UiPlus 宿主", "只读授权", "车况订阅", "有效字段"};
        Objects.requireNonNull(carState);
        Objects.requireNonNull(carState);
        Objects.requireNonNull(carState);
        Objects.requireNonNull(carState);
        String[] strArr2 = {"", "", "", "0 / " + Readings.count()};
        UiTheme.card(canvas, this.p, new RectF(22.0f, 83.0f, 422.0f, 337.0f), 16.0f, UiTheme.track(z), MODE_HOME);
        for (int i = MODE_HOME; i < MODE_ANNOUNCEMENT; i += MODE_SETTINGS) {
            float f2 = (i * 62.0f) + 122.0f;
            UiTheme.text(canvas, this.tp, strArr[i], 40.0f, f2, 16.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
            UiTheme.text(canvas, this.tp, strArr2[i], 402.0f, f2, 16.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.RIGHT);
            if (i < MODE_NOTICE) {
                UiTheme.divider(canvas, this.p, 40.0f, 402.0f, f2 + 24.0f, UiTheme.divider(z));
            }
        }
        Objects.requireNonNull(carState);
        drawSecondaryRect(canvas, 24.0f, 394.0f, 186.0f, 55.0f, "重新检测", UiTheme.track(z), UiTheme.ink(z), z);
        drawPrimaryButton(canvas, new RectF(222.0f, 394.0f, 420.0f, 449.0f), "上传日志", true, z);
        canvas.restore();
    }

    private void drawSecondaryRect(Canvas canvas, float f, float f2, float f3, float f4, String str, int i, int i2, boolean z) {
        RectF rectF = new RectF(f, f2, f3 + f, f4 + f2);
        UiTheme.card(canvas, this.p, rectF, 15.0f, i, MODE_HOME);
        UiTheme.centered(canvas, this.tp, str, rectF.centerX(), rectF.centerY(), 15.5f, i2, UiTheme.medium());
    }

    private void drawCloseIcon(Canvas canvas, float f, float f2, float f3, boolean z) {
        UiTheme.reset(this.p);
        this.p.setColor(UiTheme.track(z));
        canvas.drawCircle(f, f2, f3, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(2.0f);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setColor(UiTheme.muted(z));
        float f4 = f3 * 0.34f;
        float f5 = f - f4;
        float f6 = f2 - f4;
        float f7 = f + f4;
        float f8 = f2 + f4;
        canvas.drawLine(f5, f6, f7, f8, this.p);
        canvas.drawLine(f7, f6, f5, f8, this.p);
    }

    private void drawPaintCard(Canvas canvas, float f) {
        RectF rectFModal = HudLayout.modal(f, 560.0f);
        canvas.save();
        canvas.translate(rectFModal.left, rectFModal.top);
        boolean z = this.d.night;
        Paints.Editor editor = this.d.editor;
        UiTheme.glass(canvas, this.p, new RectF(0.0f, 0.0f, 444.0f, 560.0f), 26.0f, z, true);
        UiTheme.text(canvas, this.tp, "自定义车漆", 28.0f, 48.0f, 22.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        drawCloseIcon(canvas, 388.0f, 44.0f, 18.0f, z);
        UiTheme.card(canvas, this.p, new RectF(197.0f, 22.0f, 353.0f, 66.0f), 14.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.card(canvas, this.p, new RectF(editor.night ? 275.0f : 200.0f, 25.0f, editor.night ? 350.0f : 275.0f, 63.0f), 12.0f, UiTheme.selected(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, "白天", 237.0f, 45.0f, 15.0f, editor.night ? UiTheme.muted(z) : UiTheme.accent(z), UiTheme.medium());
        UiTheme.centered(canvas, this.tp, "夜间", 313.0f, 45.0f, 15.0f, editor.night ? UiTheme.accent(z) : UiTheme.muted(z), UiTheme.medium());
        UiTheme.card(canvas, this.p, new RectF(28.0f, 78.0f, 416.0f, 126.0f), 15.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.card(canvas, this.p, editor.material ? new RectF(222.0f, 81.0f, 413.0f, 123.0f) : new RectF(31.0f, 81.0f, 222.0f, 123.0f), 12.0f, UiTheme.selected(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, "颜色", 126.0f, 103.0f, 17.0f, editor.material ? UiTheme.muted(z) : UiTheme.accent(z), UiTheme.medium());
        UiTheme.centered(canvas, this.tp, "材质", 318.0f, 103.0f, 17.0f, editor.material ? UiTheme.accent(z) : UiTheme.muted(z), UiTheme.medium());
        if (editor.material) {
            drawMaterialEditor(canvas, editor, z);
        } else {
            drawColorEditor(canvas, editor, z);
        }
        UiTheme.card(canvas, this.p, Desk.PAINT_CANCEL, 16.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, "取消", Desk.PAINT_CANCEL.centerX(), Desk.PAINT_CANCEL.centerY(), 16.5f, UiTheme.ink(z), UiTheme.medium());
        drawPrimaryButton(canvas, Desk.PAINT_SAVE, "保存车漆", true, z);
        canvas.restore();
    }

    private void drawMaterialEditor(Canvas canvas, Paints.Editor editor, boolean z) {
        Canvas canvas2;
        PaintMaterial paintMaterial = this.d.paint.material;
        for (int i = MODE_HOME; i < PaintMaterial.PRESETS.length; i += MODE_SETTINGS) {
            PaintMaterial.Preset preset = PaintMaterial.PRESETS[i];
            boolean zMatches = paintMaterial.matches(preset);
            float fPresetCenter = Paints.Editor.presetCenter(i);
            float fPresetWidth = Paints.Editor.presetWidth() * 0.5f;
            UiTheme.card(canvas, this.p, new RectF((fPresetCenter - fPresetWidth) + 2.0f, 140.0f, (fPresetWidth + fPresetCenter) - 2.0f, 186.0f), 13.0f, zMatches ? UiTheme.accent(z) : UiTheme.track(z), MODE_HOME);
            UiTheme.centered(canvas, this.tp, preset.name, fPresetCenter, 163.0f, 16.0f, zMatches ? UiTheme.accentInk(z) : UiTheme.ink(z), UiTheme.medium());
        }
        for (int i2 = MODE_HOME; i2 < PaintMaterial.CONTROLS.length; i2 += MODE_SETTINGS) {
            PaintMaterial.Control control = PaintMaterial.CONTROLS[i2];
            int iSliderY = Paints.Editor.sliderY(i2);
            int iValue = paintMaterial.value(control);
            float f = iSliderY;
            float f2 = f - 30.0f;
            UiTheme.text(canvas, this.tp, control.label, 28.0f, f2, 16.0f, UiTheme.ink(z), UiTheme.regular(), Paint.Align.LEFT);
            UiTheme.text(canvas, this.tp, iValue == 100 ? "1.00" : String.format(Locale.ROOT, "0.%02d", Integer.valueOf(iValue)), 416.0f, f2, 16.0f, UiTheme.accent(z), UiTheme.medium(), Paint.Align.RIGHT);
            float f3 = f + 4.0f;
            UiTheme.text(canvas, this.tp, control.low, 28.0f, f3, 14.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.LEFT);
            UiTheme.text(canvas, this.tp, control.high, 416.0f, f3, 14.0f, UiTheme.muted(z), UiTheme.regular(), Paint.Align.RIGHT);
            float f4 = f - 3.0f;
            float f5 = f + 3.0f;
            UiTheme.card(canvas, this.p, new RectF(84.0f, f4, 360.0f, f5), 3.0f, UiTheme.track(z), MODE_HOME);
            float fFraction = (paintMaterial.fraction(control) * 276.0f) + 84.0f;
            if (fFraction > 84.0f) {
                canvas2 = canvas;
                UiTheme.card(canvas2, this.p, new RectF(84.0f, f4, fFraction, f5), 3.0f, UiTheme.accent(z), MODE_HOME);
            } else {
                canvas2 = canvas;
            }
            UiTheme.reset(this.p);
            this.p.setColor(UiTheme.accent(z));
            canvas2.drawCircle(fFraction, f, 11.0f, this.p);
            this.p.setColor(UiTheme.cardElevated(z));
            canvas2.drawCircle(fFraction, f, 6.0f, this.p);
        }
        RectF rectF = new RectF(28.0f, 426.0f, 240.0f, 475.0f);
        UiTheme.card(canvas, this.p, rectF, 14.0f, editor.comparing ? UiTheme.accent(z) : UiTheme.track(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, editor.comparing ? "松开恢复草稿" : "按住对比默认材质", rectF.centerX(), rectF.centerY(), 15.0f, editor.comparing ? UiTheme.accentInk(z) : UiTheme.accent(z), UiTheme.medium());
        RectF rectF2 = new RectF(250.0f, 426.0f, 416.0f, 475.0f);
        UiTheme.card(canvas, this.p, rectF2, 14.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, "重置材质", rectF2.centerX(), rectF2.centerY(), 15.0f, UiTheme.ink(z), UiTheme.medium());
    }

    private void drawColorEditor(Canvas canvas, Paints.Editor editor, boolean z) {
        float[] fArr = editor.hsv;
        int i = MODE_HOME;
        int iHSVToColor = Color.HSVToColor(new float[]{fArr[MODE_HOME], 1.0f, 1.0f});
        UiTheme.reset(this.p);
        this.p.setShader(new LinearGradient(28.0f, 0.0f, 416.0f, 0.0f, -1, iHSVToColor, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(new RectF(28.0f, 140.0f, 416.0f, 242.0f), 13.0f, 13.0f, this.p);
        this.p.setShader(new LinearGradient(0.0f, 140.0f, 0.0f, 242.0f, MODE_HOME, -16777216, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(new RectF(28.0f, 140.0f, 416.0f, 242.0f), 13.0f, 13.0f, this.p);
        this.p.setShader(new LinearGradient(28.0f, 0.0f, 416.0f, 0.0f, HUES, (float[]) null, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(new RectF(28.0f, 264.0f, 416.0f, 292.0f), 14.0f, 14.0f, this.p);
        this.p.setShader(null);
        float f = (fArr[MODE_SETTINGS] * 388.0f) + 28.0f;
        float f2 = 242.0f - (fArr[MODE_TYRES] * 102.0f);
        float f3 = ((fArr[MODE_HOME] * 388.0f) / 360.0f) + 28.0f;
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(5.0f);
        this.p.setColor(-1509949440);
        canvas.drawCircle(f, f2, 8.0f, this.p);
        canvas.drawCircle(f3, 278.0f, 12.0f, this.p);
        this.p.setColor(-1);
        this.p.setStrokeWidth(2.5f);
        canvas.drawCircle(f, f2, 8.0f, this.p);
        canvas.drawCircle(f3, 278.0f, 12.0f, this.p);
        this.p.setStyle(Paint.Style.FILL);
        UiTheme.centered(canvas, this.tp, "#", 39.0f, 335.0f, 22.0f, UiTheme.muted(z), UiTheme.medium());
        String strHex = editor.hex();
        int i2 = MODE_HOME;
        while (i2 < MODE_DIAGNOSTICS) {
            boolean z2 = i2 == editor.cursor ? MODE_SETTINGS : MODE_HOME;
            float f4 = i2 * 44.0f;
            RectF rectF = new RectF(58.0f + f4, 314.0f, f4 + 98.0f, 356.0f);
            UiTheme.card(canvas, this.p, rectF, 11.0f, z2 ? UiTheme.accent(z) : UiTheme.track(z), MODE_HOME);
            Paint paint = this.tp;
            int i3 = i2 + MODE_SETTINGS;
            UiTheme.centered(canvas, paint, strHex.substring(i2, i3), rectF.centerX(), rectF.centerY(), 20.0f, z2 ? UiTheme.accentInk(z) : UiTheme.ink(z), UiTheme.medium());
            i2 = i3;
        }
        RectF rectF2 = new RectF(333.0f, 314.0f, 416.0f, 356.0f);
        UiTheme.reset(this.p);
        this.p.setColor(editor.preview.rgb | (-16777216));
        canvas.drawRoundRect(rectF2, 12.0f, 12.0f, this.p);
        UiTheme.outline(canvas, this.p, rectF2, 12.0f, z ? 1728053247 : 855638016, 1.0f);
        while (i < 16) {
            float f5 = (i % MODE_PLATE) * 49.0f;
            float f6 = (i / MODE_PLATE) * 53.0f;
            RectF rectF3 = new RectF(f5 + 28.0f, 370.0f + f6, f5 + 70.0f, f6 + 416.0f);
            UiTheme.card(canvas, this.p, rectF3, 12.0f, UiTheme.track(z), MODE_HOME);
            Paint paint2 = this.tp;
            int i4 = i + MODE_SETTINGS;
            UiTheme.centered(canvas, paint2, HEX.substring(i, i4), rectF3.centerX(), rectF3.centerY(), 18.0f, UiTheme.ink(z), UiTheme.medium());
            i = i4;
        }
    }

    private void drawPlateCard(Canvas canvas, float f) {
        RectF rectFModal = HudLayout.modal(f, 560.0f);
        canvas.save();
        canvas.translate(rectFModal.left, rectFModal.top);
        boolean z = this.d.night;
        UiTheme.glass(canvas, this.p, new RectF(0.0f, 0.0f, 444.0f, 560.0f), 26.0f, z, true);
        UiTheme.text(canvas, this.tp, "编辑车牌", 28.0f, 48.0f, 22.0f, UiTheme.ink(z), UiTheme.medium(), Paint.Align.LEFT);
        drawCloseIcon(canvas, 388.0f, 44.0f, 18.0f, z);
        String str = this.d.draft == null ? "        " : this.d.draft;
        int i = MODE_HOME;
        while (true) {
            if (i >= MODE_PLATE) {
                break;
            }
            float f2 = i * 49.0f;
            RectF rectF = new RectF(27.0f + f2, 99.0f, f2 + 72.0f, 151.0f);
            boolean z2 = i != this.d.cursor ? MODE_HOME : true;
            UiTheme.card(canvas, this.p, rectF, 10.0f, z2 ? UiTheme.accent(z) : UiTheme.track(z), MODE_HOME);
            if (i < str.length()) {
                UiTheme.centered(canvas, this.tp, str.substring(i, i + MODE_SETTINGS), rectF.centerX(), rectF.centerY(), 22.0f, z2 ? UiTheme.accentInk(z) : UiTheme.ink(z), UiTheme.medium());
            }
            i += MODE_SETTINGS;
        }
        String strKeys = this.d.keys();
        int i2 = MODE_HOME;
        while (i2 < strKeys.length()) {
            float f3 = ((i2 % MODE_PAINT) * 57.0f) + 24.0f;
            float f4 = ((i2 / MODE_PAINT) * 54.0f) + 185.0f;
            float f5 = 47.0f + f4;
            if (f5 > 470.0f) {
                break;
            }
            RectF rectF2 = new RectF(f3, f4, 51.0f + f3, f5);
            UiTheme.card(canvas, this.p, rectF2, 10.0f, UiTheme.card(z), UiTheme.cardStroke(z));
            Paint paint = this.tp;
            int i3 = i2 + MODE_SETTINGS;
            UiTheme.centered(canvas, paint, strKeys.substring(i2, i3), rectF2.centerX(), rectF2.centerY(), 19.0f, UiTheme.ink(z), UiTheme.medium());
            i2 = i3;
        }
        RectF rectF3 = Desk.PLATE_CANCEL;
        UiTheme.card(canvas, this.p, rectF3, 16.0f, UiTheme.track(z), MODE_HOME);
        UiTheme.centered(canvas, this.tp, "取消", rectF3.centerX(), rectF3.centerY(), 17.0f, UiTheme.ink(z), UiTheme.medium());
        drawPrimaryButton(canvas, Desk.PLATE_SAVE, "完成", (this.d.draft == null || this.d.draft.indexOf(32) != -1) ? MODE_HOME : MODE_SETTINGS, z);
        canvas.restore();
    }

    private void drawTyreOverlays(int i, int i2) {
        int i3;
        if (!this.d.showTyreLabels || this.d.tyreLabelCount <= 0) {
            return;
        }
        float fScale = HudLayout.scale(i, i2);
        GLES30.glEnable(3042);
        GLES30.glBlendFunc(MODE_SETTINGS, 771);
        this.gl.use();
        for (int i4 = MODE_HOME; i4 < this.d.tyreLabelCount && i4 < MODE_ANNOUNCEMENT; i4 += MODE_SETTINGS) {
            if (this.d.tyreVisible[i4] && (i3 = this.d.tyreWheel[i4]) >= 0 && i3 <= MODE_NOTICE) {
                ensureTyreTexture(i4, tyreLabelText(i3), fScale);
                if (this.tyreTex[i4] != 0) {
                    int i5 = this.tyreW[i4];
                    int i6 = this.tyreH[i4];
                    float f = i5;
                    float f2 = this.d.tyreX[i4] - (0.5f * f);
                    float f3 = i6;
                    float f4 = this.d.tyreY[i4] - (f3 - (fScale * 6.0f));
                    float fMax = Math.max(6.0f, Math.min((i - i5) - 6.0f, f2));
                    float fMax2 = Math.max(6.0f, Math.min((i2 - i6) - 6.0f, f4));
                    GLES30.glBindTexture(3553, this.tyreTex[i4]);
                    float f5 = i;
                    float f6 = i2;
                    GLES30.glUniform4f(this.gl.u("rect"), fMax / f5, fMax2 / f6, f / f5, f3 / f6);
                    this.gl.scalar("opacity", 1.0f);
                    GLES30.glDrawArrays(MODE_REPORT, MODE_HOME, MODE_ANNOUNCEMENT);
                }
            }
        }
        GLES30.glDisable(3042);
    }

    private String tyreLabelText(int i) {
        String str;
        String[] strArr = {"左前", "右前", "左后", "右后"};
        CarState carState = this.d.state;
        if (carState.hasPressure(i)) {
            str = String.format(Locale.US, "%.1f bar", Float.valueOf(carState.pressure[i]));
            if (carState.hasTemperature(i)) {
                str = str + String.format(Locale.US, " · %.0f°C", Float.valueOf(carState.temperature[i]));
            }
        } else if (carState.hasTemperature(i)) {
            str = String.format(Locale.US, "%.0f°C", Float.valueOf(carState.temperature[i]));
        } else {
            str = "暂无胎压";
        }
        return strArr[i] + "  " + str;
    }

    private void ensureTyreTexture(int i, String str, float f) {
        String strTruncate = str;
        String str2 = strTruncate + "|" + Math.round(100.0f * f) + "|" + (this.d.night ? 1 : 0);
        if (!str2.equals(this.tyreCache[i]) || this.tyreTex[i] == 0) {
            boolean z = this.d.night;
            float f2 = f * 14.5f;
            TextPaint textPaint = new TextPaint(MODE_SETTINGS);
            textPaint.setTypeface(UiTheme.medium());
            textPaint.setTextSize(f2);
            float f3 = f * 34.0f;
            float f4 = 12.0f * f;
            float f5 = 260.0f * f;
            if (textPaint.measureText(strTruncate) > f5) {
                strTruncate = truncate(strTruncate, f5, f2, UiTheme.medium());
            }
            String str3 = strTruncate;
            int iCeil = (int) Math.ceil(Math.max(126.0f * f, textPaint.measureText(str3) + (f4 * 2.0f)));
            int iCeil2 = (int) Math.ceil((24.0f * f) + f3);
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iCeil, iCeil2, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            Paint paint = new Paint(MODE_SETTINGS);
            float f6 = iCeil;
            float f7 = f3 * 0.5f;
            UiTheme.card(canvas, paint, new RectF(0.0f, 0.0f, f6, f3), f7, UiTheme.cardElevated(z), UiTheme.cardStroke(z));
            float f8 = f6 * 0.5f;
            UiTheme.centered(canvas, paint, str3, f8, f7, f2, UiTheme.ink(z), UiTheme.medium());
            UiTheme.reset(paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1.5f, 1.8f * f));
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setColor(blendAlpha(UiTheme.accent(z), 204));
            float f9 = iCeil2 - (6.0f * f);
            float f10 = 4.0f * f;
            canvas.drawLine(f8, f3, f8, f9 - f10, paint);
            UiTheme.reset(paint);
            paint.setColor(UiTheme.accent(z));
            canvas.drawCircle(f8, f9, f10, paint);
            paint.setColor(UiTheme.cardElevated(z));
            canvas.drawCircle(f8, f9, 1.6f * f, paint);
            int i2 = this.tyreTex[i];
            if (i2 != 0) {
                GLES30.glDeleteTextures(MODE_SETTINGS, new int[]{i2}, MODE_HOME);
            }
            this.tyreTex[i] = GL.bitmap(bitmapCreateBitmap, false, false);
            this.tyreW[i] = iCeil;
            this.tyreH[i] = iCeil2;
            this.tyreCache[i] = str2;
        }
    }

    private String truncate(String str, float f, float f2, Typeface typeface) {
        TextPaint textPaint = new TextPaint(MODE_SETTINGS);
        textPaint.setTypeface(typeface);
        textPaint.setTextSize(f2);
        if (str == null) {
            str = "";
        }
        return TextUtils.ellipsize(str, textPaint, f, TextUtils.TruncateAt.END).toString();
    }

    private Bitmap thumb(int i, boolean z) {
        int i2 = (i * MODE_TYRES) + (z ? 1 : 0);
        Bitmap bitmap = this.thumbs[i2];
        if (bitmap != null) {
            return bitmap;
        }
        String strImage = Desk.image(i, z);
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            int i3 = MODE_SETTINGS;
            options.inJustDecodeBounds = true;
            InputStream inputStreamOpen = this.assets.open(strImage);
            try {
                BitmapFactory.decodeStream(inputStreamOpen, null, options);
                if (inputStreamOpen != null) {
                    inputStreamOpen.close();
                }
                while (true) {
                    if (options.outWidth / i3 <= 480 && options.outHeight / i3 <= 270) {
                        break;
                    }
                    i3 *= MODE_TYRES;
                }
                BitmapFactory.Options options2 = new BitmapFactory.Options();
                options2.inSampleSize = i3;
                InputStream inputStreamOpen2 = this.assets.open(strImage);
                try {
                    this.thumbs[i2] = BitmapFactory.decodeStream(inputStreamOpen2, null, options2);
                    if (inputStreamOpen2 != null) {
                        inputStreamOpen2.close();
                    }
                } catch (Throwable th) {
                    if (inputStreamOpen2 != null) {
                        try {
                            inputStreamOpen2.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (inputStreamOpen != null) {
                    try {
                        inputStreamOpen.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        } catch (IOException unused) {
            this.thumbs[i2] = null;
        }
        return this.thumbs[i2];
    }

    private void drawCenterCrop(Canvas canvas, Bitmap bitmap, RectF rectF) {
        if (bitmap == null) {
            return;
        }
        float fMax = Math.max(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        float fWidth = rectF.width() / fMax;
        float fHeight = rectF.height() / fMax;
        float width = (bitmap.getWidth() - fWidth) * 0.5f;
        float height = (bitmap.getHeight() - fHeight) * 0.5f;
        Rect rect = new Rect((int) width, (int) height, (int) (width + fWidth), (int) (height + fHeight));
        UiTheme.reset(this.p);
        this.p.setFilterBitmap(true);
        canvas.drawBitmap(bitmap, rect, rectF, this.p);
    }
}
