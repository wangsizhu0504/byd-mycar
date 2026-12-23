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

/**
 * Modern Canvas HUD for 小迪桌面.
 *
 * <p>Semantic restoration of the shipped Hud class with a redesigned home,
 * wallpaper/settings drawer, widget controls and power settings. The entire
 * overlay is rendered into one cached ARGB layer and uploaded only when the
 * Desk revision or viewport changes.
 */
final class Hud {
    private static final int MODE_HOME = 0;
    private static final int MODE_SETTINGS = 1;
    private static final int MODE_TYRES = 2;
    private static final int MODE_NOTICE = 3;
    private static final int MODE_ANNOUNCEMENT = 4;
    private static final int MODE_REPORT = 5;
    private static final int MODE_DIAGNOSTICS = 6;
    private static final int MODE_PAINT = 7;
    private static final int MODE_PLATE = 8;
    private static final int MODE_HIDDEN = 9;
    private static final int[] HUES = {-65536, -256, -16711936, -16711681, -16776961, -65281, -65536};
    private static final String HEX = "0123456789ABCDEF";

    private final AssetManager assets;
    private final Desk d;
    private final GL.Program gl;
    private final int tex;
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint tp = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Bitmap[] thumbs = new Bitmap[6];
    private final Bitmap[] platePreviews = new Bitmap[6];
    private final int[] tyreTex = new int[4];
    private final int[] tyreW = new int[4];
    private final int[] tyreH = new int[4];
    private final String[] tyreCache = new String[4];
    private Bitmap layer;
    private Canvas c;
    private int viewW;
    private int viewH;
    private int mode = -1;
    private int revision = -1;
    private boolean viewer;
    private long lastFrameMs;
    private long lastFpsUpdateMs;
    private float measuredFps = 60f;
    private int displayFps = 60;
    private int lastRenderedFps = -1;
    private Notice reported;
    private UploadConfirmation confirmation;
    VehicleEntry loading;

    Hud(AssetManager assetManager, Desk desk) throws IOException {
        assets = assetManager;
        d = desk;
        gl = new GL.Program(assetManager, "hud", "hud");
        tex = GL.texture(false);
    }

    void close() {
        gl.close();
        GLES30.glDeleteTextures(1, new int[]{tex}, 0);
        if (layer != null) {
            layer.recycle();
            layer = null;
        }
        for (Bitmap bitmap : thumbs) {
            if (bitmap != null) bitmap.recycle();
        }
        for (Bitmap bitmap : platePreviews) {
            if (bitmap != null) bitmap.recycle();
        }
        for (int i = 0; i < tyreTex.length; i++) {
            if (tyreTex[i] != 0) {
                GLES30.glDeleteTextures(1, new int[]{tyreTex[i]}, 0);
                tyreTex[i] = 0;
            }
            tyreCache[i] = null;
        }
    }

    static Bitmap plate(AssetManager assetManager, String text) throws IOException {
        if (text.isEmpty()) {
            return Assets.image(assetManager.open("plate.png"));
        }
        Bitmap green = Assets.image(assetManager.open("green.png"));
        Bitmap letters = Assets.image(assetManager.open("letters.png"));
        Bitmap copy = green.copy(Bitmap.Config.ARGB_8888, true);
        green.recycle();
        Canvas canvas = new Canvas(copy);
        int[] slots = {38, 91, 183, 235, 287, 339, 391, 443};
        for (int i = 0; i < 8; i++) {
            int index = Desk.LETTERS.indexOf(text.charAt(i));
            if (index < 0) continue;
            int sx = (index % 8) * 128;
            int sy = (index / 8) * 200;
            int dx = slots[i] * 2;
            Paint bitmapPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
            canvas.drawBitmap(letters, new Rect(sx, sy, sx + 128, sy + 200),
                    new Rect(dx - 64, 40, dx + 64, 240), bitmapPaint);
        }
        letters.recycle();
        return copy;
    }

    void presented(long timeMs) {
        if (d.reports == null) return;
        Notice active = d.reports.notices.active;
        if (active != null && active != reported) {
            reported = active;
            d.reports.notices.presented(active);
        }
        if (confirmation != null && d.reveal > 0f) {
            confirmation.presented(timeMs);
        }
    }

    void draw(int width, int height, boolean viewerFlag, boolean labels) {
        synchronized (d) {
            long now = SystemClock.uptimeMillis();
            if (lastFrameMs > 0L) {
                long delta = now - lastFrameMs;
                if (delta > 0L && delta < 250L) {
                    float instant = 1000f / delta;
                    measuredFps = measuredFps * 0.9f + instant * 0.1f;
                    measuredFps = Math.max(1f, Math.min(120f, measuredFps));
                }
            }
            lastFrameMs = now;
            if (lastFpsUpdateMs == 0L) lastFpsUpdateMs = now;
            if (now - lastFpsUpdateMs >= 1000L) {
                displayFps = Math.max(1, Math.min(120, Math.round(measuredFps)));
                lastFpsUpdateMs = now;
            }
            int newMode = resolveMode(labels);
            Notice active = d.reports != null ? d.reports.notices.active : null;
            if (newMode != MODE_ANNOUNCEMENT && active != null) {
                // The mode resolver already selected announcement when active.
            }
            GLES30.glBindTexture(3553, tex);
            boolean fpsDirty = newMode == MODE_HOME && displayFps != lastRenderedFps;
            boolean redraw = mode != newMode || revision != d.revision || viewer != viewerFlag
                    || viewW != width || viewH != height || fpsDirty;
            if (redraw) {
                viewW = width;
                viewH = height;
                mode = newMode;
                revision = d.revision;
                viewer = viewerFlag;
                confirmation = null;
                if (!d.agreed) {
                    mode = MODE_NOTICE;
                }
                renderLayer(width, height, mode);
                if (mode == MODE_HOME) lastRenderedFps = displayFps;
                GLES30.glBindTexture(3553, tex);
                GLUtils.texImage2D(3553, 0, layer, 0);
            }
            float opacity = mode == MODE_SETTINGS ? Math.max(0f, Math.min(1f, d.reveal)) : 1f;
            if (opacity <= 0.001f) return;
            gl.use();
            GLES30.glEnable(3042);
            GLES30.glBlendFunc(1, 771);
            GLES30.glUniform4f(gl.u("rect"), 0f, 0f, 1f, 1f);
            gl.scalar("opacity", opacity);
            GLES30.glDrawArrays(5, 0, 4);
            GLES30.glDisable(3042);
            if (mode == MODE_HOME || mode == MODE_TYRES) {
                drawTyreOverlays(width, height);
            }
        }
    }

    private int resolveMode(boolean labels) {
        if (!d.agreed) return MODE_NOTICE;
        if (d.reports != null && d.reports.notices.active != null) return MODE_ANNOUNCEMENT;
        if (d.reports != null && d.reports.page != Reports.Page.NONE) return MODE_REPORT;
        if (d.diagnostics) return MODE_DIAGNOSTICS;
        if (d.editor != null) return MODE_PAINT;
        if (d.draft != null) return MODE_PLATE;
        if (d.open || d.reveal > 0.001f) return MODE_SETTINGS;
        if (labels) return MODE_TYRES;
        if (d.hudHidden) return MODE_HIDDEN;
        return MODE_HOME;
    }

    private void renderLayer(int width, int height, int currentMode) {
        if (layer == null || layer.getWidth() != width || layer.getHeight() != height) {
            if (layer != null) layer.recycle();
            layer = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
            c = null;
        }
        if (c == null) {
            c = new Canvas(layer);
        } else {
            c.setBitmap(layer);
        }
        c.setMatrix(null);
        layer.eraseColor(Color.TRANSPARENT);
        float scale = HudLayout.scale(width, height);
        float vw = HudLayout.vw(width, height);
        switch (currentMode) {
            case MODE_SETTINGS:
                c.scale(scale, scale);
                drawSettings(c, vw);
                break;
            case MODE_TYRES:
                c.scale(scale, scale);
                drawTyres(c, vw);
                break;
            case MODE_NOTICE:
                drawNoticeLayer(c, width, height);
                break;
            case MODE_ANNOUNCEMENT:
                drawAnnouncementLayer(c, width, height);
                break;
            case MODE_REPORT:
                c.scale(scale, scale);
                drawReportCard(c, vw);
                break;
            case MODE_DIAGNOSTICS:
                c.scale(scale, scale);
                drawDiagnosticsCard(c, vw);
                break;
            case MODE_PAINT:
                c.scale(scale, scale);
                drawPaintCard(c, vw);
                break;
            case MODE_PLATE:
                c.scale(scale, scale);
                drawPlateCard(c, vw);
                break;
            case MODE_HIDDEN:
                c.scale(scale, scale);
                drawRestorePill(c, vw);
                break;
            case MODE_HOME:
            default:
                c.scale(scale, scale);
                drawHome(c, vw);
                break;
        }
    }

    // ---------------------------------------------------------------------
    // Home / wallpaper canvas
    // ---------------------------------------------------------------------

