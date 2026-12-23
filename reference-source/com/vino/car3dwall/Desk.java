package com.vino.car3dwall;

import android.content.SharedPreferences;
import android.content.res.AssetManager;
import android.graphics.RectF;
import android.os.SystemClock;
import android.util.Log;
import android.view.MotionEvent;
import java.io.IOException;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Desk {
    static final String ABC = "ABCDEFGHJKLMNPQRSTUVWXYZ";
    static final String CONSENT_KEY = "usageNoticeV2";
    static final int FPS_30 = 1;
    static final int FPS_60 = 2;
    static final int FPS_AUTO = 0;
    static final int H = 560;
    static final String LETTERS = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼ABCDEFGHJKLMNPQRSTUVWXYZ0123456789";
    static final int NOTICE_H = 328;
    static final int NOTICE_W = 592;
    static final String NUM = "0123456789";
    private static final int PRESS_CLOCK = -3;
    private static final int PRESS_FALLBACK = -2;
    private static final int PRESS_MINI_CARD = -8;
    private static final int PRESS_MINI_CENTER = -6;
    private static final int PRESS_MINI_NEXT = -7;
    private static final int PRESS_MINI_PREV = -5;
    private static final int PRESS_NONE = -1;
    private static final int PRESS_RESTORE = -4;
    private static final int PRESS_TOP_STATUS = -9;
    static final String PROVINCES = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼";
    static final int QUALITY_HIGH = 2;
    static final int QUALITY_LOW = 0;
    static final int QUALITY_STANDARD = 1;
    static final int TAB_LOOK = 1;
    static final int TAB_SCENE = 0;
    static final int TAB_SYSTEM = 3;
    static final int TAB_WIDGETS = 2;
    static final int W = 444;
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
    volatile boolean diagnostics;
    String draft;
    boolean dropdown;
    final String edition;
    Paints.Editor editor;
    volatile int finish;
    volatile int fpsMode;
    volatile boolean hd;
    volatile boolean hudHidden;
    long lastInteractionMs;
    private long lastRenderMs;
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
    volatile int snowQuality;
    private float start;
    private int systemNight;
    volatile int tab;
    volatile int theme;
    volatile boolean tipping;
    int tyreLabelCount;
    volatile boolean unlocked;
    private float x0;
    private float y0;
    static final String[] MODES = {"自动", "白天", "黑夜"};
    static final String[] SCENES = {"默认", "深秋金韵", "冬日极光"};
    static final String[] DOCK_NAMES = {"壁纸", "外观", "组件", "系统", "车况", "隐藏"};
    static final RectF AGREE = new RectF(34.0f, 252.0f, 558.0f, 304.0f);
    static final RectF UPLOAD_CANCEL = new RectF(26.0f, 373.0f, 216.0f, 428.0f);
    static final RectF UPLOAD_SEND = new RectF(228.0f, 373.0f, 418.0f, 428.0f);
    static final RectF REPORT_DONE = new RectF(26.0f, 373.0f, 418.0f, 428.0f);
    static final RectF PAINT_CANCEL = new RectF(28.0f, 492.0f, 216.0f, 544.0f);
    static final RectF PAINT_SAVE = new RectF(228.0f, 492.0f, 416.0f, 544.0f);
    static final RectF PLATE_CANCEL = new RectF(28.0f, 475.0f, 216.0f, 527.0f);
    static final RectF PLATE_SAVE = new RectF(228.0f, 475.0f, 416.0f, 527.0f);
    volatile CarState state = CarState.OFFLINE;
    private final Map<String, Paints> palettes = new HashMap();
    volatile boolean showClock = true;
    volatile boolean showDate = true;
    volatile boolean showStatus = true;
    volatile boolean showDock = true;
    volatile boolean showWeather = true;
    volatile boolean showTyreLabels = true;
    final int[] dockOrder = {0, 1, 2, TAB_SYSTEM, 4, 5};
    final float[] tyreX = new float[4];
    final float[] tyreY = new float[4];
    final int[] tyreWheel = new int[4];
    final boolean[] tyreVisible = new boolean[4];
    private int pressedDock = PRESS_NONE;
    Runnable diagnosticConsentChanged = new Runnable() { // from class: com.vino.car3dwall.Desk$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            Desk.lambda$new$0();
        }
    };

    static float clockTop(int i) {
        return i * 0.127f;
    }

    static boolean isNight(int i, int i2, int i3, int i4) {
        if (i != 0) {
            return i == 2;
        }
        if (i2 == 32) {
            return true;
        }
        if (i2 == 16) {
            return false;
        }
        if (i3 == 32) {
            return true;
        }
        if (i3 == 16) {
            return false;
        }
        return i4 < 6 || i4 >= 18;
    }

    static /* synthetic */ void lambda$new$0() {
    }

    static float settingsY(int i) {
        return 661.0f;
    }

    static float swatchX(int i) {
        return ((i + 0.5f) * 53.0f) + 24.0f;
    }

    int panelHeight(boolean z) {
        return 684;
    }

    int panelWidth() {
        return 500;
    }

    boolean vehicleDetailAllowed() {
        return false;
    }

    Desk(SharedPreferences sharedPreferences, VehicleCatalog vehicleCatalog) {
        this.snowQuality = 1;
        this.catalog = vehicleCatalog;
        Objects.requireNonNull(vehicleCatalog);
        this.edition = "";
        this.boot = sharedPreferences;
        this.theme = option(sharedPreferences, "theme", 0, SCENES.length);
        this.mode = option(sharedPreferences, "light", 0, MODES.length);
        this.model = vehicleCatalog.defaultModel;
        this.plate = "";
        this.fpsMode = 0;
        this.snowQuality = 1;
        updateTime();
    }

    static float clockSize(int i, int i2) {
        return Math.min(i2 * 0.076f, i * 0.068f);
    }

    static float noticeScale(int i, int i2, boolean z) {
        float f;
        float f2 = (i * 0.9f) / 592.0f;
        if (z) {
            f = 0.66f;
        } else {
            f = i < i2 ? 0.47f : 0.36f;
        }
        return Math.min(f2, (i2 * f) / 328.0f);
    }

    static float noticeTop(int i, int i2, boolean z) {
        float fNoticeScale = noticeScale(i, i2, z) * 328.0f;
        float f = i2;
        float f2 = (f - fNoticeScale) * 0.5f;
        if (z) {
            return f2;
        }
        return Math.min(f2, (f * (i < i2 ? 0.68f : 0.62f)) - fNoticeScale);
    }

    private static int option(SharedPreferences sharedPreferences, String str, int i, int i2) {
        int i3 = sharedPreferences.getInt(str, i);
        return (i3 < 0 || i3 >= i2) ? i : i3;
    }

    boolean mainPanel() {
        if (!this.open || this.editor != null || this.draft != null || this.diagnostics) {
            return false;
        }
        Reports reports = this.reports;
        return reports == null || reports.page == Reports.Page.NONE;
    }

    boolean editingPaint() {
        return this.editor != null;
    }

    boolean customAllowed() {
        Paints paints = this.paints;
        return (paints == null || paints == Paints.LEGACY) ? false : true;
    }

    String paintName() {
        return this.paint.name;
    }

    String keys() {
        int i = this.cursor;
        if (i == 0) {
            return PROVINCES;
        }
        return i == 1 ? ABC : "0123456789ABCDEFGHJKLMNPQRSTUVWXYZ";
    }

    void loadPaints(AssetManager assetManager) {
        try {
            JSONObject jSONObject = new JSONObject(Assets.text(assetManager, "paints.json"));
            for (VehicleEntry vehicleEntry : this.catalog.models) {
                Objects.requireNonNull(vehicleEntry);
                if (jSONObject.has("")) {
                    Map<String, Paints> map = this.palettes;
                    Objects.requireNonNull(vehicleEntry);
                    Objects.requireNonNull(vehicleEntry);
                    map.put("", Paints.read(jSONObject.getJSONObject("")));
                }
            }
        } catch (IOException | IllegalArgumentException | JSONException unused) {
            Log.w("HanRender", "Invalid or missing paints.json; using original colours");
        }
    }

    private void restorePaint() {
        if (this.editor != null) {
            this.editor = null;
            updateTime();
        }
        Map<String, Paints> map = this.palettes;
        Objects.requireNonNull(this.model);
        Paints orDefault = map.getOrDefault("", Paints.LEGACY);
        this.paints = orDefault;
        if (orDefault == Paints.LEGACY) {
            this.finish = option(this.prefs, "finish", 0, this.paints.colors.length);
            this.paint = this.paints.colors[this.finish];
            this.custom = null;
            return;
        }
        Objects.requireNonNull(this.model);
        int i = this.prefs.getInt("finish", PRESS_NONE);
        int i2 = this.prefs.getInt("paint.", ((i < 0 || i >= Paints.LEGACY.colors.length) ? this.paints.colors[this.paints.defaultIndex] : Paints.LEGACY.colors[i]).rgb) & 16777215;
        int iIndex = this.paints.index(i2);
        boolean z = iIndex < 0 || this.prefs.getBoolean("paint..chosenCustom", false);
        PaintMaterial paintMaterial = (z || this.prefs.contains("paint..custom")) ? PaintMaterial.LEGACY : PaintMaterial.DEFAULT;
        PaintMaterial paintMaterial2 = new PaintMaterial(this.prefs.getInt("paint..rough100", paintMaterial.rough), this.prefs.getInt("paint..metal100", paintMaterial.metal), this.prefs.getInt("paint..coat100", paintMaterial.coat));
        if (!z) {
            i2 = this.prefs.getInt("paint..custom", i2);
        }
        this.custom = new Paints.Finish(i2, paintMaterial2);
        this.finish = z ? this.paints.colors.length : iIndex;
        this.paint = z ? this.custom : this.paints.colors[iIndex];
    }

    private void savePaint(int i) {
        this.finish = i;
        this.paint = i == this.paints.colors.length ? this.custom : this.paints.colors[i];
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        if (this.paints == Paints.LEGACY) {
            editorEdit.putInt("finish", i);
        } else {
            Objects.requireNonNull(this.model);
            editorEdit.putInt("paint.", this.paint.rgb).putBoolean("paint..chosenCustom", this.paint == this.custom);
            Paints.Finish finish = this.paint;
            Paints.Finish finish2 = this.custom;
            if (finish == finish2 && finish2 != null) {
                PaintMaterial paintMaterial = finish2.material;
                editorEdit.putInt("paint..custom", this.custom.rgb).putInt("paint..rough100", paintMaterial.rough).putInt("paint..metal100", paintMaterial.metal).putInt("paint..coat100", paintMaterial.coat);
            }
        }
        editorEdit.apply();
    }

    synchronized boolean cancelPaint() {
        if (this.editor == null) {
            return false;
        }
        this.editor = null;
        this.paint = this.finish == this.paints.colors.length ? this.custom : this.paints.colors[this.finish];
        updateTime();
        this.revision++;
        return true;
    }

    synchronized void presented(VehicleEntry vehicleEntry) {
        if (this.model == vehicleEntry) {
            SharedPreferences.Editor editorEdit = this.prefs.edit();
            Objects.requireNonNull(vehicleEntry);
            editorEdit.putString("hanModel", "").apply();
        }
    }

    synchronized boolean fallback(VehicleEntry vehicleEntry) {
        VehicleEntry vehicleEntryFallback = this.catalog.fallback(vehicleEntry);
        if (vehicleEntryFallback == null || this.model != vehicleEntry) {
            return false;
        }
        this.model = vehicleEntryFallback;
        restorePaint();
        this.revision++;
        this.prefs.edit().remove("hanModel").apply();
        return true;
    }

    static boolean splitReport(Reports.Page page) {
        return page == Reports.Page.UPDATE || page == Reports.Page.CHECK_FAILED || page == Reports.Page.FAILED;
    }

    synchronized void restore(SharedPreferences sharedPreferences) {
        int i;
        this.prefs = sharedPreferences;
        this.model = this.catalog.selectable() ? this.catalog.restore(sharedPreferences.getString("hanModel", "")) : this.catalog.defaultModel;
        this.theme = option(sharedPreferences, "theme", 0, SCENES.length);
        if (sharedPreferences.contains("night")) {
            i = sharedPreferences.getBoolean("night", false) ? 2 : 1;
        } else {
            i = 0;
        }
        this.mode = option(sharedPreferences, "light", i, MODES.length);
        restorePaint();
        this.showClock = sharedPreferences.getBoolean("showClock", true);
        this.showDate = sharedPreferences.getBoolean("showDate", true);
        this.showStatus = sharedPreferences.getBoolean("showStatus", true);
        this.showDock = sharedPreferences.getBoolean("showDock", true);
        this.showWeather = sharedPreferences.getBoolean("showWeather", true);
        this.showTyreLabels = sharedPreferences.getBoolean("showTyreLabels", true);
        this.hudHidden = sharedPreferences.getBoolean("hudHidden", false);
        this.tab = 0;
        this.fpsMode = option(sharedPreferences, "fpsMode", 0, TAB_SYSTEM);
        this.snowQuality = option(sharedPreferences, "snowQuality", 1, TAB_SYSTEM);
        loadDockOrder(sharedPreferences.getString("dockOrder", "0,1,2,3,4,5"));
        WeatherPolicy.setParticleQuality(this.snowQuality);
        this.hd = sharedPreferences.getBoolean("hd", false);
        this.plate = sharedPreferences.getString("plate", "");
        rememberBackground();
        updateTime();
        this.onlineEnabled = this.prefs.getBoolean(CONSENT_KEY, false);
        this.agreed = this.prefs.contains(CONSENT_KEY);
        this.unlocked = true;
        this.revision++;
    }

    private void loadDockOrder(String str) {
        int i = 0;
        while (true) {
            int[] iArr = this.dockOrder;
            if (i >= iArr.length) {
                break;
            }
            iArr[i] = i;
            i++;
        }
        if (str == null) {
            return;
        }
        String[] strArrSplit = str.split(",");
        int length = strArrSplit.length;
        int[] iArr2 = this.dockOrder;
        if (length != iArr2.length) {
            return;
        }
        boolean[] zArr = new boolean[iArr2.length];
        int[] iArr3 = new int[iArr2.length];
        for (int i2 = 0; i2 < strArrSplit.length; i2++) {
            try {
                int i3 = Integer.parseInt(strArrSplit[i2].trim());
                if (i3 >= 0 && i3 < this.dockOrder.length && !zArr[i3]) {
                    iArr3[i2] = i3;
                    zArr[i3] = true;
                }
                return;
            } catch (NumberFormatException unused) {
                return;
            }
        }
        int[] iArr4 = this.dockOrder;
        System.arraycopy(iArr3, 0, iArr4, 0, iArr4.length);
    }

    private void persistDockOrder() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < this.dockOrder.length; i++) {
            if (i > 0) {
                sb.append(',');
            }
            sb.append(this.dockOrder[i]);
        }
        this.prefs.edit().putString("dockOrder", sb.toString()).apply();
    }

    private void rememberBackground() {
        this.boot.edit().putInt("theme", this.theme).putInt("light", this.mode).apply();
    }

    synchronized void updateTime(int i) {
        this.systemNight = i & 48;
        updateTime();
    }

    synchronized void updateVehicle(CarState carState) {
        CarState carState2 = this.state;
        Objects.requireNonNull(carState2);
        Objects.requireNonNull(carState);
        this.state = carState;
        if (!carState2.sameStatus(carState) || !carState2.sameReadings(carState)) {
            this.revision++;
        }
    }

    private void updateTime() {
        boolean zIsNight;
        Paints.Editor editor = this.editor;
        if (editor != null) {
            zIsNight = editor.night;
        } else {
            int i = this.mode;
            Objects.requireNonNull(this.state);
            zIsNight = isNight(i, 0, this.systemNight, Calendar.getInstance().get(11));
        }
        this.night = zIsNight;
        this.revision++;
    }

    String image() {
        return image(this.theme, this.night);
    }

    static String image(int i, boolean z) {
        String str;
        if (i == 1) {
            str = "autumn-";
        } else {
            str = i == 2 ? "winter-" : "";
        }
        return str + (z ? "night" : "day") + ".jpg";
    }

    float left(int i, int i2, boolean z) {
        return Math.max(0.0f, i - (HudLayout.scale(i, i2) * 518.0f));
    }

    float visibleLeft(int i, int i2, boolean z) {
        return left(i, i2, z) - ((HudLayout.scale(i, i2) * 80.0f) * (1.0f - this.reveal));
    }

    float panelScale(int i, int i2, boolean z) {
        return HudLayout.scale(i, i2);
    }

    float panelTop(int i, int i2, boolean z) {
        return HudLayout.scale(i, i2) * 18.0f;
    }

    static float settingsScale(int i, int i2) {
        return HudLayout.scale(i, i2);
    }

    static float scale(int i, int i2) {
        return HudLayout.scale(i, i2);
    }

    synchronized boolean dismissTip() {
        if (!this.tipping) {
            return false;
        }
        this.tipping = false;
        this.revision++;
        return true;
    }

    synchronized void panel(boolean z) {
        this.tipping = false;
        if (this.editor != null) {
            cancelPaint();
        }
        Reports reports = this.reports;
        if (reports != null) {
            reports.dismiss();
        }
        this.confirmDown = null;
        this.open = z;
        this.dropdown = false;
        this.models = false;
        this.draft = null;
        this.diagnostics = false;
        this.start = this.reveal;
        this.began = SystemClock.uptimeMillis();
        this.revision++;
    }

    private void openTab(int i) {
        this.tab = Math.max(0, Math.min(TAB_SYSTEM, i));
        panel(true);
    }

    synchronized boolean animate(long j) {
        long j2 = this.began;
        if (j2 == 0) {
            return false;
        }
        float f = 1.0f;
        float fMax = Math.max(0.0f, Math.min(1.0f, (j - j2) / 350.0f));
        float f2 = fMax * fMax * (3.0f - (fMax * 2.0f));
        if (!this.open) {
            f = 0.0f;
        }
        float f3 = this.start;
        this.reveal = f3 + ((f - f3) * f2);
        if (j - this.began < 350) {
            return true;
        }
        this.began = 0L;
        this.reveal = f;
        return false;
    }

    synchronized boolean shouldSkipFrame(long j) {
        Reports reports;
        if (this.fpsMode == 2) {
            this.lastRenderMs = j;
            return false;
        }
        if (this.fpsMode == 0 && (this.open || this.diagnostics || this.editor != null || this.draft != null || (((reports = this.reports) != null && reports.page != Reports.Page.NONE) || j - this.lastInteractionMs < 1800))) {
            this.lastRenderMs = j;
            return false;
        }
        long j2 = this.lastRenderMs;
        if (j2 != 0 && j - j2 < 31) {
            return true;
        }
        this.lastRenderMs = j;
        return false;
    }

    String sceneStatusText() {
        String[] strArr = SCENES;
        return strArr[Math.max(0, Math.min(strArr.length + PRESS_NONE, this.theme))] + (this.night ? " · 夜间" : " · 白天");
    }

    String weatherTitle() {
        if (this.theme == 2) {
            return "降雪";
        }
        return this.theme == 1 ? "深秋 · 晴" : "晴朗";
    }

    String vehicleStatusText() {
        CarState carState = this.state;
        Objects.requireNonNull(carState);
        Objects.requireNonNull(carState);
        return "车况离线";
    }

    private void markInteraction() {
        this.lastInteractionMs = SystemClock.uptimeMillis();
    }

    private void toggleBoolean(String str, boolean z) {
        this.prefs.edit().putBoolean(str, z).apply();
    }

    /* JADX WARN: Code duplicated, block: B:53:0x011b  */
    synchronized boolean touch(MotionEvent motionEvent, int i, int i2, boolean z, boolean z2) {
        double d;
        Reports reports;
        int actionMasked = motionEvent.getActionMasked();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        markInteraction();
        if (this.agreed && (reports = this.reports) != null && reports.notices != null && this.reports.notices.active != null) {
            this.reports.notices.touch(motionEvent, i, i2, z);
            return true;
        }
        float fScale = HudLayout.scale(i, i2);
        float f = x / fScale;
        float f2 = y / fScale;
        float fVw = HudLayout.vw(i, i2);
        if (!this.agreed) {
            if (actionMasked == 0) {
                this.x0 = x;
                this.y0 = y;
            }
            if (actionMasked == TAB_SYSTEM || actionMasked == 5 || (actionMasked == 2 && Math.hypot(x - this.x0, y - this.y0) >= 18.0d)) {
                this.x0 = Float.NaN;
            }
            if (actionMasked == 1 && Math.hypot(x - this.x0, y - this.y0) < 18.0d) {
                float fNoticeScale = noticeScale(i, i2, z);
                float fNoticeTop = noticeTop(i, i2, z);
                float f3 = i * 0.5f;
                float f4 = ((x - f3) / fNoticeScale) + 296.0f;
                float f5 = (y - fNoticeTop) / fNoticeScale;
                float f6 = ((this.x0 - f3) / fNoticeScale) + 296.0f;
                float f7 = (this.y0 - fNoticeTop) / fNoticeScale;
                RectF rectF = AGREE;
                if (rectF.contains(f4, f5) && rectF.contains(f6, f7)) {
                    this.onlineEnabled = true;
                    this.prefs.edit().putBoolean(CONSENT_KEY, true).apply();
                    this.agreed = true;
                    this.revision++;
                    Runnable runnable = this.consent;
                    if (runnable != null) {
                        runnable.run();
                    }
                }
            }
            return true;
        }
        if (actionMasked == 0) {
            this.x0 = x;
            this.y0 = y;
            this.confirmDown = null;
            if (!this.open || this.reports == null) {
                d = 18.0d;
            } else {
                UploadConfirmation uploadConfirmationPrompt = this.diagnostics ? this.reports.prompt() : null;
                if (uploadConfirmationPrompt != null) {
                    d = 18.0d;
                    if (uploadConfirmationPrompt.accepts(motionEvent.getEventTime())) {
                        RectF rectFModal = HudLayout.modal(fVw, 476.0f);
                        if (UPLOAD_SEND.contains(f - rectFModal.left, f2 - rectFModal.top)) {
                            this.confirmDown = uploadConfirmationPrompt;
                            this.confirmTime = motionEvent.getEventTime();
                        }
                    }
                } else {
                    d = 18.0d;
                }
            }
        } else {
            d = 18.0d;
        }
        boolean z3 = false;
        if (Math.hypot(x - this.x0, y - this.y0) >= d) {
            z3 = true;
        }
        if (this.open) {
            Reports reports2 = this.reports;
            if (reports2 != null && reports2.page != Reports.Page.NONE) {
                return reportTouch(actionMasked, motionEvent, f, f2, fVw, z3);
            }
            if (this.diagnostics) {
                if (actionMasked == 1 && !z3) {
                    diagnosticsTap(f, f2, fVw);
                }
                return true;
            }
            if (this.draft != null) {
                if (actionMasked == 1 && !z3) {
                    edit(f, f2, fVw);
                }
                return true;
            }
            if (this.editor != null) {
                return paintTouch(motionEvent, actionMasked, x, y, f, f2, fVw, z3);
            }
            if (actionMasked == 1 && !z3) {
                settingsTap(f, f2, fVw, z);
            }
            return true;
        }
        if (this.hudHidden) {
            if (actionMasked == 0) {
                if (!HudLayout.restorePill(fVw).contains(f, f2)) {
                    return 0;
                }
                this.pressedDock = PRESS_RESTORE;
                return true;
            }
            if (this.pressedDock != PRESS_RESTORE) {
                return z3;
            }
            if (actionMasked == 1 || actionMasked == TAB_SYSTEM) {
                this.pressedDock = PRESS_NONE;
                if (actionMasked == 1 && !z3) {
                    this.hudHidden = z3;
                    toggleBoolean("hudHidden", z3);
                    this.revision++;
                }
            }
            return true;
        }
        if (actionMasked == 0) {
            this.pressedDock = PRESS_NONE;
            int iDockSlotAt = dockSlotAt(f, f2, fVw);
            if (iDockSlotAt >= 0) {
                this.pressedDock = iDockSlotAt;
                this.settingsPressed = true;
                return true;
            }
            if (!this.showDock && HudLayout.fallbackSettings(fVw).contains(f, f2)) {
                this.pressedDock = PRESS_FALLBACK;
                this.settingsPressed = true;
                return true;
            }
            if (this.showDock) {
                if (HudLayout.miniPrev(fVw).contains(f, f2)) {
                    this.pressedDock = PRESS_MINI_PREV;
                    this.settingsPressed = true;
                    return true;
                }
                if (HudLayout.miniCenter(fVw).contains(f, f2)) {
                    this.pressedDock = PRESS_MINI_CENTER;
                    this.settingsPressed = true;
                    return true;
                }
                if (HudLayout.miniNext(fVw).contains(f, f2)) {
                    this.pressedDock = PRESS_MINI_NEXT;
                    this.settingsPressed = true;
                    return true;
                }
                if (HudLayout.miniCard(fVw).contains(f, f2)) {
                    this.pressedDock = PRESS_MINI_CARD;
                    this.settingsPressed = true;
                    return true;
                }
            }
            if (this.showStatus && HudLayout.topStatusRect(fVw).contains(f, f2)) {
                this.pressedDock = PRESS_TOP_STATUS;
                this.settingsPressed = true;
                return true;
            }
            if (!HudLayout.clockRect(fVw).contains(f, f2) && (!this.showWeather || !HudLayout.statusRect(fVw).contains(f, f2))) {
                return z3;
            }
            this.pressedDock = PRESS_CLOCK;
            this.settingsPressed = true;
            return true;
        }
        int i3 = this.pressedDock;
        if (i3 == PRESS_NONE) {
            return z3;
        }
        if (actionMasked != 1) {
            if (actionMasked != TAB_SYSTEM && actionMasked != 5) {
                return true;
            }
            this.pressedDock = PRESS_NONE;
            this.settingsPressed = z3;
            return true;
        }
        this.pressedDock = PRESS_NONE;
        this.settingsPressed = z3;
        if (!z3) {
            if (i3 >= 0) {
                activateDockSlot(i3);
            } else if (i3 == PRESS_FALLBACK || i3 == PRESS_CLOCK || i3 == PRESS_MINI_CARD) {
                openTab(z3);
            } else if (i3 == PRESS_TOP_STATUS) {
                openDiagnostics();
            } else if (i3 == PRESS_MINI_PREV) {
                cycleTheme(PRESS_NONE);
            } else if (i3 == PRESS_MINI_NEXT) {
                cycleTheme(1);
            } else if (i3 == PRESS_MINI_CENTER) {
                toggleDayNight();
            }
            Reports reports3 = this.reports;
            if (reports3 != null) {
                reports3.settings();
            }
            this.revision++;
        }
        return true;
    }

    private void cycleTheme(int i) {
        int i2 = this.theme + i;
        String[] strArr = SCENES;
        this.theme = (i2 + strArr.length) % strArr.length;
        this.prefs.edit().putInt("theme", this.theme).apply();
        rememberBackground();
        updateTime();
    }

    private void toggleDayNight() {
        this.mode = this.night ? 1 : 2;
        this.prefs.edit().putInt("light", this.mode).apply();
        rememberBackground();
        updateTime();
    }

    private int dockSlotAt(float f, float f2, float f3) {
        if (!this.showDock) {
            return PRESS_NONE;
        }
        int i = 0;
        while (true) {
            int[] iArr = this.dockOrder;
            if (i >= iArr.length) {
                return PRESS_NONE;
            }
            if (HudLayout.dockItem(f3, iArr.length, i).contains(f, f2)) {
                return i;
            }
            i++;
        }
    }

    private void activateDockSlot(int i) {
        int i2 = this.dockOrder[i];
        if (i2 >= 0 && i2 <= TAB_SYSTEM) {
            openTab(i2);
            return;
        }
        if (i2 == 4) {
            openDiagnostics();
        } else if (i2 == 5) {
            this.hudHidden = true;
            toggleBoolean("hudHidden", true);
            panel(false);
        }
    }

    private void openDiagnostics() {
        this.tab = TAB_SYSTEM;
        panel(true);
        this.diagnostics = true;
        this.revision++;
    }

    private void settingsTap(float f, float f2, float f3, boolean z) {
        if (!HudLayout.drawer(f3).contains(f, f2)) {
            panel(false);
            return;
        }
        if (HudLayout.closeRect(f3).contains(f, f2)) {
            panel(false);
            return;
        }
        for (int i = 0; i < 4; i++) {
            if (HudLayout.tabRect(f3, i).contains(f, f2)) {
                this.tab = i;
                this.revision++;
                return;
            }
        }
        int i2 = this.tab;
        if (i2 == 0) {
            sceneTabTap(f, f2, f3, z);
        } else if (i2 == 1) {
            lookTabTap(f, f2, f3);
        } else if (i2 == 2) {
            widgetsTabTap(f, f2, f3);
        } else if (i2 == TAB_SYSTEM) {
            systemTabTap(f, f2, f3);
        }
        Reports reports = this.reports;
        if (reports != null) {
            reports.interaction();
        }
        this.revision++;
    }

    private void sceneTabTap(float f, float f2, float f3, boolean z) {
        for (int i = 0; i < SCENES.length; i++) {
            if (HudLayout.wallpaperCard(f3, i).contains(f, f2)) {
                this.theme = i;
                this.prefs.edit().putInt("theme", this.theme).apply();
                rememberBackground();
                updateTime();
                return;
            }
        }
        if (HudLayout.bottomSeg(f3, 232.0f).contains(f, f2)) {
            this.mode = HudLayout.segmentAt(HudLayout.bottomSeg(f3, 232.0f), f, TAB_SYSTEM);
            this.prefs.edit().putInt("light", this.mode).apply();
            updateTime();
            rememberBackground();
            return;
        }
        if (HudLayout.bottomSeg(f3, 322.0f).contains(f, f2)) {
            this.hd = HudLayout.segmentAt(HudLayout.bottomSeg(f3, 322.0f), f, 2) == 0;
            this.prefs.edit().putBoolean("hd", this.hd).apply();
        } else {
            if (!HudLayout.applyWallpaper(f3).contains(f, f2) || this.choose == null) {
                return;
            }
            panel(false);
            this.choose.run();
        }
    }

    private void lookTabTap(float f, float f2, float f3) {
        int length = this.paints.colors.length;
        int i = (customAllowed() ? 1 : 0) + length;
        for (int i2 = 0; i2 < i; i2++) {
            if (HudLayout.swatchCell(f3, i2).contains(f, f2)) {
                if (i2 < length) {
                    savePaint(i2);
                    updateTime();
                    return;
                } else if (this.custom != null) {
                    savePaint(length);
                    updateTime();
                    return;
                } else {
                    Paints.Editor editor = new Paints.Editor(this.paint, this.night);
                    this.editor = editor;
                    this.paint = editor.preview;
                    return;
                }
            }
        }
        if (customAllowed() && HudLayout.customPaintButton(f3).contains(f, f2)) {
            Paints.Editor editor2 = new Paints.Editor(this.paint, this.night);
            this.editor = editor2;
            this.paint = editor2.preview;
            return;
        }
        if (HudLayout.plateEditButton(f3).contains(f, f2)) {
            String str = this.plate != null ? this.plate : "";
            this.draft = str.length() >= 8 ? str.substring(0, 8) : str + "        ".substring(str.length());
            this.cursor = 0;
            return;
        }
        if (HudLayout.plateClearButton(f3).contains(f, f2)) {
            this.plate = "";
            this.prefs.edit().putString("plate", "").apply();
        }
    }

    private void widgetsTabTap(float f, float f2, float f3) {
        for (int i = 0; i < 6; i++) {
            if (HudLayout.widgetRow(f3, i).contains(f, f2)) {
                if (i == 0) {
                    this.showClock = !this.showClock;
                    toggleBoolean("showClock", this.showClock);
                    return;
                }
                if (i == 1) {
                    this.showDate = !this.showDate;
                    toggleBoolean("showDate", this.showDate);
                    return;
                }
                if (i == 2) {
                    this.showStatus = !this.showStatus;
                    toggleBoolean("showStatus", this.showStatus);
                    return;
                } else if (i == TAB_SYSTEM) {
                    this.showWeather = !this.showWeather;
                    toggleBoolean("showWeather", this.showWeather);
                    return;
                } else if (i == 4) {
                    this.showDock = !this.showDock;
                    toggleBoolean("showDock", this.showDock);
                    return;
                } else {
                    this.showTyreLabels = !this.showTyreLabels;
                    toggleBoolean("showTyreLabels", this.showTyreLabels);
                    return;
                }
            }
        }
        for (int i2 = 0; i2 < this.dockOrder.length; i2++) {
            if (HudLayout.dockOrderButton(f3, i2, true).contains(f, f2) && i2 > 0) {
                int[] iArr = this.dockOrder;
                int i3 = i2 + PRESS_NONE;
                int i4 = iArr[i3];
                iArr[i3] = iArr[i2];
                iArr[i2] = i4;
                persistDockOrder();
                return;
            }
            if (HudLayout.dockOrderButton(f3, i2, false).contains(f, f2)) {
                int[] iArr2 = this.dockOrder;
                if (i2 < iArr2.length - 1) {
                    int i5 = i2 + 1;
                    int i6 = iArr2[i5];
                    iArr2[i5] = iArr2[i2];
                    iArr2[i2] = i6;
                    persistDockOrder();
                    return;
                }
            }
        }
    }

    private void systemTabTap(float f, float f2, float f3) {
        if (HudLayout.bottomSeg(f3, 34.0f).contains(f, f2)) {
            this.fpsMode = HudLayout.segmentAt(HudLayout.bottomSeg(f3, 34.0f), f, TAB_SYSTEM);
            this.prefs.edit().putInt("fpsMode", this.fpsMode).apply();
            return;
        }
        if (HudLayout.bottomSeg(f3, 118.0f).contains(f, f2)) {
            this.snowQuality = HudLayout.segmentAt(HudLayout.bottomSeg(f3, 118.0f), f, TAB_SYSTEM);
            this.prefs.edit().putInt("snowQuality", this.snowQuality).apply();
            WeatherPolicy.setParticleQuality(this.snowQuality);
        } else {
            if (HudLayout.updateButton(f3).contains(f, f2)) {
                Reports reports = this.reports;
                if (reports != null) {
                    reports.check();
                    return;
                }
                return;
            }
            if (HudLayout.diagnosticsButton(f3).contains(f, f2)) {
                this.diagnostics = true;
            }
        }
    }

    private boolean reportTouch(int i, MotionEvent motionEvent, float f, float f2, float f3, boolean z) {
        UploadConfirmation uploadConfirmation;
        RectF rectFModal = HudLayout.modal(f3, 476.0f);
        float f4 = f - rectFModal.left;
        float f5 = f2 - rectFModal.top;
        if (this.diagnostics && Reports.awaitingUpload(this.reports.page)) {
            if (i == 1 && !z) {
                if (UPLOAD_CANCEL.contains(f4, f5)) {
                    this.reports.dismiss();
                } else if (UPLOAD_SEND.contains(f4, f5) && (uploadConfirmation = this.confirmDown) != null) {
                    this.reports.confirmUpload(uploadConfirmation, this.confirmTime);
                }
            }
            if (i == 1) {
                this.confirmDown = null;
            }
            return true;
        }
        if (i == 1 && !z) {
            if (f5 < 80.0f && f4 > 357.0f) {
                this.reports.dismiss();
                return true;
            }
            if (!this.diagnostics && f4 >= 65.0f && f4 <= 379.0f && f5 >= 210.0f && f5 < 264.0f) {
                this.reports.openLink("https://github.com/wangsizhu0504/byd-mycar");
                return true;
            }
            if (splitReport(this.reports.page)) {
                if (UPLOAD_CANCEL.contains(f4, f5)) {
                    this.reports.dismiss();
                } else if (UPLOAD_SEND.contains(f4, f5)) {
                    this.reports.action();
                }
            } else if (REPORT_DONE.contains(f4, f5)) {
                this.reports.action();
            }
        }
        return true;
    }

    private void diagnosticsTap(float f, float f2, float f3) {
        RectF rectFModal = HudLayout.modal(f3, 476.0f);
        float f4 = f - rectFModal.left;
        float f5 = f2 - rectFModal.top;
        if (f5 < 80.0f) {
            if (f4 > 359.0f) {
                panel(false);
                return;
            } else {
                this.diagnostics = false;
                this.revision++;
                return;
            }
        }
        if (f5 < 387.0f || f5 > 454.0f) {
            return;
        }
        Objects.requireNonNull(this.state);
        if (f4 < 216.0f) {
            if (this.refresh != null) {
                this.refresh.run();
            }
        } else {
            Objects.requireNonNull(this.state);
            Reports reports = this.reports;
            if (reports != null) {
                reports.prepare();
            }
        }
    }

    private void edit(float f, float f2, float f3) {
        String str;
        String str2;
        RectF rectFModal = HudLayout.modal(f3, 560.0f);
        float f4 = f - rectFModal.left;
        float f5 = f2 - rectFModal.top;
        if (f5 < 80.0f) {
            if (f4 > 364.0f) {
                this.draft = null;
                return;
            }
            return;
        }
        if (f5 >= 92.0f && f5 < 155.0f && f4 >= 26.0f && f4 < 418.0f) {
            this.cursor = Math.max(0, Math.min(7, (int) ((f4 - 26.0f) / 49.0f)));
            return;
        }
        if (f5 >= 182.0f && f5 < 452.0f && f4 >= 21.0f && f4 < 420.0f) {
            int i = (((int) ((f5 - 182.0f) / 54.0f)) * 7) + ((int) ((f4 - 21.0f) / 57.0f));
            String strKeys = keys();
            if (i < 0 || i >= strKeys.length() || (str2 = this.draft) == null || str2.length() != 8) {
                return;
            }
            this.draft = this.draft.substring(0, this.cursor) + strKeys.charAt(i) + this.draft.substring(this.cursor + 1);
            this.cursor = Math.min(7, this.cursor + 1);
            this.revision = this.revision + 1;
            return;
        }
        if (PLATE_CANCEL.contains(f4, f5)) {
            this.draft = null;
            this.revision++;
        } else if (PLATE_SAVE.contains(f4, f5) && (str = this.draft) != null && str.indexOf(32) == PRESS_NONE) {
            this.plate = this.draft;
            this.draft = null;
            this.prefs.edit().putString("plate", this.plate).putString("lastNumber", this.plate).apply();
            this.revision++;
        }
    }

    private boolean paintTouch(MotionEvent motionEvent, int i, float f, float f2, float f3, float f4, float f5, boolean z) {
        RectF rectFModal = HudLayout.modal(f5, 560.0f);
        float f6 = f3 - rectFModal.left;
        float f7 = f4 - rectFModal.top;
        if (i == 0) {
            this.editor.begin(f6, f7);
            if (this.editor.comparing) {
                this.paint = this.editor.shown();
                this.revision++;
            }
            return true;
        }
        if (this.editor.comparing) {
            if (i == 1 || i == TAB_SYSTEM || i == 5) {
                this.editor.comparing = false;
                this.paint = this.editor.preview;
                this.x0 = Float.NaN;
                this.revision++;
            }
            return true;
        }
        if (i == 2) {
            if (this.editor.drag != 0) {
                this.editor.move(f6, f7);
                if (this.paint != this.editor.preview) {
                    this.paint = this.editor.preview;
                    this.revision++;
                }
            }
            return true;
        }
        if (i == TAB_SYSTEM || i == 5) {
            this.editor.drag = 0;
            this.x0 = Float.NaN;
            return true;
        }
        if (i == 1) {
            if (this.editor.drag != 0) {
                this.editor.drag = 0;
                this.paint = this.editor.preview;
                Reports reports = this.reports;
                if (reports != null) {
                    reports.interaction();
                }
                this.revision++;
                return true;
            }
            if (!z) {
                editPaintTap(f6, f7);
                this.revision++;
            }
        }
        return true;
    }

    private void editPaintTap(float f, float f2) {
        if (f < 0.0f || f > 444.0f || f2 < 0.0f || f2 > 560.0f || (f2 < 72.0f && f > 357.0f)) {
            cancelPaint();
            return;
        }
        if (f2 >= 18.0f && f2 < 70.0f && f >= 197.0f && f < 353.0f) {
            this.editor.night = f >= 275.0f;
            updateTime();
            return;
        }
        if (f2 >= 76.0f && f2 < 128.0f && f >= 28.0f && f < 416.0f) {
            this.editor.material = f >= 222.0f;
            return;
        }
        if (PAINT_CANCEL.contains(f, f2)) {
            cancelPaint();
            return;
        }
        if (PAINT_SAVE.contains(f, f2)) {
            this.custom = this.editor.preview;
            this.editor = null;
            savePaint(this.paints.colors.length);
            updateTime();
            return;
        }
        if (this.editor.material) {
            int iPresetAt = Paints.Editor.presetAt(f, f2);
            if (iPresetAt >= 0 && iPresetAt < PaintMaterial.PRESETS.length) {
                Paints.Editor editor = this.editor;
                editor.apply(editor.preview.material.preset(PaintMaterial.PRESETS[iPresetAt]));
            } else if (f2 >= 425.0f && f2 < 477.0f && f >= 250.0f && f < 416.0f) {
                this.editor.apply(PaintMaterial.DEFAULT);
            }
            this.paint = this.editor.preview;
            return;
        }
        if (f2 >= 309.0f && f2 <= 360.0f && f >= 56.0f && f < 320.0f) {
            this.editor.cursor = Math.max(0, Math.min(5, (int) ((f - 56.0f) / 44.0f)));
            return;
        }
        if (f2 < 367.0f || f2 >= 473.0f || f < 24.0f || f >= 416.0f) {
            return;
        }
        this.editor.key((((int) ((f2 - 367.0f) / 53.0f)) * 8) + ((int) ((f - 24.0f) / 49.0f)));
        this.paint = this.editor.preview;
    }
}
