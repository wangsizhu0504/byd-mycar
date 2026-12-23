package com.vino.car3dwall;

import android.content.SharedPreferences;
import android.content.res.AssetManager;
import android.graphics.RectF;
import android.os.SystemClock;
import android.util.Log;
import android.view.MotionEvent;
import java.io.IOException;
import java.util.Arrays;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * State and interaction controller for the rebuilt 小迪桌面 wallpaper UI.
 *
 * <p>This is a semantic reconstruction of the shipped Desk class. All fields
 * and methods referenced by RenderSlot, Orbit, Renderer, Reports and the
 * vehicle feed are preserved. UI state for the redesigned home, settings
 * drawer, widget visibility, dock ordering and performance presets lives here.
 */
final class Desk {
    static final String ABC = "ABCDEFGHJKLMNPQRSTUVWXYZ";
    static final String CONSENT_KEY = "usageNoticeV2";
    static final int H = 560;
    static final String LETTERS = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼ABCDEFGHJKLMNPQRSTUVWXYZ0123456789";
    static final int NOTICE_H = 328;
    static final int NOTICE_W = 592;
    static final String NUM = "0123456789";
    static final String PROVINCES = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼";
    static final int W = 444;
    static final String[] MODES = {"自动", "白天", "黑夜"};
    static final String[] SCENES = {"默认", "深秋金韵", "冬日极光"};
    static final String[] DOCK_NAMES = {"壁纸", "外观", "组件", "系统", "车况", "隐藏"};
    static final int TAB_SCENE = 0;
    static final int TAB_LOOK = 1;
    static final int TAB_WIDGETS = 2;
    static final int TAB_SYSTEM = 3;
    static final int FPS_AUTO = 0;
    static final int FPS_30 = 1;
    static final int FPS_60 = 2;
    static final int QUALITY_LOW = 0;
    static final int QUALITY_STANDARD = 1;
    static final int QUALITY_HIGH = 2;
    private static final int PRESS_NONE = -1;
    private static final int PRESS_FALLBACK = -2;
    private static final int PRESS_CLOCK = -3;
    private static final int PRESS_RESTORE = -4;
    private static final int PRESS_MINI_PREV = -5;
    private static final int PRESS_MINI_CENTER = -6;
    private static final int PRESS_MINI_NEXT = -7;
    private static final int PRESS_MINI_CARD = -8;
    private static final int PRESS_TOP_STATUS = -9;
    // Legacy local-coordinate hitboxes for the modal pages (444-wide card).
    static final RectF AGREE = new RectF(34f, 252f, 558f, 304f);
    static final RectF UPLOAD_CANCEL = new RectF(26f, 373f, 216f, 428f);
    static final RectF UPLOAD_SEND = new RectF(228f, 373f, 418f, 428f);
    static final RectF REPORT_DONE = new RectF(26f, 373f, 418f, 428f);
    static final RectF PAINT_CANCEL = new RectF(28f, 492f, 216f, 544f);
    static final RectF PAINT_SAVE = new RectF(228f, 492f, 416f, 544f);
    static final RectF PLATE_CANCEL = new RectF(28f, 475f, 216f, 527f);
    static final RectF PLATE_SAVE = new RectF(228f, 475f, 416f, 527f);

    volatile boolean agreed;
    volatile Runnable authorize;
    private long began;
    private final SharedPreferences boot;
    final VehicleCatalog catalog;
    volatile Runnable choose;
    private long clockTap;
    private UploadConfirmation confirmDown;
    private long confirmTime;
    Runnable consent;
    int cursor;
    Paints.Finish custom;
    private Runnable diagnosticConsentChangedInit;
    Runnable diagnosticConsentChanged;
    volatile boolean diagnostics;
    String draft;
    boolean dropdown;
    final String edition;
    Paints.Editor editor;
    volatile int finish;
    volatile boolean hd;
    volatile int mode;
    volatile VehicleEntry model;
    boolean models;
    volatile boolean night;
    volatile boolean onlineEnabled;
    volatile boolean open;
    volatile Paints.Finish paint;
    Paints paints;
    volatile String plate;
    SharedPreferences prefs;
    volatile Runnable refresh;
    Reports reports;
    float reveal;
    volatile int revision;
    boolean settingsPressed;
    private float start;
    private int systemNight;
    volatile CarState state = CarState.OFFLINE;
    volatile int theme;
    volatile boolean tipping;
    volatile boolean unlocked;
    private float x0;
    private float y0;
    private final Map<String, Paints> palettes = new HashMap();

