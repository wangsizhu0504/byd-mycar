package com.vino.car3dwall;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.function.Supplier;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class UsageReporter {
    private final Context context;
    private final Desk desk;
    private boolean dirty;
    private boolean everRead;
    private final Usage ledger;
    private final SharedPreferences prefs;
    private Boolean readSuccess;
    private final Reports reports;
    private boolean started;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.vino.car3dwall.UsageReporter$$ExternalSyntheticLambda1
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return UsageReporter.lambda$new$0(runnable);
        }
    });
    private final Map<String, Object> device = new HashMap();
    private final Runnable tick = new Runnable() { // from class: com.vino.car3dwall.UsageReporter$$ExternalSyntheticLambda2
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.pump();
        }
    };
    private final Runnable checkpoint = new Runnable() { // from class: com.vino.car3dwall.UsageReporter$$ExternalSyntheticLambda3
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.save();
        }
    };
    private final Runnable preserveTime = new Runnable() { // from class: com.vino.car3dwall.UsageReporter$$ExternalSyntheticLambda4
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m40lambda$new$1$comvinocar3dwallUsageReporter();
        }
    };

    static /* synthetic */ Thread lambda$new$0(Runnable runnable) {
        return new Thread(runnable, "DriveSpm");
    }

    /* JADX INFO: renamed from: lambda$new$1$com-vino-car3dwall-UsageReporter, reason: not valid java name */
    /* synthetic */ void m40lambda$new$1$comvinocar3dwallUsageReporter() {
        save();
        pump();
    }

    UsageReporter(Context context, SharedPreferences sharedPreferences, Reports reports, final Desk desk) {
        this.desk = desk;
        this.ledger = new Usage(new Supplier() { // from class: com.vino.car3dwall.UsageReporter$$ExternalSyntheticLambda5
            @Override // java.util.function.Supplier
            public final Object get() {
                return this.f$0.m41lambda$new$2$comvinocar3dwallUsageReporter(desk);
            }
        });
        this.context = context;
        this.prefs = sharedPreferences;
        this.reports = reports;
    }

    private boolean consented() {
        return this.desk.agreed && this.desk.onlineEnabled;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: snapshot, reason: merged with bridge method [inline-methods] */
    public Map<String, Object> m41lambda$new$2$comvinocar3dwallUsageReporter(Desk desk) {
        HashMap map = new HashMap(this.device);
        map.put("vehicle_model", desk.model.id);
        map.put("theme", Desk.SCENES[desk.theme]);
        map.put("body_color", desk.paintName());
        map.put("day_night_mode", Desk.MODES[desk.mode]);
        map.put("effective_mode", desk.night ? "黑夜" : "白天");
        Object obj = this.readSuccess;
        if (obj == null) {
            obj = JSONObject.NULL;
        }
        map.put("vehicle_read_success", obj);
        map.put("vehicle_read_ever_success", Boolean.valueOf(this.everRead));
        return map;
    }

    private void start() {
        if (this.started) {
            return;
        }
        this.started = true;
        String string = this.prefs.getString("install_id", null);
        if (string == null) {
            string = UUID.randomUUID().toString();
            this.prefs.edit().putString("install_id", string).apply();
        }
        Point point = new Point();
        ((DisplayManager) this.context.getSystemService(DisplayManager.class)).getDisplay(0).getRealSize(point);
        this.device.put("install_id", string);
        this.device.put("device_model", Build.MODEL);
        this.device.put("system_version", Build.VERSION.RELEASE);
        this.device.put("resolution", point.x + "x" + point.y);
        this.everRead = this.prefs.getBoolean("vehicle_read_ever_success", false);
        restoreDeltas();
        this.ledger.restoreFrozen(this.prefs.getString("frozen_batch", null));
        this.ledger.start(SystemClock.uptimeMillis());
    }

    private void restoreDeltas() {
        Usage usage = this.ledger;
        SharedPreferences sharedPreferences = this.prefs;
        usage.millis = sharedPreferences.getLong("millis", sharedPreferences.getLong("duration", 0L) * 1000);
        for (int i = 0; i < Usage.KEYS.length; i++) {
            this.ledger.counts[i] = this.prefs.getInt(Usage.KEYS[i], 0);
        }
        String string = this.prefs.getString("notice_deltas", null);
        if (string != null) {
            try {
                JSONArray jSONArray = new JSONArray(string);
                for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                    JSONArray jSONArray2 = jSONArray.getJSONArray(i2);
                    Usage.NoticeDelta noticeDelta = new Usage.NoticeDelta(jSONArray2.getString(0), jSONArray2.getString(1));
                    for (int i3 = 0; i3 < Usage.NOTICE_KEYS.length; i3++) {
                        noticeDelta.values[Usage.NOTICE_KEYS[i3]] = jSONArray2.getLong(i3 + 2);
                    }
                    this.ledger.notices.addLast(noticeDelta);
                }
            } catch (JSONException unused) {
            }
        }
    }

    void visible(boolean z, int i) {
        if (consented()) {
            start();
            this.ledger.visible(SystemClock.uptimeMillis(), z);
            if (!z) {
                save();
            } else if (i == 0) {
                event(1);
                return;
            } else if (i == 1) {
                event(0);
                return;
            }
            pump();
        }
    }

    void vehicle(CarState carState) {
        Boolean bool;
        if (consented() && this.ledger.visible()) {
            if (carState.online) {
                bool = Boolean.TRUE;
            } else {
                bool = carState.canRequest ? Boolean.FALSE : null;
            }
            this.readSuccess = bool;
            if (!carState.online || this.everRead) {
                return;
            }
            this.everRead = true;
            this.prefs.edit().putBoolean("vehicle_read_ever_success", true).apply();
        }
    }

    void interaction() {
        if (consented() && this.ledger.interaction(SystemClock.uptimeMillis())) {
            pump();
        }
    }

    void notice(Notice notice, int i) {
        if (consented()) {
            start();
            this.ledger.notice(notice.id, notice.level, i);
            changed(i);
        }
    }

    void event(int i) {
        if (consented()) {
            start();
            this.ledger.event(i);
            changed(i);
        }
    }

    private void changed(int i) {
        if (i != 5) {
            this.ledger.interaction(SystemClock.uptimeMillis());
        }
        if (!this.dirty) {
            this.dirty = true;
            this.main.postDelayed(this.checkpoint, 2000L);
        }
        pump();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void save() {
        this.main.removeCallbacks(this.checkpoint);
        this.dirty = false;
        this.ledger.accrue(SystemClock.uptimeMillis());
        SharedPreferences.Editor editorRemove = this.prefs.edit().putLong("millis", this.ledger.millis).remove("duration");
        for (int i = 0; i < Usage.KEYS.length; i++) {
            editorRemove.putInt(Usage.KEYS[i], (int) this.ledger.counts[i]);
        }
        if (this.ledger.notices.isEmpty()) {
            editorRemove.remove("notice_deltas");
        } else {
            JSONArray jSONArray = new JSONArray();
            for (Usage.NoticeDelta noticeDelta : this.ledger.notices) {
                JSONArray jSONArrayPut = new JSONArray().put(noticeDelta.id).put(noticeDelta.level);
                for (int i2 : Usage.NOTICE_KEYS) {
                    jSONArrayPut.put(noticeDelta.values[i2]);
                }
                jSONArray.put(jSONArrayPut);
            }
            editorRemove.putString("notice_deltas", jSONArray.toString());
        }
        editorRemove.putString("frozen_batch", this.ledger.frozen());
        editorRemove.apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pump() {
        if (this.started && consented()) {
            this.main.removeCallbacks(this.tick);
            this.main.removeCallbacks(this.preserveTime);
            long jUptimeMillis = SystemClock.uptimeMillis();
            long jDue = this.ledger.due(jUptimeMillis);
            if (jDue == Long.MAX_VALUE) {
                return;
            }
            if (jDue > jUptimeMillis) {
                if (jDue <= jUptimeMillis + 30000 || !this.ledger.visible()) {
                    this.main.postAtTime(this.tick, jDue);
                    return;
                } else {
                    this.main.postDelayed(this.preserveTime, 30000L);
                    return;
                }
            }
            final Usage.Batch batchTake = this.ledger.take(jUptimeMillis);
            save();
            this.worker.execute(new Runnable() { // from class: com.vino.car3dwall.UsageReporter$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m43lambda$pump$4$comvinocar3dwallUsageReporter(batchTake);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$pump$4$com-vino-car3dwall-UsageReporter, reason: not valid java name */
    /* synthetic */ void m43lambda$pump$4$comvinocar3dwallUsageReporter(Usage.Batch batch) {
        final boolean z;
        try {
            if (!consented()) {
                return;
            }
            this.reports.api.usage(batch);
            z = true;
        } catch (IOException | RuntimeException | JSONException unused) {
            z = false;
        }
        this.main.post(new Runnable() { // from class: com.vino.car3dwall.UsageReporter$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m42lambda$pump$3$comvinocar3dwallUsageReporter(z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$pump$3$com-vino-car3dwall-UsageReporter, reason: not valid java name */
    /* synthetic */ void m42lambda$pump$3$comvinocar3dwallUsageReporter(boolean z) {
        this.ledger.complete(SystemClock.uptimeMillis(), z);
        save();
        pump();
    }
}
