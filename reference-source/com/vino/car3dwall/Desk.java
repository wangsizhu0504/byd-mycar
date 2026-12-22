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
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class Desk {
    static final String ABC = "ABCDEFGHJKLMNPQRSTUVWXYZ";
    static final String CONSENT_KEY = "usageNoticeV2";
    static final int H = 776;
    static final String LETTERS = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼ABCDEFGHJKLMNPQRSTUVWXYZ0123456789";
    static final int NOTICE_H = 328;
    static final int NOTICE_W = 592;
    static final String NUM = "0123456789";
    static final String PROVINCES = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼";
    static final int W = 444;
    volatile boolean agreed;
    volatile Runnable authorize;
    private long began;
    private final SharedPreferences boot;
    final VehicleCatalog catalog;
    volatile Runnable choose;
    private boolean clockDown;
    private long clockTap;
    private UploadConfirmation confirmDown;
    private long confirmTime;
    Runnable consent;
    private boolean consume;
    int cursor;
    Paints.Finish custom;
    private final Panel desktopPanel;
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
    volatile int theme;
    volatile boolean tipping;
    volatile boolean unlocked;
    private final Panel viewerPanel;
    private float x0;
    private float y0;
    static final String[] MODES = {"自动", "白天", "黑夜"};
    static final String[] SCENES = {"默认", "深秋金韵", "冬日极光"};
    static final RectF AGREE = new RectF(34.0f, 252.0f, 558.0f, 304.0f);
    static final RectF CLOCK_SWITCH = new RectF(208.0f, 12.0f, 330.0f, 62.0f);
    static final RectF UPLOAD_CANCEL = new RectF(26.0f, 373.0f, 216.0f, 428.0f);
    static final RectF UPLOAD_SEND = new RectF(228.0f, 373.0f, 418.0f, 428.0f);
    static final RectF REPORT_DONE = new RectF(26.0f, 373.0f, 418.0f, 428.0f);
    static final RectF PAINT_CANCEL = new RectF(28.0f, 492.0f, 216.0f, 544.0f);
    static final RectF PAINT_SAVE = new RectF(228.0f, 492.0f, 416.0f, 544.0f);
    static final RectF PLATE_CANCEL = new RectF(28.0f, 475.0f, 216.0f, 527.0f);
    static final RectF PLATE_SAVE = new RectF(228.0f, 475.0f, 416.0f, 527.0f);
    volatile CarState state = CarState.OFFLINE;
    volatile boolean showClock = true;
    private final Map<String, Paints> palettes = new HashMap();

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
        return i * 0.44f;
    }

    int panelWidth() {
        return W;
    }

    boolean vehicleDetailAllowed() {
        return false;
    }

    static final class Panel extends SettingsLayout {
        final RectF author;
        final RectF confirm;
        final RectF update;

        Panel(boolean z, boolean z2) {
            super(z, z2);
            this.author = new RectF(278.0f, this.footer, 416.0f, this.footer + this.row);
            this.update = new RectF(278.0f, this.footer + this.row, 416.0f, this.footer + (this.row * 2));
            this.confirm = new RectF(28.0f, this.confirmTop, 416.0f, this.confirmBottom);
        }
    }

    Panel panelFor(boolean z) {
        return z ? this.viewerPanel : this.desktopPanel;
    }

    static float swatchX(int i) {
        return SettingsLayout.swatchX(i);
    }

    static float settingsScale(int i, int i2) {
        return Math.max(0.75f, Math.min(i / 1920.0f, i2 / 1080.0f));
    }

    boolean editingPaint() {
        return this.editor != null;
    }

    String paintName() {
        return this.paint.name;
    }

    void loadPaints(AssetManager assetManager) {
        try {
            JSONObject jSONObject = new JSONObject(Assets.text(assetManager, "paints.json"));
            for (VehicleEntry vehicleEntry : this.catalog.models) {
                if (jSONObject.has(vehicleEntry.id)) {
                    this.palettes.put(vehicleEntry.id, Paints.read(jSONObject.getJSONObject(vehicleEntry.id)));
                }
            }
        } catch (IOException | IllegalArgumentException | JSONException unused) {
            Log.w("HanRender", "Invalid or missing paints.json; using original colours");
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x009b  */
    /* JADX WARN: Code duplicated, block: B:26:0x00bb  */
    private void restorePaint() {
        boolean z;
        PaintMaterial paintMaterial;
        if (this.editor != null) {
            this.editor = null;
            updateTime();
        }
        Paints orDefault = this.palettes.getOrDefault(this.model.id, Paints.LEGACY);
        this.paints = orDefault;
        if (orDefault == Paints.LEGACY) {
            this.finish = option(this.prefs, "finish", 0, this.paints.colors.length);
            this.paint = this.paints.colors[this.finish];
            this.custom = null;
            return;
        }
        String str = "paint." + this.model.id;
        int i = this.prefs.getInt("finish", -1);
        int i2 = this.prefs.getInt(str, ((i < 0 || i >= Paints.LEGACY.colors.length) ? this.paints.colors[this.paints.defaultIndex] : Paints.LEGACY.colors[i]).rgb) & 16777215;
        int iIndex = this.paints.index(i2);
        if (iIndex >= 0) {
            SharedPreferences sharedPreferences = this.prefs;
            StringBuilder sb = new StringBuilder();
            sb.append(str);
            sb.append(".chosenCustom");
            z = sharedPreferences.getBoolean(sb.toString(), false);
        }
        if (z) {
            paintMaterial = PaintMaterial.LEGACY;
        } else {
            if (this.prefs.contains(str + ".custom")) {
                paintMaterial = PaintMaterial.LEGACY;
            } else {
                paintMaterial = PaintMaterial.DEFAULT;
            }
        }
        PaintMaterial paintMaterial2 = new PaintMaterial(this.prefs.getInt(str + ".rough100", paintMaterial.rough), this.prefs.getInt(str + ".metal100", paintMaterial.metal), this.prefs.getInt(str + ".coat100", paintMaterial.coat));
        if (!z) {
            i2 = this.prefs.getInt(str + ".custom", i2);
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
            String str = "paint." + this.model.id;
            editorEdit.putInt(str, this.paint.rgb).putBoolean(str + ".chosenCustom", this.paint == this.custom);
            Paints.Finish finish = this.paint;
            Paints.Finish finish2 = this.custom;
            if (finish == finish2) {
                PaintMaterial paintMaterial = finish2.material;
                editorEdit.putInt(str + ".custom", this.custom.rgb).putInt(str + ".rough100", paintMaterial.rough).putInt(str + ".metal100", paintMaterial.metal).putInt(str + ".coat100", paintMaterial.coat);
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
        return true;
    }

    synchronized void presented(VehicleEntry vehicleEntry) {
        if (this.model == vehicleEntry) {
            this.prefs.edit().putString("hanModel", vehicleEntry.id).apply();
        }
    }

    synchronized boolean fallback(VehicleEntry vehicleEntry) {
        VehicleEntry vehicleEntryFallback = this.catalog.fallback(vehicleEntry);
        if (vehicleEntryFallback != null && this.model == vehicleEntry) {
            this.model = vehicleEntryFallback;
            restorePaint();
            this.revision++;
            this.prefs.edit().remove("hanModel").apply();
            return true;
        }
        return false;
    }

    static boolean splitReport(Reports.Page page) {
        return page == Reports.Page.UPDATE || page == Reports.Page.CHECK_FAILED || page == Reports.Page.FAILED;
    }

    private static int option(SharedPreferences sharedPreferences, String str, int i, int i2) {
        int i3 = sharedPreferences.getInt(str, i);
        return (i3 < 0 || i3 >= i2) ? i : i3;
    }

    Desk(SharedPreferences sharedPreferences, VehicleCatalog vehicleCatalog) {
        Paints paints = Paints.LEGACY;
        this.paints = paints;
        this.paint = paints.colors[0];
        this.diagnosticConsentChanged = new Runnable() { // from class: com.vino.car3dwall.Desk$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Desk.lambda$new$0();
            }
        };
        this.catalog = vehicleCatalog;
        this.edition = vehicleCatalog.edition;
        this.viewerPanel = new Panel(true, vehicleCatalog.selectable());
        this.desktopPanel = new Panel(false, vehicleCatalog.selectable());
        this.boot = sharedPreferences;
        this.theme = option(sharedPreferences, "theme", 0, SCENES.length);
        this.mode = option(sharedPreferences, "light", 0, MODES.length);
        this.model = vehicleCatalog.defaultModel;
        this.plate = "";
        updateTime();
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
        this.hd = sharedPreferences.getBoolean("hd", false);
        this.plate = sharedPreferences.getString("plate", "");
        rememberBackground();
        updateTime();
        this.onlineEnabled = this.prefs.getBoolean(CONSENT_KEY, false);
        this.agreed = this.prefs.contains(CONSENT_KEY);
        this.unlocked = true;
    }

    private void rememberBackground() {
        this.boot.edit().putInt("theme", this.theme).putInt("light", this.mode).apply();
    }

    synchronized void updateTime(int i) {
        this.systemNight = i & 48;
        updateTime();
    }

    synchronized void updateVehicle(CarState carState) {
        boolean z = this.state.dayNightMode != carState.dayNightMode;
        this.state = carState;
        if (z) {
            updateTime();
        }
    }

    private void updateTime() {
        Paints.Editor editor = this.editor;
        this.night = editor != null ? editor.night : isNight(this.mode, this.state.dayNightMode, this.systemNight, Calendar.getInstance().get(11));
        this.revision++;
    }

    String image() {
        return image(this.theme, this.night);
    }

    static String image(int i, boolean z) {
        String str;
        StringBuilder sb = new StringBuilder();
        if (i == 1) {
            str = "autumn-";
        } else {
            str = i == 2 ? "winter-" : "";
        }
        sb.append(str);
        sb.append(z ? "night" : "day");
        sb.append(".jpg");
        return sb.toString();
    }

    static float scale(int i, int i2) {
        float f = i;
        return Math.min(Math.min((0.91f * f) / 444.0f, (i2 * 0.85f) / 776.0f), i > i2 ? (f * 0.39f) / 444.0f : 3.0f);
    }

    boolean mainPanel() {
        return !this.tipping && this.draft == null && this.editor == null && !this.diagnostics && (!this.unlocked || this.reports.page == Reports.Page.NONE);
    }

    float visibleLeft(int i, int i2, boolean z) {
        return left(i, i2, z) - ((panelScale(i, i2, z) * 80.0f) * (1.0f - this.reveal));
    }

    float left(int i, int i2, boolean z) {
        if (i > i2) {
            return i * (z ? 0.038f : 0.086f);
        }
        return 0.5f * (i - (panelWidth() * panelScale(i, i2, z)));
    }

    int panelHeight(boolean z) {
        if (this.tipping) {
            return 492;
        }
        if (this.draft != null || this.editor != null) {
            return 560;
        }
        if ((!this.unlocked || this.reports.page == Reports.Page.NONE) && !this.diagnostics) {
            return panelFor(z).height;
        }
        return 476;
    }

    float panelScale(int i, int i2, boolean z) {
        float fScale = scale(i, i2);
        return z ? fScale : Math.min(fScale, (i2 * 0.47f) / Math.max(560, this.desktopPanel.height));
    }

    float panelTop(int i, int i2, boolean z) {
        float fPanelHeight;
        float f;
        if (z) {
            fPanelHeight = i2 - (panelHeight(true) * panelScale(i, i2, true));
            f = 0.5f;
        } else {
            fPanelHeight = i2;
            f = i < i2 ? 0.21f : 0.15f;
        }
        return fPanelHeight * f;
    }

    static float clockSize(int i, int i2) {
        return Math.min(i2 * 0.076f, i * 0.068f);
    }

    static float noticeScale(int i, int i2, boolean z) {
        float f;
        float f2 = (i * 0.9f) / 592.0f;
        float f3 = i2;
        if (z) {
            f = 0.66f;
        } else {
            f = i < i2 ? 0.47f : 0.36f;
        }
        return Math.min(f2, (f3 * f) / 328.0f);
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
        cancelPaint();
        this.reports.dismiss();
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

    synchronized boolean animate(long j) {
        if (this.began == 0) {
            return false;
        }
        this.reveal = SettingsLayout.reveal(this.start, this.open, j - this.began);
        if (j - this.began >= 350) {
            this.began = 0L;
        }
        return this.began != 0;
    }

    /* JADX WARN: Code duplicated, block: B:59:0x013e  */
    synchronized boolean touch(MotionEvent motionEvent, int i, int i2, boolean z, boolean z2) {
        boolean z3;
        int actionMasked = motionEvent.getActionMasked();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        float fClockSize = clockSize(i, i2);
        if (this.agreed && this.reports.notices.active != null) {
            this.reports.notices.touch(motionEvent, i, i2, z);
            return true;
        }
        if (!this.agreed) {
            if (actionMasked == 0) {
                this.x0 = x;
                this.y0 = y;
            }
            if (actionMasked == 3 || actionMasked == 5 || (actionMasked == 2 && Math.hypot(x - this.x0, y - this.y0) >= 18.0d)) {
                this.x0 = Float.NaN;
            }
            if (actionMasked == 1 && Math.hypot(x - this.x0, y - this.y0) < 18.0d) {
                float fNoticeScale = noticeScale(i, i2, z);
                float f = i * 0.5f;
                float fNoticeTop = noticeTop(i, i2, z);
                RectF rectF = AGREE;
                if (rectF.contains(((x - f) / fNoticeScale) + 296.0f, (y - fNoticeTop) / fNoticeScale) && rectF.contains(((this.x0 - f) / fNoticeScale) + 296.0f, (this.y0 - fNoticeTop) / fNoticeScale)) {
                    this.onlineEnabled = true;
                    this.prefs.edit().putBoolean(CONSENT_KEY, true).apply();
                    this.agreed = true;
                    this.revision++;
                    this.consent.run();
                }
            }
            return true;
        }
        if (actionMasked == 0) {
            this.x0 = x;
            this.y0 = y;
            this.confirmDown = null;
            UploadConfirmation uploadConfirmationPrompt = this.open ? this.reports.prompt() : null;
            if (uploadConfirmationPrompt != null && uploadConfirmationPrompt.accepts(motionEvent.getEventTime())) {
                float fPanelScale = panelScale(i, i2, z);
                if (UPLOAD_SEND.contains((x - visibleLeft(i, i2, z)) / fPanelScale, (y - panelTop(i, i2, z)) / fPanelScale)) {
                    this.confirmDown = uploadConfirmationPrompt;
                    this.confirmTime = motionEvent.getEventTime();
                }
            }
            if (!this.showClock || this.open || z2) {
                z3 = false;
            } else {
                float f2 = i;
                if (x < 0.032f * f2 || x >= (f2 * 0.057f) + (4.3f * fClockSize) || y <= clockTop(i2) - (0.35f * fClockSize) || y >= clockTop(i2) + (fClockSize * 3.1f)) {
                    z3 = false;
                } else {
                    z3 = true;
                }
            }
            this.clockDown = z3;
            float f3 = settingsScale(i, i2) * 96.0f;
            boolean z4 = !this.open && !z2 && x >= 0.0f && x < f3 && Math.abs(y - settingsY(i2)) < f3 * 0.5f;
            this.settingsPressed = z4;
            this.consume = z4 || this.clockDown || this.open;
            if (!this.clockDown) {
                this.clockTap = 0L;
            }
        }
        if (!this.consume) {
            return false;
        }
        if (this.open && this.editor != null) {
            float fPanelScale2 = panelScale(i, i2, z);
            float fVisibleLeft = (x - visibleLeft(i, i2, z)) / fPanelScale2;
            float fPanelTop = (y - panelTop(i, i2, z)) / fPanelScale2;
            if (actionMasked == 0) {
                this.editor.begin(fVisibleLeft, fPanelTop);
                if (this.editor.comparing) {
                    this.paint = this.editor.shown();
                    this.revision++;
                    return true;
                }
            }
            boolean z5 = actionMasked == 3 || actionMasked == 5;
            if (this.editor.comparing) {
                if (z5 || actionMasked == 1) {
                    this.editor.comparing = false;
                    this.paint = this.editor.preview;
                    this.x0 = Float.NaN;
                    this.revision++;
                }
                return true;
            }
            if (z5) {
                this.editor.drag = 0;
                this.x0 = Float.NaN;
                return true;
            }
            if (this.editor.drag != 0) {
                this.editor.move(fVisibleLeft, fPanelTop);
                if (this.paint != this.editor.preview || this.editor.drag < 3) {
                    this.paint = this.editor.preview;
                    this.revision++;
                }
                if (actionMasked == 1) {
                    this.editor.drag = 0;
                    this.reports.interaction();
                }
                return true;
            }
        }
        if (this.settingsPressed) {
            boolean z6 = Math.hypot((double) (x - this.x0), (double) (y - this.y0)) >= 18.0d;
            if (actionMasked == 1 && !z6) {
                panel(true);
                this.reports.settings();
            }
            if (actionMasked == 1 || actionMasked == 3 || actionMasked == 5 || z6) {
                this.settingsPressed = false;
            }
            return true;
        }
        if (actionMasked == 3 || actionMasked == 5) {
            this.confirmDown = null;
        }
        if (actionMasked == 1 && Math.hypot(x - this.x0, y - this.y0) < 18.0d) {
            if (this.clockDown) {
                long eventTime = motionEvent.getEventTime();
                long j = this.clockTap;
                if (j == 0 || eventTime - j >= 420) {
                    this.clockTap = eventTime;
                } else {
                    panel(true);
                    this.reports.settings();
                    this.clockTap = 0L;
                }
            } else if (this.open) {
                float fPanelScale3 = panelScale(i, i2, z);
                tap((x - visibleLeft(i, i2, z)) / fPanelScale3, (y - panelTop(i, i2, z)) / fPanelScale3, i, i2, z);
                this.reports.interaction();
                this.revision++;
            }
        }
        if (actionMasked == 1) {
            this.confirmDown = null;
        }
        return true;
    }

    String keys() {
        int i = this.cursor;
        if (i == 0) {
            return PROVINCES;
        }
        return i == 1 ? ABC : "0123456789ABCDEFGHJKLMNPQRSTUVWXYZ";
    }

    private void edit(float f, float f2) {
        if (f2 < 80.0f) {
            if (f > 364.0f) {
                this.draft = null;
                return;
            }
            return;
        }
        if (f2 >= 92.0f && f2 < 155.0f && f >= 26.0f && f < 418.0f) {
            this.cursor = (int) ((f - 26.0f) / 49.0f);
            return;
        }
        if (f2 >= 182.0f && f2 < 452.0f && f >= 21.0f && f < 420.0f) {
            int i = (((int) ((f2 - 182.0f) / 54.0f)) * 7) + ((int) ((f - 21.0f) / 57.0f));
            String strKeys = keys();
            if (i < strKeys.length()) {
                this.draft = this.draft.substring(0, this.cursor) + strKeys.charAt(i) + this.draft.substring(this.cursor + 1);
                this.cursor = Math.min(7, this.cursor + 1);
                return;
            }
            return;
        }
        if (PLATE_CANCEL.contains(f, f2)) {
            this.draft = null;
        } else if (PLATE_SAVE.contains(f, f2) && this.draft.indexOf(32) == -1) {
            this.plate = this.draft;
            this.draft = null;
            this.prefs.edit().putString("plate", this.plate).putString("lastNumber", this.plate).apply();
        }
    }

    private void editPaint(float f, float f2) {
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
            if (iPresetAt >= 0) {
                Paints.Editor editor = this.editor;
                editor.apply(editor.preview.material.preset(PaintMaterial.PRESETS[iPresetAt]));
            } else if (f2 >= 425.0f && f2 < 477.0f && f >= 250.0f && f < 416.0f) {
                this.editor.apply(PaintMaterial.DEFAULT);
            }
            this.paint = this.editor.preview;
            return;
        }
        if (f2 >= 309.0f && f2 <= 360.0f && f >= 56.0f && f < 320.0f) {
            this.editor.cursor = (int) ((f - 56.0f) / 44.0f);
            return;
        }
        if (f2 < 367.0f || f2 >= 473.0f || f < 24.0f || f >= 416.0f) {
            return;
        }
        this.editor.key((((int) ((f2 - 367.0f) / 53.0f)) * 8) + ((int) ((f - 24.0f) / 49.0f)));
        this.paint = this.editor.preview;
    }

    private void tap(float f, float f2, int i, int i2, boolean z) {
        if (this.editor != null) {
            editPaint(f, f2);
            return;
        }
        if (this.tipping) {
            if (f < 0.0f || f > 444.0f || f2 < 0.0f || f2 > panelHeight(z) || ((f > 357.0f && f2 < 70.0f) || (f >= 28.0f && f <= 416.0f && f2 >= 416.0f && f2 <= 468.0f))) {
                dismissTip();
                return;
            }
            return;
        }
        if (f < 0.0f || f > panelWidth() || f2 < 0.0f || f2 > panelHeight(z)) {
            panel(false);
            return;
        }
        if (this.reports.page != Reports.Page.NONE) {
            if (f2 < 80.0f && f > 357.0f) {
                this.reports.dismiss();
                return;
            }
            if (this.diagnostics && Reports.awaitingUpload(this.reports.page)) {
                if (UPLOAD_CANCEL.contains(f, f2)) {
                    this.reports.dismiss();
                    return;
                } else {
                    if (this.confirmDown == null || !UPLOAD_SEND.contains(f, f2)) {
                        return;
                    }
                    this.reports.confirmUpload(this.confirmDown, this.confirmTime);
                    return;
                }
            }
            if (!this.diagnostics && f >= 65.0f && f <= 379.0f && f2 >= 210.0f && f2 < 264.0f) {
                this.reports.openLink("https://github.com/wangsizhu0504/byd-mycar");
                return;
            }
            if (splitReport(this.reports.page)) {
                if (UPLOAD_CANCEL.contains(f, f2)) {
                    this.reports.dismiss();
                    return;
                } else {
                    if (UPLOAD_SEND.contains(f, f2)) {
                        this.reports.action();
                        return;
                    }
                    return;
                }
            }
            if (REPORT_DONE.contains(f, f2)) {
                this.reports.action();
                return;
            }
            return;
        }
        if (this.diagnostics) {
            if (f2 < 80.0f) {
                if (f > 359.0f) {
                    panel(false);
                    return;
                } else {
                    this.diagnostics = false;
                    return;
                }
            }
            if (f2 < 387.0f || f2 > 454.0f) {
                return;
            }
            if (f < (this.state.canRequest ? 147 : 216)) {
                this.refresh.run();
                return;
            } else if (!this.state.canRequest || f < 275.0f) {
                this.reports.prepare();
                return;
            } else {
                this.authorize.run();
                return;
            }
        }
        if (this.draft != null) {
            edit(f, f2);
            return;
        }
        Panel panelPanelFor = panelFor(z);
        if (this.models) {
            float f3 = (f2 - panelPanelFor.model) - 28.0f;
            int i3 = (int) ((f3 - 5.0f) / 46.0f);
            if (SettingsLayout.inControl(f) && f3 >= 0.0f && f3 < (this.catalog.models.size() * 46) + 8 && i3 >= 0 && i3 < this.catalog.models.size()) {
                this.model = this.catalog.models.get(i3);
                restorePaint();
            }
            this.models = false;
            return;
        }
        if (this.dropdown) {
            float f4 = (f2 - panelPanelFor.scene) - 23.0f;
            if (SettingsLayout.inControl(f) && f4 >= 0.0f && f4 < 162.0f) {
                this.theme = (int) (f4 / 54.0f);
                this.prefs.edit().putInt("theme", this.theme).apply();
                rememberBackground();
            }
            this.dropdown = false;
            return;
        }
        if (f2 < 62.0f) {
            float fPanelScale = panelScale(i, i2, z);
            float fVisibleLeft = (this.x0 - visibleLeft(i, i2, z)) / fPanelScale;
            float fPanelTop = (this.y0 - panelTop(i, i2, z)) / fPanelScale;
            if (f > 333.0f && fVisibleLeft > 333.0f && fPanelTop >= 0.0f && fPanelTop < 62.0f) {
                panel(false);
                return;
            }
            RectF rectF = CLOCK_SWITCH;
            if (rectF.contains(f, f2) && rectF.contains(fVisibleLeft, fPanelTop)) {
                this.showClock = !this.showClock;
                this.clockTap = 0L;
                this.prefs.edit().putBoolean("showClock", this.showClock).apply();
                return;
            }
            return;
        }
        if (this.catalog.selectable() && Math.abs(f2 - panelPanelFor.model) < 24.0f && SettingsLayout.inControl(f)) {
            this.models = true;
            return;
        }
        if (Math.abs(f2 - panelPanelFor.colors) < 26.0f && f >= 24.0f && f < 416.0f) {
            int iSwatch = SettingsLayout.swatch(f);
            if (iSwatch < this.paints.colors.length) {
                savePaint(iSwatch);
                return;
            } else {
                if (iSwatch != this.paints.colors.length || this.custom == null) {
                    return;
                }
                Paints.Editor editor = new Paints.Editor(this.paint, this.night);
                this.editor = editor;
                this.paint = editor.preview;
                return;
            }
        }
        if (Math.abs(f2 - panelPanelFor.scene) < 24.0f) {
            this.dropdown = true;
            return;
        }
        if (Math.abs(f2 - panelPanelFor.day) < 24.0f && SettingsLayout.inControl(f)) {
            this.mode = SettingsLayout.segment(f, 3);
            updateTime();
            this.prefs.edit().putInt("light", this.mode).apply();
            rememberBackground();
            return;
        }
        if (Math.abs(f2 - panelPanelFor.plate) < 24.0f && SettingsLayout.inControl(f)) {
            if (SettingsLayout.segment(f, 2) == 0) {
                this.plate = "";
                this.prefs.edit().putString("plate", "").apply();
                return;
            } else {
                this.draft = this.prefs.getString("lastNumber", "        ");
                this.cursor = 0;
                return;
            }
        }
        if (Math.abs(f2 - panelPanelFor.quality) < 24.0f && SettingsLayout.inControl(f)) {
            this.hd = SettingsLayout.segment(f, 2) == 0;
            this.prefs.edit().putBoolean("hd", this.hd).apply();
            return;
        }
        if (panelPanelFor.update.contains(f, f2)) {
            this.reports.check();
            return;
        }
        if (f2 >= panelPanelFor.diagnosticY - (panelPanelFor.row / 2) && f2 < panelPanelFor.diagnosticY + (panelPanelFor.row / 2)) {
            this.diagnostics = true;
            return;
        }
        if (panelPanelFor.confirm.contains(f, f2)) {
            panel(false);
            if (!z || this.choose == null) {
                return;
            }
            this.choose.run();
        }
    }
}