    // New wallpaper-desktop UI state.
    volatile int tab;
    volatile boolean hudHidden;
    volatile boolean showClock = true;
    volatile boolean showDate = true;
    volatile boolean showStatus = true;
    volatile boolean showDock = true;
    volatile boolean showWeather = true;
    volatile boolean showTyreLabels = true;
    volatile int fpsMode;
    volatile int snowQuality = QUALITY_STANDARD;
    final int[] dockOrder = {0, 1, 2, 3, 4, 5};
    // Per-frame wheel label anchors written by TyreProjection on the render thread.
    final float[] tyreX = new float[4];
    final float[] tyreY = new float[4];
    final int[] tyreWheel = new int[4];
    final boolean[] tyreVisible = new boolean[4];
    int tyreLabelCount;
    long lastInteractionMs;
    private long lastRenderMs;
    private int pressedDock = PRESS_NONE;

    Desk(SharedPreferences sharedPreferences, VehicleCatalog vehicleCatalog) {
        this.diagnosticConsentChanged = () -> { };
        this.catalog = vehicleCatalog;
        this.edition = vehicleCatalog.edition;
        this.boot = sharedPreferences;
        this.theme = option(sharedPreferences, "theme", 0, SCENES.length);
        this.mode = option(sharedPreferences, "light", 0, MODES.length);
        this.model = vehicleCatalog.defaultModel;
        this.plate = "";
        this.fpsMode = FPS_AUTO;
        this.snowQuality = QUALITY_STANDARD;
        updateTime();
    }

    static float clockTop(int i) {
        return i * 0.127f;
    }

    static float clockSize(int i, int i2) {
        return Math.min(i2 * 0.076f, i * 0.068f);
    }

    static boolean isNight(int mode, int dayNightMode, int systemUiMode, int hour) {
        if (mode != 0) {
            return mode == 2;
        }
        if (dayNightMode == 32) {
            return true;
        }
        if (dayNightMode == 16) {
            return false;
        }
        if (systemUiMode == 32) {
            return true;
        }
        if (systemUiMode == 16) {
            return false;
        }
        return hour < 6 || hour >= 18;
    }

    static float noticeScale(int i, int i2, boolean z) {
        float widthScale = (i * 0.9f) / 592.0f;
        float heightRatio = z ? 0.66f : (i < i2 ? 0.47f : 0.36f);
        return Math.min(widthScale, (i2 * heightRatio) / 328.0f);
    }

    static float noticeTop(int i, int i2, boolean z) {
        float height = noticeScale(i, i2, z) * 328.0f;
        float centered = (i2 - height) * 0.5f;
        if (z) {
            return centered;
        }
        return Math.min(centered, (i2 * (i < i2 ? 0.68f : 0.62f)) - height);
    }

    private static int option(SharedPreferences preferences, String key, int fallback, int count) {
        int value = preferences.getInt(key, fallback);
        return (value < 0 || value >= count) ? fallback : value;
    }

    int panelWidth() {
        return (int) HudLayout.DRAWER_W;
    }

    int panelHeight(boolean viewer) {
        return (int) HudLayout.DRAWER_H;
    }

    boolean mainPanel() {
        return open && editor == null && draft == null && !diagnostics
                && (reports == null || reports.page == Reports.Page.NONE);
    }

    boolean editingPaint() {
        return editor != null;
    }

    boolean customAllowed() {
        return paints != null && paints != Paints.LEGACY;
    }

    boolean vehicleDetailAllowed() {
        return false;
    }

    String paintName() {
        return paint.name;
    }

    String keys() {
        if (cursor == 0) {
            return PROVINCES;
        }
        return cursor == 1 ? ABC : "0123456789ABCDEFGHJKLMNPQRSTUVWXYZ";
    }

    void loadPaints(AssetManager assetManager) {
        try {
            JSONObject json = new JSONObject(Assets.text(assetManager, "paints.json"));
            for (VehicleEntry entry : catalog.models) {
                if (json.has(entry.id)) {
                    palettes.put(entry.id, Paints.read(json.getJSONObject(entry.id)));
                }
            }
        } catch (IOException | IllegalArgumentException | JSONException unused) {
            Log.w("HanRender", "Invalid or missing paints.json; using original colours");
        }
    }

    private void restorePaint() {
        if (editor != null) {
            editor = null;
            updateTime();
        }
        Paints palette = palettes.getOrDefault(model.id, Paints.LEGACY);
        paints = palette;
        if (palette == Paints.LEGACY) {
            finish = option(prefs, "finish", 0, paints.colors.length);
            paint = paints.colors[finish];
            custom = null;
            return;
        }
        String prefix = "paint." + model.id;
        int legacyFinish = prefs.getInt("finish", -1);
        int defaultRgb = (legacyFinish < 0 || legacyFinish >= Paints.LEGACY.colors.length)
                ? paints.colors[paints.defaultIndex].rgb : Paints.LEGACY.colors[legacyFinish].rgb;
        int rgb = prefs.getInt(prefix, defaultRgb) & 0xFFFFFF;
        int index = paints.index(rgb);
        boolean chosenCustom = index < 0 || prefs.getBoolean(prefix + ".chosenCustom", false);
        PaintMaterial material = chosenCustom || prefs.contains(prefix + ".custom") ? PaintMaterial.LEGACY : PaintMaterial.DEFAULT;
        PaintMaterial storedMaterial = new PaintMaterial(
                prefs.getInt(prefix + ".rough100", material.rough),
                prefs.getInt(prefix + ".metal100", material.metal),
                prefs.getInt(prefix + ".coat100", material.coat));
        if (!chosenCustom) {
            rgb = prefs.getInt(prefix + ".custom", rgb);
        }
        custom = new Paints.Finish(rgb, storedMaterial);
        finish = chosenCustom ? paints.colors.length : index;
        paint = chosenCustom ? custom : paints.colors[index];
    }