    private void drawHome(Canvas canvas, float vw) {
        boolean night = d.night;
        drawTopTelemetry(canvas, vw, night);
        if (d.showClock || d.showDate) {
            Calendar cal = Calendar.getInstance();
            float top = d.showClock ? 188f : 150f;
            if (d.showClock) {
                String time = String.format(Locale.US, "%02d:%02d",
                        cal.get(Calendar.HOUR_OF_DAY), cal.get(Calendar.MINUTE));
                UiTheme.textNumeric(canvas, tp, time, 42f, top, UiTheme.TYPE_DISPLAY,
                        UiTheme.ink(night), UiTheme.display(), Paint.Align.LEFT);
            }
            if (d.showDate) {
                String period = cal.get(Calendar.HOUR_OF_DAY) < 12 ? "上午" : "下午";
                UiTheme.text(canvas, tp, weekDay(cal.get(Calendar.DAY_OF_WEEK)) + " · " + period,
                        46f, top + 36f, 19f, UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
                String date = String.format(Locale.CHINA, "%d月%d日", cal.get(Calendar.MONTH) + 1,
                        cal.get(Calendar.DAY_OF_MONTH));
                UiTheme.textNumeric(canvas, tp, date, 46f, top + 60f, 17f,
                        UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
                if (d.showClock) {
                    float lineY = top + 86f;
                    if (d.theme == 2) {
                        drawSnowIcon(canvas, 54f, lineY - 5f, 7f, UiTheme.accent(night));
                    } else {
                        drawSunIcon(canvas, 54f, lineY - 5f, 7f, d.theme == 1 ? UiTheme.warn(night) : UiTheme.accent(night));
                    }
                    UiTheme.text(canvas, tp, d.weatherTitle() + " · " + d.sceneStatusText(),
                            69f, lineY, UiTheme.TYPE_LABEL, UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
                }
            }
        }
        if (d.showWeather) {
            drawWeatherCard(canvas, vw, night);
        }
        if (d.showDock) {
            drawMiniCard(canvas, vw, night);
            drawDock(canvas, vw, night);
        } else {
            RectF fb = HudLayout.fallbackSettings(vw);
            UiTheme.card(canvas, p, fb, 18f, UiTheme.card(night), UiTheme.cardStroke(night));
            UiTheme.dockIcon(canvas, p, 3, fb.centerX(), fb.centerY(), 22f, UiTheme.accent(night));
        }
    }

    /** Immersive mode keeps a single bottom-center restore control visible. */
    private void drawRestorePill(Canvas canvas, float vw) {
        boolean night = d.night;
        RectF pill = HudLayout.restorePill(vw);
        UiTheme.card(canvas, p, pill, 19f, UiTheme.cardElevated(night), UiTheme.cardStroke(night));
        UiTheme.dockIcon(canvas, p, 5, pill.left + 25f, pill.centerY(), 16f, UiTheme.accent(night));
        UiTheme.text(canvas, tp, "显示桌面组件", pill.left + 43f, pill.centerY() + 5f, 14.5f,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
    }

    private String weekDay(int day) {
        String[] names = {"周日", "周一", "周二", "周三", "周四", "周五", "周六"};
        return names[Math.max(0, Math.min(6, day - 1))];
    }

    private void drawTopTelemetry(Canvas canvas, float vw, boolean night) {
        CarState state = d.state;
        int statusColor = state.online ? UiTheme.good(night)
                : (state.canRequest ? UiTheme.warn(night) : UiTheme.muted(night));
        if (d.showStatus) {
            String tag = state.online ? "只读" : (state.canRequest ? "待授权" : "离线");
            float tagW = state.online ? 58f : 72f;
            RectF tagRect = new RectF(40f, 24f, 40f + tagW, 49f);
            UiTheme.card(canvas, p, tagRect, 13f, UiTheme.track(night), 0);
            UiTheme.centered(canvas, tp, tag, tagRect.centerX(), tagRect.centerY(), UiTheme.TYPE_CAPTION,
                    statusColor, UiTheme.medium());
            String main = state.online ? "在线" : (state.canRequest ? "授权" : "离线");
            UiTheme.text(canvas, tp, main, 40f, 83f, 32f, statusColor, UiTheme.display(), Paint.Align.LEFT);
            String sub = state.online ? "车况 · " + state.count + " 项"
                    : (state.canRequest ? "等待只读授权" : "未连接车辆");
            UiTheme.text(canvas, tp, sub, 40f, 103f, UiTheme.TYPE_CAPTION,
                    UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        }

        int pCount = 0;
        float pSum = 0f;
        int tCount = 0;
        float tSum = 0f;
        for (int i = 0; i < 4; i++) {
            if (state.hasPressure(i)) { pSum += state.pressure[i]; pCount++; }
            if (state.hasTemperature(i)) { tSum += state.temperature[i]; tCount++; }
        }
        float pAvg = pCount > 0 ? pSum / pCount : 0f;
        float tAvg = tCount > 0 ? tSum / tCount : 0f;
        String[] fpsNames = {"自动", "30 帧", "60 帧"};
        String[] particleNames = {"低", "标准", "高"};
        int fpsMode = Math.max(0, Math.min(2, d.fpsMode));
        int snowQuality = Math.max(0, Math.min(2, d.snowQuality));
        String[] values = {
                pCount > 0 ? String.format(Locale.US, "%.1f bar", pAvg) : "--",
                tCount > 0 ? String.format(Locale.US, "%.0f°C", tAvg) : "--",
                displayFps + "fps",
                d.hd ? "高清" : "平衡"
        };
        String[] labels = {
                pCount > 0 ? "胎压 · " + pCount + " 轮" : "胎压 · 暂无",
                tCount > 0 ? "胎温 · " + tCount + " 轮" : "胎温 · 暂无",
                "实时帧率",
                fpsNames[fpsMode] + " · " + particleNames[snowQuality]
        };
        int[] colors = {
                pCount > 0 ? UiTheme.metric(night) : UiTheme.muted(night),
                tCount > 0 ? UiTheme.metric(night) : UiTheme.muted(night)
        };
        float[] bar = {
                pCount > 0 ? clamp((pAvg - 1.8f) / 1.4f, 0.15f, 1f) : 0f,
                tCount > 0 ? clamp(tAvg / 60f, 0.05f, 1f) : 0f
        };
        float start = d.showStatus ? 236f : 40f;
        float end = d.showWeather ? HudLayout.statusRect(vw).left - 16f : vw - HudLayout.MARGIN - 14f;
        float available = Math.max(420f, end - start);
        float tileW = Math.min(104f, Math.max(84f, available * 0.185f));
        float barW = Math.min(240f, Math.max(112f, (available - 2f * tileW - 42f) * 0.5f));
        float total = 2f * barW + 2f * tileW + 42f;
        float x0 = start + Math.max(0f, (available - total) * 0.5f);

        // Primary vehicle telemetry: green numeric + thin progress bar (reference range blocks).
        float x = x0;
        for (int i = 0; i < 2; i++) {
            if (i > 0) {
                UiTheme.reset(p);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(1f);
                p.setColor(UiTheme.divider(night));
                canvas.drawLine(x - 10f, 30f, x - 10f, 88f, p);
            }
            UiTheme.textNumeric(canvas, tp, values[i], x, 58f, UiTheme.TYPE_METRIC,
                    colors[i], UiTheme.display(), Paint.Align.LEFT);
            float trackW = barW - 18f;
            UiTheme.card(canvas, p, new RectF(x, 69f, x + trackW, 74f), 2.5f, UiTheme.track(night), 0);
            if (bar[i] > 0f) {
                UiTheme.card(canvas, p, new RectF(x, 69f, x + trackW * bar[i], 74f), 2.5f, colors[i], 0);
            }
            UiTheme.text(canvas, tp, labels[i], x, 94f, UiTheme.TYPE_MICRO,
                    UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
            x += barW + (i == 0 ? 12f : 20f);
        }

        // Secondary telemetry: translucent compact tiles (reference 7ms / 60fps tiles).
        for (int i = 2; i < 4; i++) {
            RectF tile = new RectF(x, 24f, x + tileW, 90f);
            UiTheme.card(canvas, p, tile, UiTheme.RADIUS_CONTROL, UiTheme.card(night), UiTheme.cardStroke(night));
            UiTheme.centeredNumeric(canvas, tp, values[i], tile.centerX(), tile.top + 24f,
                    19.5f, UiTheme.ink(night), UiTheme.display());
            UiTheme.centered(canvas, tp, labels[i], tile.centerX(), tile.top + 51f,
                    UiTheme.TYPE_MICRO, UiTheme.muted(night), UiTheme.regular());
            x += tileW + 10f;
        }
    }

    private float clamp(float value, float min, float max) {
        return Math.max(min, Math.min(max, value));
    }

    /** Bottom-left scene mini-player: preview, scene title, prev/next and day-night toggle. */
    private void drawMiniCard(Canvas canvas, float vw, boolean night) {
        RectF card = HudLayout.miniCard(vw);
        UiTheme.glass(canvas, p, card, UiTheme.RADIUS_CARD, night, false);
        RectF thumbRect = HudLayout.miniThumb(vw);
        canvas.save();
        Path clip = new Path();
        clip.addRoundRect(thumbRect, 16f, 16f, Path.Direction.CW);
        canvas.clipPath(clip);
        Bitmap bmp = thumb(d.theme, night);
        if (bmp != null) {
            drawCenterCrop(canvas, bmp, thumbRect);
        } else {
            UiTheme.reset(p);
            p.setColor(UiTheme.track(night));
            canvas.drawRect(thumbRect, p);
        }
        canvas.restore();
        UiTheme.outline(canvas, p, thumbRect, 16f, UiTheme.cardStroke(night), 1f);
        float tx = card.left + 118f;
        UiTheme.text(canvas, tp, "当前壁纸", tx, card.top + 28f, UiTheme.TYPE_MICRO,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, Desk.SCENES[d.theme], tx, card.top + 54f, 18f,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, (night ? "夜间" : "白天") + " · " + (d.hd ? "高清" : "平衡"),
                tx, card.top + 74f, UiTheme.TYPE_CAPTION, UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        drawMiniArrow(canvas, HudLayout.miniPrev(vw), false, night);
        drawMiniDayNight(canvas, HudLayout.miniCenter(vw), night);
        drawMiniArrow(canvas, HudLayout.miniNext(vw), true, night);
        RectF progress = new RectF(card.left + 10f, card.bottom - 10f, card.right - 12f, card.bottom - 7f);
        UiTheme.card(canvas, p, progress, 1.5f, UiTheme.track(night), 0);
        float fraction = (d.theme + 1f) / Desk.SCENES.length;
        UiTheme.card(canvas, p, new RectF(progress.left, progress.top,
                progress.left + progress.width() * fraction, progress.bottom), 1.5f, UiTheme.highlight(night), 0);
    }

    private void drawMiniArrow(Canvas canvas, RectF rect, boolean next, boolean night) {
        UiTheme.reset(p);
        p.setColor(UiTheme.track(night));
        canvas.drawCircle(rect.centerX(), rect.centerY(), rect.width() * 0.5f, p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(1.9f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(UiTheme.muted(night));
        float cx = rect.centerX();
        float cy = rect.centerY();
        float d = next ? 1f : -1f;
        canvas.drawLine(cx - 3f * d, cy - 5f, cx + 2f * d, cy, p);
        canvas.drawLine(cx + 2f * d, cy, cx - 3f * d, cy + 5f, p);
    }

    private void drawMiniDayNight(Canvas canvas, RectF rect, boolean night) {
        UiTheme.reset(p);
        p.setColor(UiTheme.accent(night));
        canvas.drawCircle(rect.centerX(), rect.centerY(), rect.width() * 0.5f, p);
        int iconColor = UiTheme.accentInk(night);
        if (night) {
            // Currently night: icon indicates switching to daytime (sun).
            drawSunIcon(canvas, rect.centerX(), rect.centerY(), 9f, iconColor);
        } else {
            // Currently day: draw a small crescent moon.
            UiTheme.reset(p);
            p.setColor(iconColor);
            canvas.drawCircle(rect.centerX(), rect.centerY(), 7f, p);
            p.setColor(UiTheme.accent(night));
            canvas.drawCircle(rect.centerX() + 3.5f, rect.centerY() - 2.5f, 6f, p);
        }
    }

    /** Top-right card: weather/scene only, with no signal, Bluetooth or tyre clutter. */
    private void drawWeatherCard(Canvas canvas, float vw, boolean night) {
        RectF rect = HudLayout.statusRect(vw);
        UiTheme.glass(canvas, p, rect, UiTheme.RADIUS_CARD, night, false);
        float iconX = rect.left + 38f;
        float iconY = rect.centerY() - 2f;
        if (d.theme == 2) {
            drawSnowIcon(canvas, iconX, iconY, 15f, UiTheme.accent(night));
        } else {
            drawSunIcon(canvas, iconX, iconY, 14f, d.theme == 1 ? UiTheme.warn(night) : UiTheme.accent(night));
        }
        UiTheme.text(canvas, tp, d.weatherTitle(), rect.left + 68f, rect.top + 39f, UiTheme.TYPE_TITLE,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, d.sceneStatusText(), rect.left + 68f, rect.top + 63f, UiTheme.TYPE_CAPTION,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
    }

    private void drawSunIcon(Canvas canvas, float cx, float cy, float radius, int color) {
        UiTheme.reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2.2f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setColor(color);
        canvas.drawCircle(cx, cy, radius * 0.55f, p);
        for (int i = 0; i < 8; i++) {
            double angle = i * Math.PI / 4.0;
            float c = (float) Math.cos(angle);
            float s = (float) Math.sin(angle);
            canvas.drawLine(cx + c * radius * 0.86f, cy + s * radius * 0.86f,
                    cx + c * radius * 1.22f, cy + s * radius * 1.22f, p);
        }
    }

    private void drawSnowIcon(Canvas canvas, float cx, float cy, float radius, int color) {
        UiTheme.reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2.2f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setColor(color);
        for (int i = 0; i < 3; i++) {
            double angle = i * Math.PI / 3.0;
            float dx = (float) Math.cos(angle) * radius;
            float dy = (float) Math.sin(angle) * radius;
            canvas.drawLine(cx - dx, cy - dy, cx + dx, cy + dy, p);
        }
        canvas.drawCircle(cx, cy, 2.2f, p);
    }

    private void drawDock(Canvas canvas, float vw, boolean night) {
        int count = d.dockOrder.length;
        RectF dock = HudLayout.dock(vw, count);
        UiTheme.glass(canvas, p, dock, UiTheme.RADIUS_DRAWER, night, false);
        for (int slot = 0; slot < count; slot++) {
            RectF item = HudLayout.dockItem(vw, count, slot);
            int id = d.dockOrder[slot];
            boolean active = id == 0;
            if (slot == count - 1) {
                UiTheme.reset(p);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(1f);
                p.setColor(UiTheme.divider(night));
                canvas.drawLine(item.left - 5f, dock.top + 16f, item.left - 5f, dock.bottom - 16f, p);
            }
            UiTheme.dockIcon(canvas, p, id, item.centerX(), item.top + 23f, 21f,
                    active ? UiTheme.ink(night) : UiTheme.muted(night));
            UiTheme.centered(canvas, tp, Desk.DOCK_NAMES[id], item.centerX(), item.bottom - 13f,
                    UiTheme.TYPE_CAPTION, active ? UiTheme.ink(night) : UiTheme.muted(night),
                    active ? UiTheme.medium() : UiTheme.regular());
        }
    }

    private void drawTyres(Canvas canvas, float vw) {
        boolean night = d.night;
        RectF card = new RectF(HudLayout.MARGIN, 196f, HudLayout.MARGIN + 352f, 330f);
        UiTheme.glass(canvas, p, card, UiTheme.RADIUS_CARD, night, false);
        UiTheme.text(canvas, tp, "胎压监测", card.left + 22f, card.top + 38f, UiTheme.TYPE_TITLE,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        String hint;
        if (!d.showTyreLabels) {
            hint = "胎压标注已关闭，可在“组件”中重新开启。";
        } else if (d.state.tyres) {
            hint = "胎压与胎温已直接标注在对应轮胎位置。";
        } else {
            hint = "等待读取胎压；数值将直接显示在轮胎上。";
        }
        UiTheme.text(canvas, tp, hint, card.left + 22f, card.top + 70f, 14.5f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "拖动车辆旋转可查看另一侧轮胎", card.left + 22f, card.top + 98f, 14f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
    }

    // ---------------------------------------------------------------------
    // Settings drawer
    // ---------------------------------------------------------------------

    private void drawSettings(Canvas canvas, float vw) {
        boolean night = d.night;
        UiTheme.reset(p);
        p.setColor(UiTheme.scrim(night));
        canvas.drawRect(0f, 0f, vw, HudLayout.BASE_H, p);
        RectF drawer = HudLayout.drawer(vw);
        UiTheme.glass(canvas, p, drawer, UiTheme.RADIUS_DRAWER, night, true);
        UiTheme.text(canvas, tp, "壁纸与桌面", drawer.left + 24f, drawer.top + 48f, 25f,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        RectF close = HudLayout.closeRect(vw);
        UiTheme.card(canvas, p, close, 20f, UiTheme.track(night), 0);
        UiTheme.reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setColor(UiTheme.muted(night));
        float cx = close.centerX();
        float cy = close.centerY();
        canvas.drawLine(cx - 6f, cy - 6f, cx + 6f, cy + 6f, p);
        canvas.drawLine(cx + 6f, cy - 6f, cx - 6f, cy + 6f, p);
        String[] tabs = {"场景", "外观", "组件", "系统"};
        for (int i = 0; i < tabs.length; i++) {
            RectF tab = HudLayout.tabRect(vw, i);
            boolean selected = d.tab == i;
            if (selected) {
                UiTheme.card(canvas, p, tab, 16f, UiTheme.selected(night), 0);
            }
            UiTheme.centered(canvas, tp, tabs[i], tab.centerX(), tab.centerY(), 15f,
                    selected ? UiTheme.accent(night) : UiTheme.muted(night), selected ? UiTheme.medium() : UiTheme.regular());
        }
        switch (d.tab) {
            case Desk.TAB_LOOK:
                drawLookTab(canvas, vw, night);
                break;
            case Desk.TAB_WIDGETS:
                drawWidgetsTab(canvas, vw, night);
                break;
            case Desk.TAB_SYSTEM:
                drawSystemTab(canvas, vw, night);
                break;
            case Desk.TAB_SCENE:
            default:
                drawSceneTab(canvas, vw, night);
                break;
        }
    }

    private void drawSceneTab(Canvas canvas, float vw, boolean night) {
        RectF c = HudLayout.content(vw);
        UiTheme.text(canvas, tp, "动态壁纸", c.left, c.top + 14f, 15f,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        for (int i = 0; i < Desk.SCENES.length; i++) {
            RectF card = HudLayout.wallpaperCard(vw, i);
            boolean selected = d.theme == i;
            UiTheme.glass(canvas, p, card, UiTheme.RADIUS_CARD - 2f, night, false);
            Bitmap bmp = thumb(i, night);
            RectF image = new RectF(card.left, card.top, card.right, card.top + 108f);
            canvas.save();
            Path clip = new Path();
            clip.addRoundRect(card, 20f, 20f, Path.Direction.CW);
            canvas.clipPath(clip);
            if (bmp != null) {
                drawCenterCrop(canvas, bmp, image);
            } else {
                UiTheme.reset(p);
                p.setColor(UiTheme.track(night));
                canvas.drawRect(image, p);
            }
            UiTheme.reset(p);
            p.setColor(night ? 0x66000000 : 0x33FFFFFF);
            canvas.drawRect(image, p);
            canvas.restore();
            UiTheme.card(canvas, p, card, 20f, 0, 0);
            UiTheme.centered(canvas, tp, Desk.SCENES[i], card.centerX(), card.bottom - 18f, 14.5f,
                    selected ? UiTheme.accent(night) : UiTheme.ink(night), UiTheme.medium());
            if (selected) {
                UiTheme.outline(canvas, p, card, 20f, UiTheme.accent(night), 2.4f);
                UiTheme.reset(p);
                p.setColor(UiTheme.accent(night));
                canvas.drawCircle(card.right - 17f, card.top + 17f, 11f, p);
                UiTheme.check(canvas, p, card.right - 17f, card.top + 17f, 11f, UiTheme.accentInk(night), 2f);
            } else {
                UiTheme.outline(canvas, p, card, 20f, UiTheme.cardStroke(night), 1f);
            }
        }
        UiTheme.text(canvas, tp, "昼夜模式", c.left, c.top + 220f, 15f,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(vw, 232f), Desk.MODES, d.mode, night);
        UiTheme.text(canvas, tp, "渲染画质", c.left, c.top + 310f, 15f,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(vw, 322f), new String[]{"高清", "平衡"},
                d.hd ? 0 : 1, night);
        UiTheme.text(canvas, tp, "平衡模式省电；高清模式启用超采样。", c.left, c.top + 406f, 13.5f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        RectF apply = HudLayout.applyWallpaper(vw);
        boolean available = d.choose != null;
        UiTheme.card(canvas, p, apply, 18f,
                available ? UiTheme.accent(night) : UiTheme.track(night), 0);
        UiTheme.centered(canvas, tp, available ? "设为动态壁纸" : "已作为动态壁纸运行",
                apply.centerX(), apply.centerY(), 17f,
                available ? UiTheme.accentInk(night) : UiTheme.muted(night), UiTheme.medium());
    }

    private void drawSegmented(Canvas canvas, RectF rect, String[] labels, int selected, boolean night) {
        UiTheme.card(canvas, p, rect, 15f, UiTheme.track(night), 0);
        float width = rect.width() / labels.length;
        if (selected >= 0 && selected < labels.length) {
            RectF sel = new RectF(rect.left + selected * width + 3f, rect.top + 3f,
                    rect.left + (selected + 1) * width - 3f, rect.bottom - 3f);
            UiTheme.card(canvas, p, sel, 12f, UiTheme.selected(night), 0);
        }
        for (int i = 0; i < labels.length; i++) {
            float cx = rect.left + (i + 0.5f) * width;
            UiTheme.centered(canvas, tp, labels[i], cx, rect.centerY(), 15f,
                    i == selected ? UiTheme.accent(night) : UiTheme.muted(night),
                    i == selected ? UiTheme.medium() : UiTheme.regular());
        }
    }

    private void drawLookTab(Canvas canvas, float vw, boolean night) {
        RectF c = HudLayout.content(vw);
        UiTheme.text(canvas, tp, "车漆 · " + d.paintName(), c.left, c.top + 18f, 17f,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        int count = d.paints.colors.length + (d.customAllowed() ? 1 : 0);
        for (int i = 0; i < count; i++) {
            RectF cell = HudLayout.swatchCell(vw, i);
            boolean customSlot = i == d.paints.colors.length;
            boolean selected = d.finish == i;
            float cx = cell.centerX();
            float cy = cell.centerY();
            if (customSlot && d.custom == null) {
                UiTheme.card(canvas, p, new RectF(cx - 20f, cy - 20f, cx + 20f, cy + 20f), 20f,
                        UiTheme.track(night), 0);
                UiTheme.reset(p);
                p.setColor(UiTheme.accent(night));
                p.setStrokeWidth(2.5f);
                p.setStrokeCap(Paint.Cap.ROUND);
                canvas.drawLine(cx - 8f, cy, cx + 8f, cy, p);
                canvas.drawLine(cx, cy - 8f, cx, cy + 8f, p);
            } else {
                int color = customSlot ? d.custom.rgb : d.paints.colors[i].rgb;
                if (selected) {
                    UiTheme.outline(canvas, p, new RectF(cx - 24f, cy - 24f, cx + 24f, cy + 24f), 24f,
                            UiTheme.accent(night), 2f);
                }
                UiTheme.reset(p);
                p.setColor(0xFF000000 | color);
                canvas.drawCircle(cx, cy, 19f, p);
                UiTheme.outline(canvas, p, new RectF(cx - 19f, cy - 19f, cx + 19f, cy + 19f), 19f,
                        night ? 0x33FFFFFF : 0x22000000, 1f);
                if (selected) {
                    UiTheme.check(canvas, p, cx, cy, 15f, Color.luminance(color) > 0.5f ? 0xFF0D1A28 : 0xFFFFFFFF, 2.2f);
                }
            }
        }
        if (d.customAllowed()) {
            RectF edit = HudLayout.customPaintButton(vw);
            drawSecondaryAction(canvas, edit, "自定义车漆", night);
        } else {
            UiTheme.centered(canvas, tp, "当前车型使用原厂固定色", c.centerX(), c.top + 210f, 14.5f,
                    UiTheme.muted(night), UiTheme.regular());
        }
        UiTheme.divider(canvas, p, c.left, c.right, c.top + 254f, UiTheme.divider(night));
        String plateText = d.plate == null || d.plate.isEmpty() ? "未设置 (DiLink)" : d.plate;
        UiTheme.text(canvas, tp, "车牌 · " + plateText, c.left, c.top + 280f, 17f,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        drawSecondaryAction(canvas, HudLayout.plateEditButton(vw), "更换车牌", night);
        drawSecondaryAction(canvas, HudLayout.plateClearButton(vw), "清除车牌", night);
        UiTheme.divider(canvas, p, c.left, c.right, c.top + 358f, UiTheme.divider(night));
        UiTheme.text(canvas, tp, "车型 · " + d.model.name, c.left, c.top + 388f, 16f,
                UiTheme.ink(night), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "当前方案 · " + Desk.SCENES[d.theme] + " / " + Desk.MODES[d.mode]
                        + " / " + (d.hd ? "高清" : "平衡"), c.left, c.top + 418f, 15f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "轻触车身可旋转，进入轮胎视角可查看胎压。", c.left, c.top + 448f, 14f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
    }

    private void drawWidgetsTab(Canvas canvas, float vw, boolean night) {
        RectF c = HudLayout.content(vw);
        String[] labels = {"时钟", "日期", "车况状态", "右上角天气", "底部 Dock", "胎压标注（显示在轮胎上）"};
        boolean[] values = {d.showClock, d.showDate, d.showStatus, d.showWeather, d.showDock, d.showTyreLabels};
        for (int i = 0; i < labels.length; i++) {
            RectF row = HudLayout.widgetRow(vw, i);
            UiTheme.text(canvas, tp, labels[i], row.left, row.centerY() + 5f, 16f,
                    UiTheme.ink(night), UiTheme.regular(), Paint.Align.LEFT);
            UiTheme.toggle(canvas, p, HudLayout.widgetSwitch(vw, i), values[i], night);
        }
        UiTheme.divider(canvas, p, c.left, c.right, c.top + 292f, UiTheme.divider(night));
        UiTheme.text(canvas, tp, "Dock 排序", c.left, c.top + 312f, 15f,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        for (int i = 0; i < d.dockOrder.length; i++) {
            RectF row = HudLayout.dockOrderRow(vw, i);
            UiTheme.text(canvas, tp, (i + 1) + ".  " + Desk.DOCK_NAMES[d.dockOrder[i]], row.left,
                    row.centerY() + 5f, 15f, UiTheme.ink(night), UiTheme.regular(), Paint.Align.LEFT);
            drawArrowButton(canvas, HudLayout.dockOrderButton(vw, i, true), true, i > 0, night);
            drawArrowButton(canvas, HudLayout.dockOrderButton(vw, i, false), false,
                    i < d.dockOrder.length - 1, night);
        }
    }

    private void drawArrowButton(Canvas canvas, RectF rect, boolean up, boolean enabled, boolean night) {
        UiTheme.card(canvas, p, rect, 10f, UiTheme.track(night), 0);
        UiTheme.reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(enabled ? UiTheme.accent(night) : blendAlpha(UiTheme.muted(night), 0x66));
        float cx = rect.centerX();
        float cy = rect.centerY();
        if (up) {
            canvas.drawLine(cx - 6f, cy + 3f, cx, cy - 4f, p);
            canvas.drawLine(cx, cy - 4f, cx + 6f, cy + 3f, p);
        } else {
            canvas.drawLine(cx - 6f, cy - 3f, cx, cy + 4f, p);
            canvas.drawLine(cx, cy + 4f, cx + 6f, cy - 3f, p);
        }
    }

    private void drawSystemTab(Canvas canvas, float vw, boolean night) {
        RectF c = HudLayout.content(vw);
        UiTheme.text(canvas, tp, "帧率策略", c.left, c.top + 18f, 15f,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(vw, 34f), new String[]{"自动", "30 帧", "60 帧"}, d.fpsMode, night);
        UiTheme.text(canvas, tp, "雨雪粒子", c.left, c.top + 102f, 15f,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        drawSegmented(canvas, HudLayout.bottomSeg(vw, 118f), new String[]{"低", "标准", "高"}, d.snowQuality, night);
        UiTheme.text(canvas, tp, "自动：交互时 60fps，静止时 30fps；粒子档位影响 GPU 负载。",
                c.left, c.top + 180f, 13f, UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        drawSecondaryAction(canvas, HudLayout.updateButton(vw), "检查更新", night);
        drawSecondaryAction(canvas, HudLayout.diagnosticsButton(vw), "车况诊断", night);
        UiTheme.text(canvas, tp, "小迪桌面 · v0.1.6", c.left, c.bottom - 14f, 14f,
                UiTheme.muted(night), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "com.kriszu", c.right, c.bottom - 14f, 14f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.RIGHT);
    }

    private void drawSecondaryAction(Canvas canvas, RectF rect, String label, boolean night) {
        UiTheme.card(canvas, p, rect, 15f, UiTheme.track(night), UiTheme.cardStroke(night));
        UiTheme.text(canvas, tp, label, rect.left + 16f, rect.centerY() + 5.5f, 16f,
                UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(UiTheme.accent(night));
        float x = rect.right - 24f;
        float y = rect.centerY();
        canvas.drawLine(x - 4f, y - 6f, x + 2f, y, p);
        canvas.drawLine(x + 2f, y, x - 4f, y + 6f, p);
    }

    private void drawPrimaryButton(Canvas canvas, RectF rect, String label, boolean enabled, boolean night) {
        UiTheme.card(canvas, p, rect, 17f, enabled ? UiTheme.accent(night) : UiTheme.track(night), 0);
        UiTheme.centered(canvas, tp, label, rect.centerX(), rect.centerY(), 17f,
                enabled ? UiTheme.accentInk(night) : UiTheme.muted(night), UiTheme.medium());
    }

    // ---------------------------------------------------------------------
    // Special modal pages
    // ---------------------------------------------------------------------

    private void drawNoticeLayer(Canvas canvas, int width, int height) {
        float scale = Desk.noticeScale(width, height, viewer);
        float top = Desk.noticeTop(width, height, viewer);
        canvas.save();
        canvas.translate(width * 0.5f - 296f * scale, top);
        canvas.scale(scale, scale);
        boolean night = d.night;
        RectF card = new RectF(1f, 1f, 591f, 327f);
        UiTheme.glass(canvas, p, card, 28f, night, true);
        UiTheme.text(canvas, tp, "免责声明", 34f, 48f, 24f, UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "仅限停车时使用，驾驶过程中请勿使用", 34f, 86f, 20f,
                UiTheme.warn(night), UiTheme.medium(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "仅供个人体验，请勿商用。车况请以仪表为准。", 34f, 124f, 16f,
                UiTheme.ink(night), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "若出现问题，请停用本软件。", 34f, 152f, 16f,
                UiTheme.ink(night), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "车辆模型来源公开网络，如有侵权，请联系删除", 34f, 180f, 16f,
                UiTheme.ink(night), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.divider(canvas, p, 34f, 558f, 200f, UiTheme.divider(night));
        UiTheme.text(canvas, tp, "仅读取已授权车况，不控制车辆。", 34f, 224f, 15f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        UiTheme.text(canvas, tp, "同意后将联网获取公告并上报部分使用日志，诊断日志需另行确认。", 34f, 246f, 14f,
                UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
        drawPrimaryButton(canvas, Desk.AGREE, "我同意", true, night);
        canvas.restore();
    }

    private void drawAnnouncementLayer(Canvas canvas, int width, int height) {
        if (d.reports == null) return;
        Announcements announcements = d.reports.notices;
        Notice notice = announcements.active;
        if (notice == null) return;
        float scale = announcements.scale(width, height, viewer);
        float top = announcements.top(width, height, viewer);
        float cardHeight = announcements.height();
        canvas.save();
        canvas.translate(width * 0.5f - 264f * scale, top);
        canvas.scale(scale, scale);
        boolean night = d.night;
        RectF card = new RectF(0f, 0f, 528f, cardHeight);
        UiTheme.glass(canvas, p, card, 26f, night, true);
        int titleColor = "info".equals(notice.level) ? UiTheme.accent(night) : UiTheme.warn(night);
        UiTheme.text(canvas, tp, truncate(notice.title, 420f, 22f, UiTheme.medium()), 28f, 44f, 22f,
                titleColor, UiTheme.medium(), Paint.Align.LEFT);
        if (!notice.forced) {
            RectF close = Announcements.CLOSE;
            UiTheme.card(canvas, p, new RectF(close.left + 8f, close.top + 8f, close.right - 8f, close.bottom - 8f), 18f,
                    UiTheme.track(night), 0);
            UiTheme.reset(p);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(2f);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setColor(UiTheme.muted(night));
            float cx = close.centerX();
            float cy = close.centerY();
            canvas.drawLine(cx - 6f, cy - 6f, cx + 6f, cy + 6f, p);
            canvas.drawLine(cx + 6f, cy + 6f, cx - 6f, cy - 6f, p);
        }
        int bodyTop;
        if (announcements.image != null) {
            Bitmap image = announcements.image;
            RectF box = Announcements.IMAGE;
            float fit = Math.min(box.width() / image.getWidth(), box.height() / image.getHeight());
            float w = image.getWidth() * fit;
            float h = image.getHeight() * fit;
            RectF dest = new RectF(box.centerX() - w * 0.5f, box.centerY() - h * 0.5f,
                    box.centerX() + w * 0.5f, box.centerY() + h * 0.5f);
            UiTheme.reset(p);
            p.setFilterBitmap(true);
            canvas.drawBitmap(image, null, dest, p);
            bodyTop = 286;
        } else {
            bodyTop = 76;
        }
        TextPaint bodyPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        bodyPaint.setColor(UiTheme.ink(night));
        bodyPaint.setTextSize(17f);
        String body = notice.body == null ? "" : notice.body;
        StaticLayout layout = StaticLayout.Builder.obtain(body, 0, body.length(), bodyPaint, 472)
                .setLineSpacing(4f, 1.0f).setIncludePad(false).build();
        int bodyBottom = (int) cardHeight - (notice.label == null ? 24 : 90);
        int available = Math.max(1, bodyBottom - bodyTop);
        announcements.maxScroll = Math.max(0f, layout.getHeight() - available);
        announcements.scroll = Math.min(announcements.scroll, announcements.maxScroll);
        canvas.save();
        canvas.clipRect(28f, bodyTop, 500f, bodyBottom);
        canvas.translate(28f, bodyTop - announcements.scroll);
        layout.draw(canvas);
        canvas.restore();
        if (announcements.maxScroll > 0f) {
            float barHeight = Math.max(16f, available * available / Math.max(1f, layout.getHeight()));
            float barTop = bodyTop + (available - barHeight) * announcements.scroll / announcements.maxScroll;
            UiTheme.card(canvas, p, new RectF(509f, barTop, 512f, barTop + barHeight), 1.5f,
                    UiTheme.muted(night), 0);
        }
        if (notice.label != null) {
            RectF button = new RectF(28f, cardHeight - 74f, 500f, cardHeight - 22f);
            String label = truncate(notice.label, 360f, 17f, UiTheme.medium());
            drawPrimaryButton(canvas, button, label, true, night);
        }
        canvas.restore();
    }

    private void drawReportCard(Canvas canvas, float vw) {
        float height = 476f;
        RectF card = HudLayout.modal(vw, height);
        canvas.save();
        canvas.translate(card.left, card.top);
        boolean night = d.night;
        UiTheme.glass(canvas, p, new RectF(0f, 0f, 444f, height), 26f, night, true);
        drawCloseIcon(canvas, 388f, 44f, 18f, night);
        Reports reports = d.reports;
        if (d.diagnostics && Reports.awaitingUpload(reports.page)) {
            drawUploadPage(canvas, reports, night, height);
            canvas.restore();
            return;
        }
        String title;
        String subtitle = "";
        String detail = "";
        String button = "知道了";
        boolean split = Desk.splitReport(reports.page);
        boolean showInfo = !d.diagnostics;
        switch (reports.page) {
            case CHECKING:
                title = "正在检查更新…";
                button = "返回";
                break;
            case LATEST:
                title = "已是最新版本";
                subtitle = "小迪桌面  " + reports.detail;
                button = "返回";
                break;
            case UPDATE:
                title = "发现新版本";
                subtitle = "可用版本  v" + reports.detail;
                button = "前往下载";
                break;
            case CHECK_FAILED:
                title = reports.detail.isEmpty() ? "暂时无法检查更新" : reports.detail;
                button = "重试";
                break;
            case FAILED:
                title = reports.detail.isEmpty() ? "上传失败，请稍后重试" : reports.detail;
                button = "重试";
                break;
            case OPEN_FAILED:
                title = reports.detail.isEmpty() ? "无法打开下载页面" : reports.detail;
                button = "知道了";
                break;
            case SENT:
                title = "上传成功";
                subtitle = "诊断编号";
                detail = reports.detail;
                button = "知道了";
                showInfo = false;
                break;
            case PACKING:
                title = "正在整理日志…";
                button = "返回";
                break;
            case UPLOADING:
                title = "正在上传…";
                button = "返回";
                break;
            default:
                title = "请稍候";
                button = "返回";
                break;
        }
        if (showInfo) {
            UiTheme.centered(canvas, tp, title, 222f, 108f, 23f, UiTheme.ink(night), UiTheme.medium());
            if (!subtitle.isEmpty()) {
                UiTheme.centered(canvas, tp, subtitle, 222f, 148f, 17f, UiTheme.accent(night), UiTheme.regular());
            }
            UiTheme.centered(canvas, tp, "当前版本  v0.1.6", 222f, 184f, 15f, UiTheme.muted(night), UiTheme.regular());
            RectF repo = new RectF(65f, 213f, 379f, 259f);
            UiTheme.card(canvas, p, repo, 14f, UiTheme.track(night), UiTheme.cardStroke(night));
            UiTheme.centered(canvas, tp, "项目主页：byd-mycar", repo.centerX(), repo.centerY(), 15f,
                    UiTheme.accent(night), UiTheme.medium());
            UiTheme.divider(canvas, p, 28f, 416f, 276f, UiTheme.divider(night));
            UiTheme.centered(canvas, tp, "车辆模型来源公开网络，如有侵权，请联系删除。", 222f, 318f, 14.5f,
                    UiTheme.muted(night), UiTheme.regular());
        } else {
            UiTheme.centered(canvas, tp, title, 222f, 164f, 24f, UiTheme.ink(night), UiTheme.medium());
            if (!subtitle.isEmpty()) {
                UiTheme.centered(canvas, tp, subtitle, 222f, 216f, 16f, UiTheme.muted(night), UiTheme.regular());
            }
            if (!detail.isEmpty()) {
                float detailSize = "SENT".equals(reports.page.name()) ? 26f : 17f;
                UiTheme.centered(canvas, tp, detail, 222f, 268f, detailSize,
                        UiTheme.accent(night), "SENT".equals(reports.page.name()) ? UiTheme.medium() : UiTheme.regular());
            }
        }
        if (split) {
            UiTheme.card(canvas, p, Desk.UPLOAD_CANCEL, 16f, UiTheme.track(night), 0);
            UiTheme.centered(canvas, tp, "取消", Desk.UPLOAD_CANCEL.centerX(), Desk.UPLOAD_CANCEL.centerY(),
                    17f, UiTheme.ink(night), UiTheme.medium());
            drawPrimaryButton(canvas, Desk.UPLOAD_SEND, button, true, night);
        } else {
            drawPrimaryButton(canvas, Desk.REPORT_DONE, button, true, night);
        }
        canvas.restore();
    }

    private void drawUploadPage(Canvas canvas, Reports reports, boolean night, float height) {
        Journal.Archive archive = reports.preparedArchive();
        confirmation = reports.prompt();
        UiTheme.centered(canvas, tp, archive == null ? "正在整理日志…" : "上传本机诊断日志？",
                222f, 164f, 23f, UiTheme.ink(night), UiTheme.medium());
        if (archive != null) {
            UiTheme.centered(canvas, tp, "包含设备、性能、授权状态及错误记录", 222f, 216f, 16f,
                    UiTheme.muted(night), UiTheme.regular());
            int kb = (archive.gzip.length + 1023) / 1024;
            UiTheme.centered(canvas, tp, "最近两小时使用记录  ·  压缩后约 " + kb + " KB", 222f, 260f, 15f,
                    UiTheme.muted(night), UiTheme.regular());
        }
        UiTheme.card(canvas, p, Desk.UPLOAD_CANCEL, 16f, UiTheme.track(night), 0);
        UiTheme.centered(canvas, tp, "取消", Desk.UPLOAD_CANCEL.centerX(), Desk.UPLOAD_CANCEL.centerY(),
                17f, UiTheme.ink(night), UiTheme.medium());
        drawPrimaryButton(canvas, Desk.UPLOAD_SEND, confirmation != null ? "确认上传" : "准备中",
                confirmation != null, night);
    }

    private void drawDiagnosticsCard(Canvas canvas, float vw) {
        RectF card = HudLayout.modal(vw, 476f);
        canvas.save();
        canvas.translate(card.left, card.top);
        boolean night = d.night;
        UiTheme.glass(canvas, p, new RectF(0f, 0f, 444f, 476f), 26f, night, true);
        UiTheme.reset(p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setColor(UiTheme.muted(night));
        canvas.drawLine(38f, 38f, 28f, 44f, p);
        canvas.drawLine(28f, 44f, 38f, 50f, p);
        UiTheme.text(canvas, tp, "车况诊断", 54f, 50f, 21f, UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        drawCloseIcon(canvas, 388f, 44f, 18f, night);
        CarState state = d.state;
        String[] labels = {"UiPlus 宿主", "只读授权", "车况订阅", "有效字段"};
        String[] values = {state.host, state.access, state.stream, state.count + " / " + Readings.count()};
        RectF table = new RectF(22f, 83f, 422f, 337f);
        UiTheme.card(canvas, p, table, 16f, UiTheme.track(night), 0);
        for (int i = 0; i < 4; i++) {
            float baseline = 122f + i * 62f;
            UiTheme.text(canvas, tp, labels[i], 40f, baseline, 16f, UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
            UiTheme.text(canvas, tp, values[i], 402f, baseline, 16f, UiTheme.ink(night), UiTheme.medium(), Paint.Align.RIGHT);
            if (i < 3) UiTheme.divider(canvas, p, 40f, 402f, baseline + 24f, UiTheme.divider(night));
        }
        boolean canRequest = state.canRequest;
        if (canRequest) {
            drawSecondaryRect(canvas, 24f, 394f, 118f, 55f, "重新检测", UiTheme.track(night), UiTheme.ink(night), night);
            drawSecondaryRect(canvas, 152f, 394f, 118f, 55f, "上传日志", UiTheme.track(night), UiTheme.ink(night), night);
            drawPrimaryButton(canvas, new RectF(280f, 394f, 420f, 449f), "授权读取车况", true, night);
        } else {
            drawSecondaryRect(canvas, 24f, 394f, 186f, 55f, "重新检测", UiTheme.track(night), UiTheme.ink(night), night);
            drawPrimaryButton(canvas, new RectF(222f, 394f, 420f, 449f), "上传日志", true, night);
        }
        canvas.restore();
    }

    private void drawSecondaryRect(Canvas canvas, float left, float top, float width, float height,
                                   String label, int fill, int textColor, boolean night) {
        RectF r = new RectF(left, top, left + width, top + height);
        UiTheme.card(canvas, p, r, 15f, fill, 0);
        UiTheme.centered(canvas, tp, label, r.centerX(), r.centerY(), 15.5f, textColor, UiTheme.medium());
    }

    private void drawCloseIcon(Canvas canvas, float cx, float cy, float radius, boolean night) {
        UiTheme.reset(p);
        p.setColor(UiTheme.track(night));
        canvas.drawCircle(cx, cy, radius, p);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(2f);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setColor(UiTheme.muted(night));
        float s = radius * 0.34f;
        canvas.drawLine(cx - s, cy - s, cx + s, cy + s, p);
        canvas.drawLine(cx + s, cy - s, cx - s, cy + s, p);
    }

    private void drawPaintCard(Canvas canvas, float vw) {
        RectF card = HudLayout.modal(vw, 560f);
        canvas.save();
        canvas.translate(card.left, card.top);
        boolean night = d.night;
        Paints.Editor editor = d.editor;
        UiTheme.glass(canvas, p, new RectF(0f, 0f, 444f, 560f), 26f, night, true);
        UiTheme.text(canvas, tp, "自定义车漆", 28f, 48f, 22f, UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        drawCloseIcon(canvas, 388f, 44f, 18f, night);
        RectF dayNight = new RectF(197f, 22f, 353f, 66f);
        UiTheme.card(canvas, p, dayNight, 14f, UiTheme.track(night), 0);
        RectF dnSel = new RectF(editor.night ? 275f : 200f, 25f, editor.night ? 350f : 275f, 63f);
        UiTheme.card(canvas, p, dnSel, 12f, UiTheme.selected(night), 0);
        UiTheme.centered(canvas, tp, "白天", 237f, 45f, 15f,
                editor.night ? UiTheme.muted(night) : UiTheme.accent(night), UiTheme.medium());
        UiTheme.centered(canvas, tp, "夜间", 313f, 45f, 15f,
                editor.night ? UiTheme.accent(night) : UiTheme.muted(night), UiTheme.medium());
        RectF materialTabs = new RectF(28f, 78f, 416f, 126f);
        UiTheme.card(canvas, p, materialTabs, 15f, UiTheme.track(night), 0);
        RectF tabSel = editor.material ? new RectF(222f, 81f, 413f, 123f) : new RectF(31f, 81f, 222f, 123f);
        UiTheme.card(canvas, p, tabSel, 12f, UiTheme.selected(night), 0);
        UiTheme.centered(canvas, tp, "颜色", 126f, 103f, 17f,
                editor.material ? UiTheme.muted(night) : UiTheme.accent(night), UiTheme.medium());
        UiTheme.centered(canvas, tp, "材质", 318f, 103f, 17f,
                editor.material ? UiTheme.accent(night) : UiTheme.muted(night), UiTheme.medium());
        if (editor.material) {
            drawMaterialEditor(canvas, editor, night);
        } else {
            drawColorEditor(canvas, editor, night);
        }
        UiTheme.card(canvas, p, Desk.PAINT_CANCEL, 16f, UiTheme.track(night), 0);
        UiTheme.centered(canvas, tp, "取消", Desk.PAINT_CANCEL.centerX(), Desk.PAINT_CANCEL.centerY(),
                16.5f, UiTheme.ink(night), UiTheme.medium());
        drawPrimaryButton(canvas, Desk.PAINT_SAVE, "保存车漆", true, night);
        canvas.restore();
    }

    private void drawMaterialEditor(Canvas canvas, Paints.Editor editor, boolean night) {
        PaintMaterial material = d.paint.material;
        for (int i = 0; i < PaintMaterial.PRESETS.length; i++) {
            PaintMaterial.Preset preset = PaintMaterial.PRESETS[i];
            boolean matches = material.matches(preset);
            float center = Paints.Editor.presetCenter(i);
            float width = Paints.Editor.presetWidth();
            RectF r = new RectF(center - width * 0.5f + 2f, 140f, center + width * 0.5f - 2f, 186f);
            UiTheme.card(canvas, p, r, 13f, matches ? UiTheme.accent(night) : UiTheme.track(night), 0);
            UiTheme.centered(canvas, tp, preset.name, center, 163f, 16f,
                    matches ? UiTheme.accentInk(night) : UiTheme.ink(night), UiTheme.medium());
        }
        for (int i = 0; i < PaintMaterial.CONTROLS.length; i++) {
            PaintMaterial.Control control = PaintMaterial.CONTROLS[i];
            int sliderY = Paints.Editor.sliderY(i);
            int value = material.value(control);
            UiTheme.text(canvas, tp, control.label, 28f, sliderY - 30f, 16f,
                    UiTheme.ink(night), UiTheme.regular(), Paint.Align.LEFT);
            String valueText = value == 100 ? "1.00" : String.format(Locale.ROOT, "0.%02d", value);
            UiTheme.text(canvas, tp, valueText, 416f, sliderY - 30f, 16f,
                    UiTheme.accent(night), UiTheme.medium(), Paint.Align.RIGHT);
            UiTheme.text(canvas, tp, control.low, 28f, sliderY + 4f, 14f,
                    UiTheme.muted(night), UiTheme.regular(), Paint.Align.LEFT);
            UiTheme.text(canvas, tp, control.high, 416f, sliderY + 4f, 14f,
                    UiTheme.muted(night), UiTheme.regular(), Paint.Align.RIGHT);
            UiTheme.card(canvas, p, new RectF(84f, sliderY - 3f, 360f, sliderY + 3f), 3f, UiTheme.track(night), 0);
            float fraction = material.fraction(control);
            float knob = 84f + fraction * 276f;
            if (knob > 84f) {
                UiTheme.card(canvas, p, new RectF(84f, sliderY - 3f, knob, sliderY + 3f), 3f, UiTheme.accent(night), 0);
            }
            UiTheme.reset(p);
            p.setColor(UiTheme.accent(night));
            canvas.drawCircle(knob, sliderY, 11f, p);
            p.setColor(UiTheme.cardElevated(night));
            canvas.drawCircle(knob, sliderY, 6f, p);
        }
        RectF compare = new RectF(28f, 426f, 240f, 475f);
        UiTheme.card(canvas, p, compare, 14f, editor.comparing ? UiTheme.accent(night) : UiTheme.track(night), 0);
        UiTheme.centered(canvas, tp, editor.comparing ? "松开恢复草稿" : "按住对比默认材质", compare.centerX(),
                compare.centerY(), 15f, editor.comparing ? UiTheme.accentInk(night) : UiTheme.accent(night), UiTheme.medium());
        RectF reset = new RectF(250f, 426f, 416f, 475f);
        UiTheme.card(canvas, p, reset, 14f, UiTheme.track(night), 0);
        UiTheme.centered(canvas, tp, "重置材质", reset.centerX(), reset.centerY(), 15f,
                UiTheme.ink(night), UiTheme.medium());
    }

    private void drawColorEditor(Canvas canvas, Paints.Editor editor, boolean night) {
        float[] hsv = editor.hsv;
        int hueColor = Color.HSVToColor(new float[]{hsv[0], 1f, 1f});
        UiTheme.reset(p);
        p.setShader(new LinearGradient(28f, 0f, 416f, 0f, 0xFFFFFFFF, hueColor, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(new RectF(28f, 140f, 416f, 242f), 13f, 13f, p);
        p.setShader(new LinearGradient(0f, 140f, 0f, 242f, 0, 0xFF000000, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(new RectF(28f, 140f, 416f, 242f), 13f, 13f, p);
        p.setShader(new LinearGradient(28f, 0f, 416f, 0f, HUES, null, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(new RectF(28f, 264f, 416f, 292f), 14f, 14f, p);
        p.setShader(null);
        float sx = 28f + hsv[1] * 388f;
        float sy = 242f - hsv[2] * 102f;
        float hx = 28f + hsv[0] * 388f / 360f;
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(5f);
        p.setColor(0xA6000000);
        canvas.drawCircle(sx, sy, 8f, p);
        canvas.drawCircle(hx, 278f, 12f, p);
        p.setColor(0xFFFFFFFF);
        p.setStrokeWidth(2.5f);
        canvas.drawCircle(sx, sy, 8f, p);
        canvas.drawCircle(hx, 278f, 12f, p);
        p.setStyle(Paint.Style.FILL);
        UiTheme.centered(canvas, tp, "#", 39f, 335f, 22f, UiTheme.muted(night), UiTheme.medium());
        String hex = editor.hex();
        for (int i = 0; i < 6; i++) {
            boolean sel = i == editor.cursor;
            RectF digit = new RectF(58f + i * 44f, 314f, 98f + i * 44f, 356f);
            UiTheme.card(canvas, p, digit, 11f, sel ? UiTheme.accent(night) : UiTheme.track(night), 0);
            UiTheme.centered(canvas, tp, hex.substring(i, i + 1), digit.centerX(), digit.centerY(), 20f,
                    sel ? UiTheme.accentInk(night) : UiTheme.ink(night), UiTheme.medium());
        }
        RectF preview = new RectF(333f, 314f, 416f, 356f);
        UiTheme.reset(p);
        p.setColor(0xFF000000 | editor.preview.rgb);
        canvas.drawRoundRect(preview, 12f, 12f, p);
        UiTheme.outline(canvas, p, preview, 12f, night ? 0x66FFFFFF : 0x33000000, 1f);
        for (int i = 0; i < 16; i++) {
            RectF key = new RectF(28f + (i % 8) * 49f, 370f + (i / 8) * 53f,
                    70f + (i % 8) * 49f, 416f + (i / 8) * 53f);
            UiTheme.card(canvas, p, key, 12f, UiTheme.track(night), 0);
            UiTheme.centered(canvas, tp, HEX.substring(i, i + 1), key.centerX(), key.centerY(), 18f,
                    UiTheme.ink(night), UiTheme.medium());
        }
    }

    private void drawPlateCard(Canvas canvas, float vw) {
        RectF card = HudLayout.modal(vw, 560f);
        canvas.save();
        canvas.translate(card.left, card.top);
        boolean night = d.night;
        UiTheme.glass(canvas, p, new RectF(0f, 0f, 444f, 560f), 26f, night, true);
        UiTheme.text(canvas, tp, "编辑车牌", 28f, 48f, 22f, UiTheme.ink(night), UiTheme.medium(), Paint.Align.LEFT);
        drawCloseIcon(canvas, 388f, 44f, 18f, night);
        String draft = d.draft == null ? "        " : d.draft;
        for (int i = 0; i < 8; i++) {
            RectF slot = new RectF(27f + i * 49f, 99f, 72f + i * 49f, 151f);
            boolean active = i == d.cursor;
            UiTheme.card(canvas, p, slot, 10f, active ? UiTheme.accent(night) : UiTheme.track(night), 0);
            if (i < draft.length()) {
                UiTheme.centered(canvas, tp, draft.substring(i, i + 1), slot.centerX(), slot.centerY(),
                        22f, active ? UiTheme.accentInk(night) : UiTheme.ink(night), UiTheme.medium());
            }
        }
        String keys = d.keys();
        for (int i = 0; i < keys.length(); i++) {
            int col = i % 7;
            int row = i / 7;
            float left = 24f + col * 57f;
            float top = 185f + row * 54f;
            if (top + 47f > 470f) break;
            RectF key = new RectF(left, top, left + 51f, top + 47f);
            UiTheme.card(canvas, p, key, 10f, UiTheme.card(night), UiTheme.cardStroke(night));
            UiTheme.centered(canvas, tp, keys.substring(i, i + 1), key.centerX(), key.centerY(),
                    19f, UiTheme.ink(night), UiTheme.medium());
        }
        RectF cancel = Desk.PLATE_CANCEL;
        UiTheme.card(canvas, p, cancel, 16f, UiTheme.track(night), 0);
        UiTheme.centered(canvas, tp, "取消", cancel.centerX(), cancel.centerY(), 17f,
                UiTheme.ink(night), UiTheme.medium());
        boolean valid = d.draft != null && d.draft.indexOf(' ') == -1;
        drawPrimaryButton(canvas, Desk.PLATE_SAVE, "完成", valid, night);
        canvas.restore();
    }

    // ---------------------------------------------------------------------
    // Per-wheel tyre overlays (small cached textures anchored to wheels)
    // ---------------------------------------------------------------------

    private void drawTyreOverlays(int width, int height) {
        if (!d.showTyreLabels || d.tyreLabelCount <= 0) {
            return;
        }
        float scale = HudLayout.scale(width, height);
        GLES30.glEnable(3042);
        GLES30.glBlendFunc(1, 771);
        gl.use();
        for (int slot = 0; slot < d.tyreLabelCount && slot < 4; slot++) {
            if (!d.tyreVisible[slot]) continue;
            int wheel = d.tyreWheel[slot];
            if (wheel < 0 || wheel > 3) continue;
            String text = tyreLabelText(wheel);
            ensureTyreTexture(slot, text, scale);
            if (tyreTex[slot] == 0) continue;
            int bw = tyreW[slot];
            int bh = tyreH[slot];
            float left = d.tyreX[slot] - bw * 0.5f;
            float top = d.tyreY[slot] - (bh - 6f * scale);
            left = Math.max(6f, Math.min(width - bw - 6f, left));
            top = Math.max(6f, Math.min(height - bh - 6f, top));
            GLES30.glBindTexture(3553, tyreTex[slot]);
            GLES30.glUniform4f(gl.u("rect"), left / width, top / height, bw / (float) width, bh / (float) height);
            gl.scalar("opacity", 1f);
            GLES30.glDrawArrays(5, 0, 4);
        }
        GLES30.glDisable(3042);
    }

    private String tyreLabelText(int wheel) {
        String[] names = {"左前", "右前", "左后", "右后"};
        CarState state = d.state;
        String value;
        if (state.hasPressure(wheel)) {
            value = String.format(Locale.US, "%.1f bar", state.pressure[wheel]);
            if (state.hasTemperature(wheel)) {
                value += String.format(Locale.US, " · %.0f°C", state.temperature[wheel]);
            }
        } else if (state.hasTemperature(wheel)) {
            value = String.format(Locale.US, "%.0f°C", state.temperature[wheel]);
        } else {
            value = "暂无胎压";
        }
        return names[wheel] + "  " + value;
    }

    private void ensureTyreTexture(int slot, String text, float scale) {
        String key = text + "|" + Math.round(scale * 100f) + "|" + (d.night ? 1 : 0);
        if (key.equals(tyreCache[slot]) && tyreTex[slot] != 0) {
            return;
        }
        boolean night = d.night;
        float textSize = 14.5f * scale;
        TextPaint measure = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        measure.setTypeface(UiTheme.medium());
        measure.setTextSize(textSize);
        float pillH = 34f * scale;
        float padX = 12f * scale;
        float maxTextWidth = 260f * scale;
        String label = text;
        if (measure.measureText(label) > maxTextWidth) {
            label = truncate(label, maxTextWidth, textSize, UiTheme.medium());
        }
        int bw = (int) Math.ceil(Math.max(126f * scale, measure.measureText(label) + padX * 2f));
        int bh = (int) Math.ceil(pillH + 24f * scale);
        Bitmap bitmap = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmap);
        Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG);
        RectF pill = new RectF(0f, 0f, bw, pillH);
        UiTheme.card(canvas, bp, pill, pillH * 0.5f, UiTheme.cardElevated(night), UiTheme.cardStroke(night));
        UiTheme.centered(canvas, bp, label, bw * 0.5f, pillH * 0.5f, textSize, UiTheme.ink(night), UiTheme.medium());
        UiTheme.reset(bp);
        bp.setStyle(Paint.Style.STROKE);
        bp.setStrokeWidth(Math.max(1.5f, 1.8f * scale));
        bp.setStrokeCap(Paint.Cap.ROUND);
        bp.setColor(blendAlpha(UiTheme.accent(night), 0xCC));
        float cx = bw * 0.5f;
        float dotY = bh - 6f * scale;
        canvas.drawLine(cx, pillH, cx, dotY - 4f * scale, bp);
        UiTheme.reset(bp);
        bp.setColor(UiTheme.accent(night));
        canvas.drawCircle(cx, dotY, 4f * scale, bp);
        bp.setColor(UiTheme.cardElevated(night));
        canvas.drawCircle(cx, dotY, 1.6f * scale, bp);
        if (tyreTex[slot] != 0) {
            GLES30.glDeleteTextures(1, new int[]{tyreTex[slot]}, 0);
        }
        tyreTex[slot] = GL.bitmap(bitmap, false, false);
        tyreW[slot] = bw;
        tyreH[slot] = bh;
        tyreCache[slot] = key;
    }

    // ---------------------------------------------------------------------
    // Shared drawing helpers
    // ---------------------------------------------------------------------

    private int blendAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | (alpha << 24);
    }

    private String truncate(String text, float width, float size, Typeface typeface) {
        TextPaint measure = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        measure.setTypeface(typeface);
        measure.setTextSize(size);
        return TextUtils.ellipsize(text == null ? "" : text, measure, width, TextUtils.TruncateAt.END).toString();
    }

    private Bitmap thumb(int theme, boolean night) {
        int index = theme * 2 + (night ? 1 : 0);
        if (thumbs[index] != null) return thumbs[index];
        String name = Desk.image(theme, night);
        try {
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            try (InputStream in = assets.open(name)) {
                BitmapFactory.decodeStream(in, null, bounds);
            }
            int sample = 1;
            while (bounds.outWidth / sample > 480 || bounds.outHeight / sample > 270) {
                sample *= 2;
            }
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            try (InputStream in = assets.open(name)) {
                thumbs[index] = BitmapFactory.decodeStream(in, null, opts);
            }
        } catch (IOException ignored) {
            thumbs[index] = null;
        }
        return thumbs[index];
    }

    private void drawCenterCrop(Canvas canvas, Bitmap bitmap, RectF dst) {
        if (bitmap == null) return;
        float scale = Math.max(dst.width() / bitmap.getWidth(), dst.height() / bitmap.getHeight());
        float srcW = dst.width() / scale;
        float srcH = dst.height() / scale;
        float left = (bitmap.getWidth() - srcW) * 0.5f;
        float top = (bitmap.getHeight() - srcH) * 0.5f;
        Rect src = new Rect((int) left, (int) top, (int) (left + srcW), (int) (top + srcH));
        UiTheme.reset(p);
        p.setFilterBitmap(true);
        canvas.drawBitmap(bitmap, src, dst, p);
    }
}
