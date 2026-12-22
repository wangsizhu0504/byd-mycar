package com.vino.car3dwall;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import java.util.Iterator;
import java.util.function.BiConsumer;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.IntSupplier;
import java.util.function.Supplier;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class VehicleLink {
    private JSONObject bridge;
    private final BooleanSupplier detailConsent;
    private final Consumer<CarState> display;
    private final VehicleFeed feed;
    private final DriveLog log;
    private final Supplier<String> model;
    private final SharedPreferences prefs;
    private long started;
    private boolean visible;
    private boolean wallpaper;

    static /* synthetic */ String lambda$new$0() {
        return null;
    }

    static /* synthetic */ int lambda$new$1() {
        return 0;
    }

    static /* synthetic */ boolean lambda$new$2() {
        return false;
    }

    VehicleLink(Context context, Consumer<CarState> consumer, DriveLog driveLog) {
        this(context, consumer, driveLog, new Supplier() { // from class: com.vino.car3dwall.VehicleLink$$ExternalSyntheticLambda0
            @Override // java.util.function.Supplier
            public final Object get() {
                return VehicleLink.lambda$new$0();
            }
        }, new IntSupplier() { // from class: com.vino.car3dwall.VehicleLink$$ExternalSyntheticLambda1
            @Override // java.util.function.IntSupplier
            public final int getAsInt() {
                return VehicleLink.lambda$new$1();
            }
        }, new BooleanSupplier() { // from class: com.vino.car3dwall.VehicleLink$$ExternalSyntheticLambda2
            @Override // java.util.function.BooleanSupplier
            public final boolean getAsBoolean() {
                return VehicleLink.lambda$new$2();
            }
        });
    }

    VehicleLink(final Context context, Consumer<CarState> consumer, final DriveLog driveLog, final Supplier<String> supplier, final IntSupplier intSupplier, BooleanSupplier booleanSupplier) {
        this.bridge = new JSONObject();
        this.log = driveLog;
        this.detailConsent = booleanSupplier;
        this.model = supplier;
        this.prefs = context.getSharedPreferences("drive", 0);
        this.display = consumer;
        this.feed = new VehicleFeed(context, new Consumer() { // from class: com.vino.car3dwall.VehicleLink$$ExternalSyntheticLambda3
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.receive((String) obj);
            }
        }, new BiConsumer() { // from class: com.vino.car3dwall.VehicleLink$$ExternalSyntheticLambda4
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                VehicleLink.lambda$new$3(supplier, intSupplier, context, driveLog, (String) obj, (JSONObject) obj2);
            }
        });
    }

    static /* synthetic */ void lambda$new$3(Supplier supplier, IntSupplier intSupplier, Context context, DriveLog driveLog, String str, JSONObject jSONObject) {
        boolean zEquals = "session".equals(str);
        int i = 0;
        int i2 = 1;
        boolean z = "decision".equals(str) && "display.dayNightMode".equals(jSONObject.optString("field"));
        int length = jSONObject.length();
        if (!zEquals && !z) {
            i2 = 0;
        }
        Object[] objArr = new Object[2 * (length + i2)];
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            int i3 = i + 1;
            objArr[i] = next;
            i += 2;
            objArr[i3] = jSONObject.opt(next);
        }
        if (zEquals) {
            objArr[i] = "model";
            objArr[i + 1] = supplier.get();
        } else if (z) {
            objArr[i] = "theme_source";
            objArr[i + 1] = themeSource(intSupplier.getAsInt(), jSONObject.optInt("after", -1), context.getResources().getConfiguration().uiMode & 48);
        }
        driveLog.info("vehicle_detail", str, objArr);
    }

    static String themeSource(int i, int i2, int i3) {
        if (i != 0) {
            return "manual";
        }
        if (i2 == 16 || i2 == 32) {
            return "vehicle";
        }
        return (i3 == 16 || i3 == 32) ? "system" : "time";
    }

    void start() {
        start("cold_start");
    }

    void start(String str) {
        this.started = SystemClock.uptimeMillis();
        this.visible = true;
        diagnosticConsentChanged();
        modelChanged();
        this.feed.start(str);
    }

    void stop() {
        this.visible = false;
        diagnosticConsentChanged();
        this.feed.stop();
    }

    void refresh() {
        stop();
        start("refresh");
    }

    void modelChanged() {
        this.feed.modelChanged(this.model.get());
    }

    void diagnosticConsentChanged() {
        this.feed.setDiagnosticVisible(this.visible && this.detailConsent.getAsBoolean());
    }

    void flushDiagnostic(Runnable runnable) {
        this.feed.flushDiagnostic(runnable);
    }

    void wallpaper(boolean z) {
        this.wallpaper = z;
        requestIfNeeded();
    }

    private void requestIfNeeded() {
        if (this.wallpaper && this.bridge.optBoolean("canRequest") && !this.prefs.getBoolean("requested", false)) {
            authorize();
        }
    }

    void authorize() {
        this.prefs.edit().putBoolean("requested", true).apply();
        this.feed.authorize();
    }

    void receive(String str) {
        try {
            this.bridge = new JSONObject(str);
        } catch (JSONException unused) {
            this.bridge = new JSONObject();
        }
        if (this.started != 0 && this.bridge.optLong("updated") > 0) {
            this.log.info("vehicle", "first_snapshot", "ms", Long.valueOf(SystemClock.uptimeMillis() - this.started));
            this.started = 0L;
        }
        this.display.accept(new CarState(this.bridge));
        requestIfNeeded();
    }
}