    private void savePaint(int index) {
        finish = index;
        paint = index == paints.colors.length ? custom : paints.colors[index];
        SharedPreferences.Editor edit = prefs.edit();
        if (paints == Paints.LEGACY) {
            edit.putInt("finish", index);
        } else {
            String prefix = "paint." + model.id;
            edit.putInt(prefix, paint.rgb).putBoolean(prefix + ".chosenCustom", paint == custom);
            if (paint == custom && custom != null) {
                PaintMaterial material = custom.material;
                edit.putInt(prefix + ".custom", custom.rgb)
                        .putInt(prefix + ".rough100", material.rough)
                        .putInt(prefix + ".metal100", material.metal)
                        .putInt(prefix + ".coat100", material.coat);
            }
        }
        edit.apply();
    }

    synchronized boolean cancelPaint() {
        if (editor == null) {
            return false;
        }
        editor = null;
        paint = finish == paints.colors.length ? custom : paints.colors[finish];
        updateTime();
        revision++;
        return true;
    }

    synchronized void presented(VehicleEntry entry) {
        if (model == entry) {
            prefs.edit().putString("hanModel", entry.id).apply();
        }
    }

    synchronized boolean fallback(VehicleEntry entry) {
        VehicleEntry fallback = catalog.fallback(entry);
        if (fallback != null && model == entry) {
            model = fallback;
            restorePaint();
            revision++;
            prefs.edit().remove("hanModel").apply();
            return true;
        }
        return false;
    }

    static boolean splitReport(Reports.Page page) {
        return page == Reports.Page.UPDATE || page == Reports.Page.CHECK_FAILED || page == Reports.Page.FAILED;
    }

    synchronized void restore(SharedPreferences sharedPreferences) {
        prefs = sharedPreferences;
        model = catalog.selectable() ? catalog.restore(sharedPreferences.getString("hanModel", "")) : catalog.defaultModel;
        theme = option(sharedPreferences, "theme", 0, SCENES.length);
        int lightDefault = sharedPreferences.contains("night") ? (sharedPreferences.getBoolean("night", false) ? 2 : 1) : 0;
        mode = option(sharedPreferences, "light", lightDefault, MODES.length);
        restorePaint();
        showClock = sharedPreferences.getBoolean("showClock", true);
        showDate = sharedPreferences.getBoolean("showDate", true);
        showStatus = sharedPreferences.getBoolean("showStatus", true);
        showDock = sharedPreferences.getBoolean("showDock", true);
        showWeather = sharedPreferences.getBoolean("showWeather", true);
        showTyreLabels = sharedPreferences.getBoolean("showTyreLabels", true);
        hudHidden = sharedPreferences.getBoolean("hudHidden", false);
        tab = 0;
        fpsMode = option(sharedPreferences, "fpsMode", FPS_AUTO, 3);
        snowQuality = option(sharedPreferences, "snowQuality", QUALITY_STANDARD, 3);
        loadDockOrder(sharedPreferences.getString("dockOrder", "0,1,2,3,4,5"));
        WeatherPolicy.setParticleQuality(snowQuality);
        hd = sharedPreferences.getBoolean("hd", false);
        plate = sharedPreferences.getString("plate", "");
        rememberBackground();
        updateTime();
        onlineEnabled = prefs.getBoolean(CONSENT_KEY, false);
        agreed = prefs.contains(CONSENT_KEY);
        unlocked = true;
        revision++;
    }

    private void loadDockOrder(String value) {
        for (int i = 0; i < dockOrder.length; i++) {
            dockOrder[i] = i;
        }
        if (value == null) {
            return;
        }
        String[] parts = value.split(",");
        if (parts.length != dockOrder.length) {
            return;
        }
        boolean[] seen = new boolean[dockOrder.length];
        int[] parsed = new int[dockOrder.length];
        for (int i = 0; i < parts.length; i++) {
            try {
                int id = Integer.parseInt(parts[i].trim());
                if (id < 0 || id >= dockOrder.length || seen[id]) {
                    return;
                }
                parsed[i] = id;
                seen[id] = true;
            } catch (NumberFormatException returnDefault) {
                return;
            }
        }
        System.arraycopy(parsed, 0, dockOrder, 0, dockOrder.length);
    }

    private void persistDockOrder() {
        StringBuilder builder = new StringBuilder();
        for (int i = 0; i < dockOrder.length; i++) {
            if (i > 0) builder.append(',');
            builder.append(dockOrder[i]);
        }
        prefs.edit().putString("dockOrder", builder.toString()).apply();
    }

    private void rememberBackground() {
        boot.edit().putInt("theme", theme).putInt("light", mode).apply();
    }

    synchronized void updateTime(int uiMode) {
        systemNight = uiMode & 48;
        updateTime();
    }

    synchronized void updateVehicle(CarState carState) {
        CarState previous = state;
        boolean modeChanged = previous.dayNightMode != carState.dayNightMode;
        state = carState;
        if (modeChanged) {
            updateTime();
        } else if (!previous.sameStatus(carState) || !previous.sameReadings(carState)) {
            revision++;
        }
    }

    private void updateTime() {
        night = editor != null ? editor.night
                : isNight(mode, state.dayNightMode, systemNight, Calendar.getInstance().get(Calendar.HOUR_OF_DAY));
        revision++;
    }

    String image() {
        return image(theme, night);
    }

    static String image(int theme, boolean night) {
        String prefix = theme == 1 ? "autumn-" : theme == 2 ? "winter-" : "";
        return prefix + (night ? "night" : "day") + ".jpg";
    }

    float left(int w, int h, boolean viewer) {
        float scale = HudLayout.scale(w, h);
        return Math.max(0f, w - (HudLayout.DRAWER_MARGIN + HudLayout.DRAWER_W) * scale);
    }

    float visibleLeft(int w, int h, boolean viewer) {
        float scale = HudLayout.scale(w, h);
        return left(w, h, viewer) - (80f * scale * (1f - reveal));
    }

    float panelScale(int w, int h, boolean viewer) {
        return HudLayout.scale(w, h);
    }

    float panelTop(int w, int h, boolean viewer) {
        return HudLayout.DRAWER_MARGIN * HudLayout.scale(w, h);
    }

    static float swatchX(int index) {
        return ((index + 0.5f) * 53f) + 24f;
    }

    static float settingsScale(int w, int h) {
        return HudLayout.scale(w, h);
    }

    static float scale(int w, int h) {
        return HudLayout.scale(w, h);
    }

    static float settingsY(int h) {
        return HudLayout.BASE_H - HudLayout.MARGIN - 27f;
    }

    synchronized boolean dismissTip() {
        if (!tipping) {
            return false;
        }
        tipping = false;
        revision++;
        return true;
    }

    synchronized void panel(boolean open) {
        tipping = false;
        if (editor != null) {
            cancelPaint();
        }
        if (reports != null) {
            reports.dismiss();
        }
        confirmDown = null;
        this.open = open;
        dropdown = false;
        models = false;
        draft = null;
        diagnostics = false;
        start = reveal;
        began = SystemClock.uptimeMillis();
        revision++;
    }

    private void openTab(int tab) {
        this.tab = Math.max(0, Math.min(3, tab));
        panel(true);
    }

    synchronized boolean animate(long timeMs) {
        if (began == 0L) {
            return false;
        }
        float progress = Math.max(0f, Math.min(1f, (timeMs - began) / 350f));
        float eased = progress * progress * (3f - 2f * progress);
        float target = open ? 1f : 0f;
        reveal = start + (target - start) * eased;
        if (timeMs - began >= 350L) {
            began = 0L;
            reveal = target;
            return false;
        }
        return true;
    }

    /** Auto/30/60 fps gate called from RenderSlot.onDisplayFrame. */
    synchronized boolean shouldSkipFrame(long frameMs) {
        if (fpsMode == FPS_60) {
            lastRenderMs = frameMs;
            return false;
        }
        boolean highRate = fpsMode == FPS_AUTO
                && (open || diagnostics || editor != null || draft != null
                || (reports != null && reports.page != Reports.Page.NONE)
                || frameMs - lastInteractionMs < 1800L);
        if (highRate) {
            lastRenderMs = frameMs;
            return false;
        }
        if (lastRenderMs != 0L && frameMs - lastRenderMs < 31L) {
            return true;
        }
        lastRenderMs = frameMs;
        return false;
    }

    String sceneStatusText() {
        String scene = SCENES[Math.max(0, Math.min(SCENES.length - 1, theme))];
        return scene + (night ? " · 夜间" : " · 白天");
    }

    String weatherTitle() {
        if (theme == 2) return "降雪";
        if (theme == 1) return "深秋 · 晴";
        return "晴朗";
    }

    String vehicleStatusText() {
        CarState carState = state;
        if (carState.online) return "车况在线 · " + carState.count + " 项";
        return carState.canRequest ? "等待只读授权" : "车况离线";
    }

    private void markInteraction() {
        lastInteractionMs = SystemClock.uptimeMillis();
    }

    private void toggleBoolean(String key, boolean value) {
        prefs.edit().putBoolean(key, value).apply();
    }

    synchronized boolean touch(MotionEvent event, int w, int h, boolean viewer, boolean tyres) {
        int action = event.getActionMasked();
        float px = event.getX();
        float py = event.getY();
        markInteraction();
        if (agreed && reports != null && reports.notices != null && reports.notices.active != null) {
            reports.notices.touch(event, w, h, viewer);
            return true;
        }
        float scale = HudLayout.scale(w, h);
        float vx = px / scale;
        float vy = py / scale;
        float vw = HudLayout.vw(w, h);

        if (!agreed) {
            if (action == MotionEvent.ACTION_DOWN) {
                x0 = px;
                y0 = py;
            }
            if (action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_POINTER_DOWN
                    || (action == MotionEvent.ACTION_MOVE && Math.hypot(px - x0, py - y0) >= 18.0d)) {
                x0 = Float.NaN;
            }
            if (action == MotionEvent.ACTION_UP && Math.hypot(px - x0, py - y0) < 18.0d) {
                float ns = noticeScale(w, h, viewer);
                float nt = noticeTop(w, h, viewer);
                float nx = ((px - w * 0.5f) / ns) + 296f;
                float ny = (py - nt) / ns;
                float sx = ((x0 - w * 0.5f) / ns) + 296f;
                float sy = (y0 - nt) / ns;
                if (AGREE.contains(nx, ny) && AGREE.contains(sx, sy)) {
                    onlineEnabled = true;
                    prefs.edit().putBoolean(CONSENT_KEY, true).apply();
                    agreed = true;
                    revision++;
                    if (consent != null) consent.run();
                }
            }
            return true;
        }

        if (action == MotionEvent.ACTION_DOWN) {
            x0 = px;
            y0 = py;
            confirmDown = null;
            if (open && reports != null) {
                UploadConfirmation prompt = diagnostics ? reports.prompt() : null;
                if (prompt != null && prompt.accepts(event.getEventTime())) {
                    RectF card = HudLayout.modal(vw, 476f);
                    if (UPLOAD_SEND.contains(vx - card.left, vy - card.top)) {
                        confirmDown = prompt;
                        confirmTime = event.getEventTime();
                    }
                }
            }
        }
        boolean moved = Math.hypot(px - x0, py - y0) >= 18.0d;

        if (open) {
            if (reports != null && reports.page != Reports.Page.NONE) {
                return reportTouch(action, event, vx, vy, vw, moved);
            }
            if (diagnostics) {
                if (action == MotionEvent.ACTION_UP && !moved) diagnosticsTap(vx, vy, vw);
                return true;
            }
            if (draft != null) {
                if (action == MotionEvent.ACTION_UP && !moved) edit(vx, vy, vw);
                return true;
            }
            if (editor != null) {
                return paintTouch(event, action, px, py, vx, vy, vw, moved);
            }
            if (action == MotionEvent.ACTION_UP && !moved) {
                settingsTap(vx, vy, vw, viewer);
            }
            return true;
        }

        if (hudHidden) {
            if (action == MotionEvent.ACTION_DOWN) {
                if (HudLayout.restorePill(vw).contains(vx, vy)) {
                    pressedDock = PRESS_RESTORE;
                    return true;
                }
                return false;
            }
            if (pressedDock == PRESS_RESTORE) {
                if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    pressedDock = PRESS_NONE;
                    if (action == MotionEvent.ACTION_UP && !moved) {
                        hudHidden = false;
                        toggleBoolean("hudHidden", false);
                        revision++;
                    }
                }
                return true;
            }
            return false;
        }

        // Home screen: only UI chrome consumes touches; the rest goes to Orbit.
        if (action == MotionEvent.ACTION_DOWN) {
            pressedDock = PRESS_NONE;
            int slot = dockSlotAt(vx, vy, vw);
            if (slot >= 0) {
                pressedDock = slot;
                settingsPressed = true;
                return true;
            }
            if (!showDock && HudLayout.fallbackSettings(vw).contains(vx, vy)) {
                pressedDock = PRESS_FALLBACK;
                settingsPressed = true;
                return true;
            }
            if (showDock) {
                if (HudLayout.miniPrev(vw).contains(vx, vy)) {
                    pressedDock = PRESS_MINI_PREV;
                    settingsPressed = true;
                    return true;
                }
                if (HudLayout.miniCenter(vw).contains(vx, vy)) {
                    pressedDock = PRESS_MINI_CENTER;
                    settingsPressed = true;
                    return true;
                }
                if (HudLayout.miniNext(vw).contains(vx, vy)) {
                    pressedDock = PRESS_MINI_NEXT;
                    settingsPressed = true;
                    return true;
                }
                if (HudLayout.miniCard(vw).contains(vx, vy)) {
                    pressedDock = PRESS_MINI_CARD;
                    settingsPressed = true;
                    return true;
                }
            }
            if (showStatus && HudLayout.topStatusRect(vw).contains(vx, vy)) {
                pressedDock = PRESS_TOP_STATUS;
                settingsPressed = true;
                return true;
            }
            if (HudLayout.clockRect(vw).contains(vx, vy)
                    || (showWeather && HudLayout.statusRect(vw).contains(vx, vy))) {
                pressedDock = PRESS_CLOCK;
                settingsPressed = true;
                return true;
            }
            return false;
        }
        if (pressedDock != PRESS_NONE) {
            if (action == MotionEvent.ACTION_UP) {
                int code = pressedDock;
                pressedDock = PRESS_NONE;
                settingsPressed = false;
                if (!moved) {
                    if (code >= 0) {
                        activateDockSlot(code);
                    } else if (code == PRESS_FALLBACK || code == PRESS_CLOCK || code == PRESS_MINI_CARD) {
                        openTab(TAB_SCENE);
                    } else if (code == PRESS_TOP_STATUS) {
                        openDiagnostics();
                    } else if (code == PRESS_MINI_PREV) {
                        cycleTheme(-1);
                    } else if (code == PRESS_MINI_NEXT) {
                        cycleTheme(1);
                    } else if (code == PRESS_MINI_CENTER) {
                        toggleDayNight();
                    }
                    if (reports != null) reports.settings();
                    revision++;
                }
                return true;
            }
            if (action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_POINTER_DOWN) {
                pressedDock = PRESS_NONE;
                settingsPressed = false;
                return true;
            }
            return true;
        }
        return false;
    }

    private void cycleTheme(int delta) {
        theme = (theme + delta + SCENES.length) % SCENES.length;
        prefs.edit().putInt("theme", theme).apply();
        rememberBackground();
        updateTime();
    }

    private void toggleDayNight() {
        mode = night ? 1 : 2;
        prefs.edit().putInt("light", mode).apply();
        rememberBackground();
        updateTime();
    }

    private int dockSlotAt(float vx, float vy, float vw) {
        if (!showDock) {
            return -1;
        }
        for (int slot = 0; slot < dockOrder.length; slot++) {
            if (HudLayout.dockItem(vw, dockOrder.length, slot).contains(vx, vy)) {
                return slot;
            }
        }
        return -1;
    }

    private void activateDockSlot(int slot) {
        int id = dockOrder[slot];
        if (id >= 0 && id <= 3) {
            openTab(id);
        } else if (id == 4) {
            openDiagnostics();
        } else if (id == 5) {
            hudHidden = true;
            toggleBoolean("hudHidden", true);
            panel(false);
        }
    }

    private void openDiagnostics() {
        tab = TAB_SYSTEM;
        panel(true);
        diagnostics = true;
        revision++;
    }

    private void settingsTap(float vx, float vy, float vw, boolean viewer) {
        RectF drawer = HudLayout.drawer(vw);
        if (!drawer.contains(vx, vy)) {
            panel(false);
            return;
        }
        if (HudLayout.closeRect(vw).contains(vx, vy)) {
            panel(false);
            return;
        }
        for (int i = 0; i < 4; i++) {
            if (HudLayout.tabRect(vw, i).contains(vx, vy)) {
                tab = i;
                revision++;
                return;
            }
        }
        switch (tab) {
            case TAB_SCENE:
                sceneTabTap(vx, vy, vw, viewer);
                break;
            case TAB_LOOK:
                lookTabTap(vx, vy, vw);
                break;
            case TAB_WIDGETS:
                widgetsTabTap(vx, vy, vw);
                break;
            case TAB_SYSTEM:
                systemTabTap(vx, vy, vw);
                break;
            default:
                break;
        }
        if (reports != null) {
            reports.interaction();
        }
        revision++;
    }

    private void sceneTabTap(float vx, float vy, float vw, boolean viewer) {
        for (int i = 0; i < SCENES.length; i++) {
            if (HudLayout.wallpaperCard(vw, i).contains(vx, vy)) {
                theme = i;
                prefs.edit().putInt("theme", theme).apply();
                rememberBackground();
                updateTime();
                return;
            }
        }
        if (HudLayout.bottomSeg(vw, 232f).contains(vx, vy)) {
            mode = HudLayout.segmentAt(HudLayout.bottomSeg(vw, 232f), vx, 3);
            prefs.edit().putInt("light", mode).apply();
            updateTime();
            rememberBackground();
            return;
        }
        if (HudLayout.bottomSeg(vw, 322f).contains(vx, vy)) {
            hd = HudLayout.segmentAt(HudLayout.bottomSeg(vw, 322f), vx, 2) == 0;
            prefs.edit().putBoolean("hd", hd).apply();
            return;
        }
        if (HudLayout.applyWallpaper(vw).contains(vx, vy) && choose != null) {
            panel(false);
            choose.run();
        }
    }

    private void lookTabTap(float vx, float vy, float vw) {
        int colorCount = paints.colors.length;
        int swatchCount = colorCount + (customAllowed() ? 1 : 0);
        for (int i = 0; i < swatchCount; i++) {
            if (!HudLayout.swatchCell(vw, i).contains(vx, vy)) continue;
            if (i < colorCount) {
                savePaint(i);
                updateTime();
            } else if (custom != null) {
                savePaint(colorCount);
                updateTime();
            } else {
                Paints.Editor e = new Paints.Editor(paint, night);
                editor = e;
                paint = e.preview;
            }
            return;
        }
        if (customAllowed() && HudLayout.customPaintButton(vw).contains(vx, vy)) {
            Paints.Editor e = new Paints.Editor(paint, night);
            editor = e;
            paint = e.preview;
            return;
        }
        if (HudLayout.plateEditButton(vw).contains(vx, vy)) {
            String current = plate == null ? "" : plate;
            String padded = current.length() >= 8 ? current.substring(0, 8) : current + "        ".substring(current.length());
            draft = padded;
            cursor = 0;
            return;
        }
        if (HudLayout.plateClearButton(vw).contains(vx, vy)) {
            plate = "";
            prefs.edit().putString("plate", "").apply();
            return;
        }
    }

    private void widgetsTabTap(float vx, float vy, float vw) {
        for (int i = 0; i < 6; i++) {
            RectF row = HudLayout.widgetRow(vw, i);
            if (!row.contains(vx, vy)) continue;
            if (i == 0) {
                showClock = !showClock;
                toggleBoolean("showClock", showClock);
            } else if (i == 1) {
                showDate = !showDate;
                toggleBoolean("showDate", showDate);
            } else if (i == 2) {
                showStatus = !showStatus;
                toggleBoolean("showStatus", showStatus);
            } else if (i == 3) {
                showWeather = !showWeather;
                toggleBoolean("showWeather", showWeather);
            } else if (i == 4) {
                showDock = !showDock;
                toggleBoolean("showDock", showDock);
            } else {
                showTyreLabels = !showTyreLabels;
                toggleBoolean("showTyreLabels", showTyreLabels);
            }
            return;
        }
        for (int i = 0; i < dockOrder.length; i++) {
            if (HudLayout.dockOrderButton(vw, i, true).contains(vx, vy) && i > 0) {
                int tmp = dockOrder[i - 1];
                dockOrder[i - 1] = dockOrder[i];
                dockOrder[i] = tmp;
                persistDockOrder();
                return;
            }
            if (HudLayout.dockOrderButton(vw, i, false).contains(vx, vy) && i < dockOrder.length - 1) {
                int tmp = dockOrder[i + 1];
                dockOrder[i + 1] = dockOrder[i];
                dockOrder[i] = tmp;
                persistDockOrder();
                return;
            }
        }
    }

    private void systemTabTap(float vx, float vy, float vw) {
        if (HudLayout.bottomSeg(vw, 34f).contains(vx, vy)) {
            fpsMode = HudLayout.segmentAt(HudLayout.bottomSeg(vw, 34f), vx, 3);
            prefs.edit().putInt("fpsMode", fpsMode).apply();
            return;
        }
        if (HudLayout.bottomSeg(vw, 118f).contains(vx, vy)) {
            snowQuality = HudLayout.segmentAt(HudLayout.bottomSeg(vw, 118f), vx, 3);
            prefs.edit().putInt("snowQuality", snowQuality).apply();
            WeatherPolicy.setParticleQuality(snowQuality);
            return;
        }
        if (HudLayout.updateButton(vw).contains(vx, vy)) {
            if (reports != null) reports.check();
            return;
        }
        if (HudLayout.diagnosticsButton(vw).contains(vx, vy)) {
            diagnostics = true;
        }
    }

    private boolean reportTouch(int action, MotionEvent event, float vx, float vy, float vw, boolean moved) {
        RectF card = HudLayout.modal(vw, 476f);
        float lx = vx - card.left;
        float ly = vy - card.top;
        if (diagnostics && Reports.awaitingUpload(reports.page)) {
            if (action == MotionEvent.ACTION_UP && !moved) {
                if (UPLOAD_CANCEL.contains(lx, ly)) {
                    reports.dismiss();
                } else if (UPLOAD_SEND.contains(lx, ly) && confirmDown != null) {
                    reports.confirmUpload(confirmDown, confirmTime);
                }
            }
            if (action == MotionEvent.ACTION_UP) confirmDown = null;
            return true;
        }
        if (action == MotionEvent.ACTION_UP && !moved) {
            if (ly < 80f && lx > 357f) {
                reports.dismiss();
                return true;
            }
            if (!diagnostics && lx >= 65f && lx <= 379f && ly >= 210f && ly < 264f) {
                reports.openLink(Reports.WEBSITE);
                return true;
            }
            if (splitReport(reports.page)) {
                if (UPLOAD_CANCEL.contains(lx, ly)) {
                    reports.dismiss();
                } else if (UPLOAD_SEND.contains(lx, ly)) {
                    reports.action();
                }
            } else if (REPORT_DONE.contains(lx, ly)) {
                reports.action();
            }
        }
        return true;
    }

    private void diagnosticsTap(float vx, float vy, float vw) {
        RectF card = HudLayout.modal(vw, 476f);
        float lx = vx - card.left;
        float ly = vy - card.top;
        if (ly < 80f) {
            if (lx > 359f) {
                panel(false);
            } else {
                diagnostics = false;
                revision++;
            }
            return;
        }
        if (ly < 387f || ly > 454f) {
            return;
        }
        if (lx < (state.canRequest ? 147f : 216f)) {
            if (refresh != null) refresh.run();
        } else if (!state.canRequest || lx < 275f) {
            if (reports != null) reports.prepare();
        } else if (authorize != null) {
            authorize.run();
        }
    }

    private void edit(float vx, float vy, float vw) {
        RectF card = HudLayout.modal(vw, 560f);
        float fx = vx - card.left;
        float fy = vy - card.top;
        if (fy < 80f) {
            if (fx > 364f) draft = null;
            return;
        }
        if (fy >= 92f && fy < 155f && fx >= 26f && fx < 418f) {
            cursor = Math.max(0, Math.min(7, (int) ((fx - 26f) / 49f)));
            return;
        }
        if (fy >= 182f && fy < 452f && fx >= 21f && fx < 420f) {
            int index = (((int) ((fy - 182f) / 54f)) * 7) + ((int) ((fx - 21f) / 57f));
            String available = keys();
            if (index >= 0 && index < available.length() && draft != null && draft.length() == 8) {
                draft = draft.substring(0, cursor) + available.charAt(index) + draft.substring(cursor + 1);
                cursor = Math.min(7, cursor + 1);
                revision++;
            }
            return;
        }
        if (PLATE_CANCEL.contains(fx, fy)) {
            draft = null;
            revision++;
        } else if (PLATE_SAVE.contains(fx, fy) && draft != null && draft.indexOf(' ') == -1) {
            plate = draft;
            draft = null;
            prefs.edit().putString("plate", plate).putString("lastNumber", plate).apply();
            revision++;
        }
    }

    private boolean paintTouch(MotionEvent event, int action, float px, float py,
                               float vx, float vy, float vw, boolean moved) {
        RectF card = HudLayout.modal(vw, 560f);
        float fx = vx - card.left;
        float fy = vy - card.top;
        if (action == MotionEvent.ACTION_DOWN) {
            editor.begin(fx, fy);
            if (editor.comparing) {
                paint = editor.shown();
                revision++;
            }
            return true;
        }
        if (editor.comparing) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL
                    || action == MotionEvent.ACTION_POINTER_DOWN) {
                editor.comparing = false;
                paint = editor.preview;
                x0 = Float.NaN;
                revision++;
            }
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            if (editor.drag != 0) {
                editor.move(fx, fy);
                if (paint != editor.preview) {
                    paint = editor.preview;
                    revision++;
                }
            }
            return true;
        }
        if (action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_POINTER_DOWN) {
            editor.drag = 0;
            x0 = Float.NaN;
            return true;
        }
        if (action == MotionEvent.ACTION_UP) {
            if (editor.drag != 0) {
                editor.drag = 0;
                paint = editor.preview;
                if (reports != null) reports.interaction();
                revision++;
                return true;
            }
            if (!moved) {
                editPaintTap(fx, fy);
                revision++;
            }
        }
        return true;
    }

    private void editPaintTap(float fx, float fy) {
        if (fx < 0f || fx > 444f || fy < 0f || fy > 560f || (fy < 72f && fx > 357f)) {
            cancelPaint();
            return;
        }
        if (fy >= 18f && fy < 70f && fx >= 197f && fx < 353f) {
            editor.night = fx >= 275f;
            updateTime();
            return;
        }
        if (fy >= 76f && fy < 128f && fx >= 28f && fx < 416f) {
            editor.material = fx >= 222f;
            return;
        }
        if (PAINT_CANCEL.contains(fx, fy)) {
            cancelPaint();
            return;
        }
        if (PAINT_SAVE.contains(fx, fy)) {
            custom = editor.preview;
            editor = null;
            savePaint(paints.colors.length);
            updateTime();
            return;
        }
        if (editor.material) {
            int preset = Paints.Editor.presetAt(fx, fy);
            if (preset >= 0 && preset < PaintMaterial.PRESETS.length) {
                editor.apply(editor.preview.material.preset(PaintMaterial.PRESETS[preset]));
            } else if (fy >= 425f && fy < 477f && fx >= 250f && fx < 416f) {
                editor.apply(PaintMaterial.DEFAULT);
            }
            paint = editor.preview;
            return;
        }
        if (fy >= 309f && fy <= 360f && fx >= 56f && fx < 320f) {
            editor.cursor = Math.max(0, Math.min(5, (int) ((fx - 56f) / 44f)));
            return;
        }
        if (fy >= 367f && fy < 473f && fx >= 24f && fx < 416f) {
            editor.key((((int) ((fy - 367f) / 53f)) * 8) + ((int) ((fx - 24f) / 49f)));
            paint = editor.preview;
        }
    }
}
