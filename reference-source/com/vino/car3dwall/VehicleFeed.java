package com.vino.car3dwall;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageManager;
import android.os.Binder;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import android.os.SystemClock;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class VehicleFeed {
    private static final String API = "com.wzw.bydmodule.uiplus.IUiplusApi";
    private static final String BYD_MODULE_PACKAGE = "com.wzw.bydmodule";
    private static final String CALLBACK = "com.wzw.bydmodule.uiplus.IUiplusCallback";
    private static final String EMPTY = "{fields:{},canRequest:false,host:'未连接'}";
    private static final String HAN_DMI = "han-dmi-2023";
    private static final AtomicInteger LOCAL_SESSION = new AtomicInteger();
    private static final int STARTUP_SNAPSHOT_MS = 900;
    private static final int WINDOW_FLUSH_MS = 350;
    private static final int WINDOW_LIMIT = 24;
    private static final Handler worker;
    private final Context app;
    private boolean authorizing;
    private ServiceConnection connection;
    private final BiConsumer<String, JSONObject> diagnostic;
    private boolean diagnosticVisible;
    private final Consumer<String> display;
    private volatile boolean hanDmiSelected;
    private String hostLabel;
    private final Handler main;
    private boolean modelRefreshAfterAuthorization;
    private String reason;
    private final Runnable reconnect;
    private volatile Session session;
    private boolean started;
    private boolean visible;

    static {
        HandlerThread handlerThread = new HandlerThread("Han-read");
        handlerThread.start();
        worker = new Handler(handlerThread.getLooper());
    }

    /* JADX INFO: renamed from: lambda$new$0$com-vino-car3dwall-VehicleFeed, reason: not valid java name */
    /* synthetic */ void m44lambda$new$0$comvinocar3dwallVehicleFeed() {
        start("reconnect", true);
    }

    VehicleFeed(Context context, Consumer<String> consumer) {
        this(context, consumer, null);
    }

    VehicleFeed(Context context, Consumer<String> consumer, BiConsumer<String, JSONObject> biConsumer) {
        this.main = new Handler(Looper.getMainLooper());
        this.reason = "cold_start";
        this.reconnect = new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m44lambda$new$0$comvinocar3dwallVehicleFeed();
            }
        };
        this.app = context;
        this.display = consumer;
        this.diagnostic = biConsumer;
    }

    void setDiagnosticVisible(final boolean z) {
        if (this.diagnostic == null) {
            return;
        }
        final Session session = this.session;
        worker.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m45lambda$setDiagnosticVisible$1$comvinocar3dwallVehicleFeed(z, session);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setDiagnosticVisible$1$com-vino-car3dwall-VehicleFeed, reason: not valid java name */
    /* synthetic */ void m45lambda$setDiagnosticVisible$1$comvinocar3dwallVehicleFeed(boolean z, Session session) {
        if (!z && session != null) {
            session.flushWindows("hidden");
        }
        this.diagnosticVisible = z;
        if (session != null) {
            session.updateTrace();
        }
    }

    void flushDiagnostic(final Runnable runnable) {
        final Session session = this.session;
        worker.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                VehicleFeed.lambda$flushDiagnostic$2(session, runnable);
            }
        });
    }

    static /* synthetic */ void lambda$flushDiagnostic$2(Session session, Runnable runnable) {
        if (session != null) {
            try {
                session.flushWindows("export");
            } finally {
                if (runnable != null) {
                    runnable.run();
                }
            }
        }
    }

    void start() {
        start(this.started ? "visibility_resume" : "cold_start");
    }

    void start(String str) {
        start(str, false);
    }

    private void start(String str, boolean z) {
        String str2 = str == null ? "" : str;
        str2.hashCode();
        switch (str2) {
            case "visibility_resume":
            case "cold_start":
            case "refresh":
            case "acc_wake":
                this.reason = str;
                break;
            default:
                this.reason = z ? "reconnect" : "visibility_resume";
                break;
        }
        this.started = true;
        this.visible = true;
        this.main.removeCallbacks(this.reconnect);
        if (this.connection != null) {
            return;
        }
        this.hostLabel = "未找到服务";
        boolean z2 = bind(BYD_MODULE_PACKAGE, ".uiplus.UiplusExternalService") || bind("com.wzw.uisetting", ".uiplus.external.UiplusExternalService");
        Consumer<String> consumer = this.display;
        StringBuilder sb = new StringBuilder("{fields:{},host:'");
        sb.append(z2 ? "连接中" : this.hostLabel);
        sb.append("'}");
        consumer.accept(sb.toString());
        if (z2) {
            return;
        }
        this.main.postDelayed(this.reconnect, 15000L);
    }

    private boolean bind(final String str, String str2) {
        ServiceConnection serviceConnection = new ServiceConnection() { // from class: com.vino.car3dwall.VehicleFeed.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                if (VehicleFeed.this.connection != this) {
                    return;
                }
                VehicleFeed.this.clearSession();
                VehicleFeed.this.hostLabel = VehicleFeed.BYD_MODULE_PACKAGE.equals(componentName.getPackageName()) ? "BydModule" : "UiSetting";
                VehicleFeed vehicleFeed = VehicleFeed.this;
                final Session session = vehicleFeed.new Session(iBinder, vehicleFeed.hostLabel, VehicleFeed.this.reason);
                VehicleFeed.this.session = session;
                VehicleFeed.worker.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        session.open();
                    }
                });
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                if (VehicleFeed.this.connection == this) {
                    VehicleFeed.this.rebind();
                }
            }

            @Override // android.content.ServiceConnection
            public void onBindingDied(ComponentName componentName) {
                onServiceDisconnected(componentName);
            }

            @Override // android.content.ServiceConnection
            public void onNullBinding(ComponentName componentName) {
                if (VehicleFeed.this.connection == this) {
                    VehicleFeed.this.unavailable(str.endsWith("bydmodule"));
                }
            }
        };
        try {
            if (this.app.bindService(new Intent().setClassName(str, str + str2), serviceConnection, 1)) {
                this.connection = serviceConnection;
                return true;
            }
        } catch (SecurityException unused) {
            this.hostLabel = "服务拒绝访问";
        }
        unbind(serviceConnection);
        return false;
    }

    void stop() {
        this.visible = false;
        this.main.removeCallbacks(this.reconnect);
        if (this.authorizing) {
            return;
        }
        disconnect();
    }

    private void unbind(ServiceConnection serviceConnection) {
        try {
            this.app.unbindService(serviceConnection);
        } catch (IllegalArgumentException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void unavailable(boolean z) {
        disconnect();
        if (this.visible) {
            if (z && bind("com.wzw.uisetting", ".uiplus.external.UiplusExternalService")) {
                return;
            }
            this.display.accept("{fields:{},host:'服务暂不可用'}");
            this.main.postDelayed(this.reconnect, 15000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rebind() {
        disconnect();
        if (this.visible) {
            this.main.postDelayed(this.reconnect, 1500L);
        }
    }

    void disconnect() {
        ServiceConnection serviceConnection = this.connection;
        this.connection = null;
        if (serviceConnection != null) {
            unbind(serviceConnection);
        }
        clearSession();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void clearSession() {
        final Session session = this.session;
        this.session = null;
        this.authorizing = false;
        this.modelRefreshAfterAuthorization = false;
        if (session != null) {
            session.retired = true;
            Handler handler = worker;
            Objects.requireNonNull(session);
            handler.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    session.close();
                }
            });
        }
        this.display.accept(EMPTY);
    }

    void modelChanged(String str) {
        boolean zEquals = HAN_DMI.equals(str);
        if (this.hanDmiSelected == zEquals) {
            return;
        }
        this.hanDmiSelected = zEquals;
        if (!this.visible || this.connection == null) {
            return;
        }
        if (this.authorizing) {
            this.modelRefreshAfterAuthorization = true;
        } else {
            refreshModelStream();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshModelStream() {
        disconnect();
        start("refresh");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean verifiedRearFogHost(boolean z) {
        if (z && Build.VERSION.SDK_INT == 29) {
            try {
                return "2.2.1.51".equals(this.app.getPackageManager().getPackageInfo(BYD_MODULE_PACKAGE, 0).versionName);
            } catch (PackageManager.NameNotFoundException | SecurityException unused) {
            }
        }
        return false;
    }

    void authorize() {
        final Session session = this.session;
        if (session == null || this.authorizing) {
            return;
        }
        this.authorizing = true;
        Handler handler = worker;
        Objects.requireNonNull(session);
        handler.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                session.askRead();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Session extends Binder {
        private int attempt;
        private String authorizationId;
        private String capabilityId;
        private boolean filledLogged;
        private final IBinder host;
        private String id;
        private boolean initialLogged;
        private JSONArray keys;
        private final String label;
        private String lastInitial;
        private int localRequest;
        private boolean pushed;
        private String queryId;
        private boolean read;
        private boolean ready;
        private long receivedAt;
        private Readings.Query requested;
        private volatile boolean retired;
        private int sequence;
        private String streamId;
        private boolean subscribing;
        private boolean traceActive;
        private int traceSeq;
        private final String trigger;
        private long updated;
        private Readings readings = new Readings();
        private final int sid = VehicleFeed.LOCAL_SESSION.incrementAndGet();
        private final long clockBase = SystemClock.elapsedRealtime();
        private long staleAt = -1;
        private final Map<String, JSONArray> windows = new LinkedHashMap();
        private final Runnable windowFlush = new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m48lambda$new$0$comvinocar3dwallVehicleFeed$Session();
            }
        };
        private final BiConsumer<String, JSONObject> readingTrace = new BiConsumer() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda7
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                this.f$0.readingEvent((String) obj, (JSONObject) obj2);
            }
        };
        private final Runnable timeout = new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.retry();
            }
        };
        private final Runnable delayedSnapshot = new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.snapshot();
            }
        };
        private final Runnable grantTimeout = new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.expireGrant();
            }
        };
        private String stream = "未订阅";
        private String access = "未知";

        /* JADX INFO: renamed from: lambda$new$0$com-vino-car3dwall-VehicleFeed$Session, reason: not valid java name */
        /* synthetic */ void m48lambda$new$0$comvinocar3dwallVehicleFeed$Session() {
            flushWindows("timer");
        }

        Session(IBinder iBinder, String str, String str2) {
            this.host = iBinder;
            this.label = str;
            this.trigger = str2;
        }

        private long elapsed() {
            long jElapsedRealtime = this.receivedAt;
            if (jElapsedRealtime <= 0) {
                jElapsedRealtime = SystemClock.elapsedRealtime();
            }
            return Math.max(0L, jElapsedRealtime - this.clockBase);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void updateTrace() {
            boolean z = VehicleFeed.this.diagnostic != null && VehicleFeed.this.diagnosticVisible && this.read && !this.retired;
            if (z == this.traceActive) {
                if (z) {
                    this.readings.trace(this.readingTrace);
                    return;
                }
                return;
            }
            if (!z) {
                flushWindows("hidden");
            }
            this.lastInitial = null;
            this.traceActive = z;
            this.readings.trace(z ? this.readingTrace : null);
            if (z) {
                emit("session", Readings.json("phase", "authorized", "trigger", this.traceSeq == 0 ? this.trigger : "authorization"));
                this.filledLogged = false;
                this.initialLogged = false;
                JSONObject jSONObjectCapabilities = this.readings.capabilities();
                if (jSONObjectCapabilities != null) {
                    emit("capabilities", jSONObjectCapabilities);
                }
                if (this.readings.current().length() > 0) {
                    JSONObject jSONObjectSummary = this.readings.summary("initial");
                    emit("snapshot", jSONObjectSummary);
                    this.lastInitial = jSONObjectSummary.optJSONObject("values").toString();
                    this.initialLogged = true;
                }
            }
        }

        private void deliver(String str, JSONObject jSONObject) {
            Readings.put(jSONObject, "sid", Integer.valueOf(this.sid));
            int i = this.traceSeq + 1;
            this.traceSeq = i;
            Readings.put(jSONObject, "seq", Integer.valueOf(i));
            Readings.put(jSONObject, "ms", Long.valueOf(elapsed()));
            Readings.put(jSONObject, "host", "BydModule".equals(this.label) ? "bydmodule" : "uisetting");
            try {
                VehicleFeed.this.diagnostic.accept(str, jSONObject);
            } catch (RuntimeException unused) {
            }
        }

        private void emit(String str, JSONObject jSONObject) {
            if (this.traceActive) {
                deliver(str, jSONObject);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void readingEvent(String str, JSONObject jSONObject) {
            String str2;
            if (this.traceActive) {
                String strOptString = jSONObject.optString("field");
                String strOptString2 = jSONObject.optString("reason");
                if ("decision".equals(str) && strOptString.startsWith("body.windows.") && "push".equals(jSONObject.optString("source")) && ("first".equals(strOptString2) || "changed".equals(strOptString2))) {
                    JSONArray jSONArray = this.windows.get(strOptString);
                    if (jSONArray == null) {
                        if (this.windows.isEmpty()) {
                            VehicleFeed.worker.postDelayed(this.windowFlush, 350L);
                        }
                        jSONArray = new JSONArray();
                        this.windows.put(strOptString, jSONArray);
                    }
                    double dOptDouble = jSONObject.optDouble("after");
                    Long lValueOf = Long.valueOf(elapsed());
                    int i = this.traceSeq + 1;
                    this.traceSeq = i;
                    jSONArray.put(Readings.json("ms", lValueOf, "seq", Integer.valueOf(i), "value", Double.valueOf(dOptDouble)));
                    if (dOptDouble == 0.0d || dOptDouble == 100.0d) {
                        str2 = "endpoint";
                    } else {
                        str2 = jSONArray.length() >= VehicleFeed.WINDOW_LIMIT ? "limit" : null;
                    }
                    if (str2 != null) {
                        this.windows.remove(strOptString);
                        if (this.windows.isEmpty()) {
                            VehicleFeed.worker.removeCallbacks(this.windowFlush);
                        }
                        windowRecord(strOptString, jSONArray, str2);
                        return;
                    }
                    return;
                }
                emit(str, jSONObject);
            }
        }

        private void windowRecord(String str, JSONArray jSONArray, String str2) {
            if (VehicleFeed.this.diagnostic == null) {
                return;
            }
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(jSONArray.length() - 1);
            if ("timer".equals(str2) && jSONObjectOptJSONObject != null && elapsed() - jSONObjectOptJSONObject.optLong("ms", elapsed()) >= 250) {
                str2 = "quiet";
            }
            deliver("window_batch", Readings.json("field", str, "samples", jSONArray, "end", str2));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void flushWindows(String str) {
            VehicleFeed.worker.removeCallbacks(this.windowFlush);
            for (Map.Entry<String, JSONArray> entry : this.windows.entrySet()) {
                windowRecord(entry.getKey(), entry.getValue(), str);
            }
            this.windows.clear();
        }

        private void stale(String str) {
            long jElapsed = elapsed();
            if (this.traceActive) {
                long j = this.staleAt;
                if (j < 0 || jElapsed - j >= 350) {
                    this.staleAt = jElapsed;
                    emit("query", Readings.json("phase", "discarded", "request", 0, "reason", str));
                }
            }
        }

        private void queryEvent(String str, Readings.Query query, String str2) {
            if (!this.traceActive || query == null || query.diagnosticId == 0) {
                return;
            }
            JSONObject jSONObjectJson = Readings.json("phase", str, "request", Integer.valueOf(query.diagnosticId));
            if ("sent".equals(str)) {
                Readings.put(jSONObjectJson, "keys", query.keys());
                Readings.put(jSONObjectJson, "doors", query.doors());
            } else {
                long jElapsedRealtime = this.receivedAt;
                if (jElapsedRealtime <= 0) {
                    jElapsedRealtime = SystemClock.elapsedRealtime();
                }
                Readings.put(jSONObjectJson, "rtt_ms", Long.valueOf(Math.max(0L, jElapsedRealtime - query.sentMs)));
            }
            if (str2 != null) {
                Readings.put(jSONObjectJson, "reason", str2);
            }
            emit("query", jSONObjectJson);
        }

        @Override // android.os.Binder
        protected boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i == 1598968902) {
                parcel2.writeString(VehicleFeed.CALLBACK);
                return true;
            }
            if (i != 1) {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            parcel.enforceInterface(VehicleFeed.CALLBACK);
            final String string = parcel.readString();
            final String string2 = parcel.readString();
            final long jElapsedRealtime = SystemClock.elapsedRealtime();
            VehicleFeed.worker.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m49lambda$onTransact$1$comvinocar3dwallVehicleFeed$Session(jElapsedRealtime, string, string2);
                }
            });
            return true;
        }

        /* JADX INFO: renamed from: lambda$onTransact$1$com-vino-car3dwall-VehicleFeed$Session, reason: not valid java name */
        /* synthetic */ void m49lambda$onTransact$1$comvinocar3dwallVehicleFeed$Session(long j, String str, String str2) {
            if (this.retired) {
                Session session = VehicleFeed.this.session;
                if (session == null || session == this) {
                    return;
                }
                session.stale("stale_session");
                return;
            }
            String str3 = this.id;
            if (str3 == null) {
                return;
            }
            this.receivedAt = j;
            try {
                try {
                    if (!str3.equals(str)) {
                        stale("stale_session");
                    } else if (str2 == null) {
                        stale("bad_data");
                    } else {
                        receive(new JSONObject(str2));
                    }
                } catch (JSONException unused) {
                    stale("bad_data");
                    report("数据格式异常");
                }
            } finally {
                this.receivedAt = 0L;
            }
        }

        void open() {
            if (this.retired) {
                return;
            }
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                try {
                    parcelObtain.writeInterfaceToken(VehicleFeed.API);
                    parcelObtain.writeInt(3);
                    parcelObtain.writeString(VehicleFeed.this.app.getPackageName());
                    parcelObtain.writeStrongBinder(this);
                    this.host.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    JSONObject jSONObject = new JSONObject(parcelObtain2.readString());
                    if (jSONObject.has("error")) {
                        report("会话被拒绝");
                    } else {
                        JSONObject jSONObject2 = jSONObject.getJSONObject("result");
                        this.id = jSONObject2.getString("sessionId");
                        if (!this.retired) {
                            this.ready = jSONObject2.optBoolean("backendReady");
                            permissions(jSONObject2.optJSONObject("permissions"));
                            parcelObtain.recycle();
                            parcelObtain2.recycle();
                            return;
                        }
                    }
                    parcelObtain.recycle();
                    parcelObtain2.recycle();
                } catch (Throwable th) {
                    parcelObtain.recycle();
                    parcelObtain2.recycle();
                    throw th;
                }
            } catch (RemoteException | RuntimeException | JSONException e) {
                report("会话建立失败");
                if (!(e instanceof SecurityException)) {
                    VehicleFeed.this.main.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m50lambda$open$2$comvinocar3dwallVehicleFeed$Session();
                        }
                    });
                }
            }
        }

        /* JADX INFO: renamed from: lambda$open$2$com-vino-car3dwall-VehicleFeed$Session, reason: not valid java name */
        /* synthetic */ void m50lambda$open$2$comvinocar3dwallVehicleFeed$Session() {
            if (VehicleFeed.this.session == this) {
                VehicleFeed.this.unavailable("BydModule".equals(this.label));
            }
        }

        private void report(String str) {
            this.stream = str;
            StringBuilder sb = new StringBuilder("{fields:");
            sb.append(this.readings.current());
            sb.append(",host:'");
            sb.append(this.label);
            sb.append("',access:'");
            sb.append(this.access);
            sb.append("',stream:'");
            sb.append(this.stream);
            sb.append("',canRequest:");
            sb.append((this.id == null || this.read) ? false : true);
            sb.append(",updated:");
            sb.append(this.updated);
            sb.append(",fogProbe:");
            sb.append(this.readings.fogProbe());
            sb.append(",rearFogHanOnly:");
            sb.append(this.readings.rearFogHanOnly());
            sb.append("}");
            final String string = sb.toString();
            VehicleFeed.this.main.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m52lambda$report$3$comvinocar3dwallVehicleFeed$Session(string);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$report$3$com-vino-car3dwall-VehicleFeed$Session, reason: not valid java name */
        /* synthetic */ void m52lambda$report$3$comvinocar3dwallVehicleFeed$Session(String str) {
            if (VehicleFeed.this.session == this) {
                VehicleFeed.this.display.accept(str);
            }
        }

        void askRead() {
            if (this.id == null || this.read) {
                completeRequest();
                return;
            }
            this.access = "申请中";
            report("等待授权");
            String strSend = send("authorization.request", "{\"permissions\":{\"readData\":true}}");
            this.authorizationId = strSend;
            if (strSend != null) {
                VehicleFeed.worker.postDelayed(this.grantTimeout, 60000L);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void expireGrant() {
            if (this.authorizationId == null) {
                return;
            }
            this.authorizationId = null;
            this.access = "未授权";
            completeRequest();
            report("授权超时");
        }

        private void permissions(JSONObject jSONObject) {
            boolean z = jSONObject != null && jSONObject.optBoolean("readData");
            this.read = z;
            this.access = z ? "已授权" : "未授权";
            if (!z) {
                if (this.traceActive) {
                    flushWindows("revoked");
                    emit("session", Readings.json("phase", "revoked", "trigger", "authorization"));
                    this.traceActive = false;
                    this.lastInitial = null;
                }
                VehicleFeed.worker.removeCallbacks(this.timeout);
                VehicleFeed.worker.removeCallbacks(this.delayedSnapshot);
                this.readings = new Readings();
                this.updated = 0L;
                this.authorizationId = null;
                this.queryId = null;
                this.capabilityId = null;
                this.streamId = null;
                this.requested = null;
                this.pushed = false;
                this.subscribing = false;
                this.attempt = 0;
                report("等待授权");
                return;
            }
            updateTrace();
            if (this.ready) {
                subscribe();
            } else {
                report("等待后端就绪");
            }
        }

        private void subscribe() {
            if (this.ready && this.read && !this.subscribing) {
                this.subscribing = true;
                report("查询可读字段");
                this.capabilityId = send("capabilities", "{}");
                watch(8000);
            }
        }

        private void watch(int i) {
            VehicleFeed.worker.removeCallbacks(this.timeout);
            VehicleFeed.worker.postDelayed(this.timeout, i);
        }

        private void beginStream() throws JSONException {
            VehicleFeed.worker.removeCallbacks(this.delayedSnapshot);
            String str = "resubscribe";
            flushWindows("resubscribe");
            queryEvent("discarded", this.requested, "replaced");
            StringBuilder sb = new StringBuilder("han");
            int i = this.sequence + 1;
            this.sequence = i;
            sb.append(i);
            this.streamId = sb.toString();
            if (this.traceActive) {
                int i2 = this.attempt;
                String str2 = i2 == 0 ? "ready" : "resubscribe";
                if (i2 == 0) {
                    str = this.trigger;
                }
                emit("session", Readings.json("phase", str2, "trigger", str));
            }
            this.filledLogged = false;
            this.initialLogged = false;
            this.lastInitial = null;
            this.attempt++;
            this.updated = 0L;
            this.queryId = null;
            this.requested = null;
            this.pushed = false;
            this.readings.beginStream();
            String string = new JSONObject().put("subscriptionId", this.streamId).put("fields", this.keys).toString();
            report("等待首份数据");
            if (this.keys.length() > 0) {
                send("vehicle.subscribe", string);
            }
            VehicleFeed.worker.postDelayed(this.delayedSnapshot, 900L);
            watch(this.attempt == 1 ? 3000 : 8000);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void snapshot() {
            if (!this.ready || !this.read || this.id == null || this.streamId == null) {
                return;
            }
            VehicleFeed.worker.removeCallbacks(this.delayedSnapshot);
            if (this.readings.missing().length() == 0) {
                return;
            }
            queryEvent("discarded", this.requested, "replaced");
            Readings.Query queryBeginQuery = this.readings.beginQuery(SystemClock.elapsedRealtime());
            this.requested = queryBeginQuery;
            if (this.traceActive) {
                int i = this.localRequest + 1;
                this.localRequest = i;
                queryBeginQuery.diagnosticId = i;
            }
            queryEvent("sent", this.requested, null);
            String strSend = send("vehicle.get", "{\"keys\":" + this.requested.keys() + "}");
            this.queryId = strSend;
            if (strSend == null) {
                queryEvent("failed", this.requested, "send_failed");
                this.requested = null;
            }
            if (this.pushed) {
                watch(30000);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void retry() {
            if (this.read && this.id != null && this.ready) {
                if (this.streamId == null) {
                    this.subscribing = false;
                    subscribe();
                    watch(30000);
                    return;
                }
                if (this.pushed) {
                    snapshot();
                    return;
                }
                if (this.attempt == 1 && this.keys.length() > 0) {
                    send("vehicle.unsubscribe", "{\"subscriptionId\":\"" + this.streamId + "\"}");
                    try {
                        beginStream();
                        return;
                    } catch (JSONException unused) {
                        report("订阅参数异常");
                        return;
                    }
                }
                snapshot();
                report(this.readings.current().length() == 0 ? "未收到有效数据" : "仅快照");
                watch(30000);
            }
        }

        private void accept(JSONObject jSONObject, boolean z) throws JSONException {
            boolean z2;
            int length = this.readings.current().length();
            Readings readings = this.readings;
            JSONObject jSONObjectMerge = z ? readings.merge(jSONObject) : readings.snapshot(jSONObject, this.requested);
            if (!z && this.readings.repeatDoor()) {
                VehicleFeed.worker.removeCallbacks(this.delayedSnapshot);
                VehicleFeed.worker.postDelayed(this.delayedSnapshot, 900L);
            }
            if (this.traceActive && jSONObjectMerge.length() > 0 && (!(z2 = this.initialLogged) || (!z && !this.filledLogged))) {
                JSONObject jSONObjectSummary = this.readings.summary(z2 ? "filled" : "initial");
                String string = jSONObjectSummary.optJSONObject("values").toString();
                if (!string.equals(this.lastInitial)) {
                    emit("snapshot", jSONObjectSummary);
                    this.lastInitial = string;
                    this.filledLogged = this.initialLogged;
                    this.initialLogged = true;
                }
            }
            if (z && this.pushed && this.readings.lost()) {
                VehicleFeed.worker.removeCallbacks(this.delayedSnapshot);
                if (this.queryId == null) {
                    VehicleFeed.worker.postDelayed(this.delayedSnapshot, 900L);
                } else {
                    watch(30000);
                }
            }
            if (z && this.pushed && this.readings.probeLost()) {
                watch(30000);
            }
            if (!this.readings.accepted() && length == jSONObjectMerge.length()) {
                if (this.readings.probeChanged()) {
                    report(this.stream);
                }
            } else {
                if (jSONObjectMerge.length() == 0) {
                    this.updated = 0L;
                    report("未收到有效数据");
                    return;
                }
                if (this.readings.accepted()) {
                    this.updated = System.currentTimeMillis();
                    if (z && !this.pushed) {
                        this.pushed = true;
                        VehicleFeed.worker.removeCallbacks(this.timeout);
                        if (this.readings.missing().length() > 0) {
                            watch(30000);
                        }
                    }
                }
                report(this.pushed ? "推送正常" : "仅快照");
            }
        }

        private void completeRequest() {
            VehicleFeed.worker.removeCallbacks(this.grantTimeout);
            VehicleFeed.this.main.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m47lambda$completeRequest$4$comvinocar3dwallVehicleFeed$Session();
                }
            });
        }

        /* JADX INFO: renamed from: lambda$completeRequest$4$com-vino-car3dwall-VehicleFeed$Session, reason: not valid java name */
        /* synthetic */ void m47lambda$completeRequest$4$comvinocar3dwallVehicleFeed$Session() {
            if (VehicleFeed.this.session != this) {
                return;
            }
            VehicleFeed.this.authorizing = false;
            if (!VehicleFeed.this.visible) {
                VehicleFeed.this.disconnect();
            } else if (VehicleFeed.this.modelRefreshAfterAuthorization) {
                VehicleFeed.this.refreshModelStream();
            }
        }

        private void receive(JSONObject jSONObject) throws JSONException {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("result");
            String strOptString = jSONObject.isNull("requestId") ? "" : jSONObject.optString("requestId");
            if (strOptString.equals(this.authorizationId)) {
                this.authorizationId = null;
                completeRequest();
                if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.has("permissions")) {
                    permissions(jSONObjectOptJSONObject.optJSONObject("permissions"));
                    return;
                } else {
                    if (this.read) {
                        return;
                    }
                    this.access = "未授权";
                    report("等待授权");
                    return;
                }
            }
            if ("session".equals(jSONObject.optString("type"))) {
                String strOptString2 = jSONObject.optString("event");
                strOptString2.hashCode();
                switch (strOptString2) {
                    case "authorizationChanged":
                        this.authorizationId = null;
                        completeRequest();
                        permissions(jSONObject.optJSONObject("permissions"));
                        return;
                    case "closing":
                        flushWindows("disconnect");
                        if (this.traceActive) {
                            emit("session", Readings.json("phase", "host_closing", "trigger", "disconnect"));
                        }
                        VehicleFeed.this.main.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda5
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m51lambda$receive$5$comvinocar3dwallVehicleFeed$Session();
                            }
                        });
                        return;
                    case "backendReady":
                        this.ready = true;
                        subscribe();
                        return;
                    default:
                        return;
                }
            }
            if (this.read && strOptString.equals(this.capabilityId)) {
                this.capabilityId = null;
                if (jSONObjectOptJSONObject == null) {
                    jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                }
                if (jSONObjectOptJSONObject == null || jSONObject.has("error")) {
                    report("字段查询失败");
                    return;
                }
                boolean zEquals = "BydModule".equals(this.label);
                this.keys = this.readings.select(jSONObjectOptJSONObject.getJSONArray("fields"), zEquals, VehicleFeed.this.verifiedRearFogHost(zEquals), VehicleFeed.this.hanDmiSelected);
                VehicleFeed.worker.removeCallbacks(this.timeout);
                if (this.keys.length() != 0 || this.readings.hasQueries()) {
                    beginStream();
                    return;
                } else {
                    report("没有可读字段");
                    return;
                }
            }
            if (!this.read || this.streamId == null) {
                return;
            }
            if (strOptString.equals(this.queryId)) {
                this.queryId = null;
                try {
                    String str = "failed";
                    if (jSONObject.has("error")) {
                        queryEvent("failed", this.requested, "host_error");
                    } else {
                        JSONObject jSONObjectSnapshotData = Readings.snapshotData(jSONObject);
                        if (jSONObjectSnapshotData != null) {
                            str = "returned";
                        }
                        queryEvent(str, this.requested, jSONObjectSnapshotData == null ? "bad_data" : null);
                        if (jSONObjectSnapshotData != null) {
                            accept(jSONObjectSnapshotData, false);
                        }
                    }
                    return;
                } finally {
                    this.requested = null;
                }
            }
            if (strOptString.equals("vehicle.subscribe" + this.streamId) && jSONObject.has("error")) {
                report("订阅被拒绝");
                return;
            }
            if (strOptString.isEmpty() && !jSONObject.has("error") && this.streamId.equals(jSONObject.optString("subscriptionId")) && jSONObject.optJSONObject("data") != null) {
                accept(jSONObject.getJSONObject("data"), true);
                return;
            }
            if (!strOptString.isEmpty()) {
                if (!strOptString.equals("vehicle.subscribe" + this.streamId)) {
                    stale("stale_request");
                    return;
                }
            }
            if (strOptString.isEmpty() && jSONObject.has("subscriptionId") && !this.streamId.equals(jSONObject.optString("subscriptionId"))) {
                stale("stale_stream");
            }
        }

        /* JADX INFO: renamed from: lambda$receive$5$com-vino-car3dwall-VehicleFeed$Session, reason: not valid java name */
        /* synthetic */ void m51lambda$receive$5$comvinocar3dwallVehicleFeed$Session() {
            if (VehicleFeed.this.session == this) {
                VehicleFeed.this.rebind();
            }
        }

        private String send(String str, String str2) {
            String string;
            if (this.retired) {
                return null;
            }
            StringBuilder sb = new StringBuilder();
            sb.append(str);
            if (!str.startsWith("vehicle.") || "vehicle.get".equals(str)) {
                StringBuilder sb2 = new StringBuilder("-");
                int i = this.sequence + 1;
                this.sequence = i;
                sb2.append(i);
                string = sb2.toString();
            } else {
                string = this.streamId;
            }
            sb.append(string);
            String string2 = sb.toString();
            Parcel parcelObtain = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken(VehicleFeed.API);
                parcelObtain.writeString(this.id);
                parcelObtain.writeString(string2);
                parcelObtain.writeString(str);
                parcelObtain.writeString(str2);
                this.host.transact(4, parcelObtain, null, 1);
                return string2;
            } catch (RemoteException | SecurityException unused) {
                VehicleFeed.this.main.post(new Runnable() { // from class: com.vino.car3dwall.VehicleFeed$Session$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m53lambda$send$6$comvinocar3dwallVehicleFeed$Session();
                    }
                });
                return null;
            } finally {
                parcelObtain.recycle();
            }
        }

        /* JADX INFO: renamed from: lambda$send$6$com-vino-car3dwall-VehicleFeed$Session, reason: not valid java name */
        /* synthetic */ void m53lambda$send$6$comvinocar3dwallVehicleFeed$Session() {
            if (VehicleFeed.this.session == this) {
                VehicleFeed.this.rebind();
            }
        }

        void close() {
            flushWindows("disconnect");
            if (this.traceActive && VehicleFeed.this.diagnosticVisible) {
                emit("session", Readings.json("phase", "disconnect", "trigger", "disconnect"));
            }
            this.traceActive = false;
            this.readings.trace(null);
            VehicleFeed.worker.removeCallbacks(this.grantTimeout);
            VehicleFeed.worker.removeCallbacks(this.timeout);
            VehicleFeed.worker.removeCallbacks(this.delayedSnapshot);
            if (this.id == null) {
                return;
            }
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken(VehicleFeed.API);
                parcelObtain.writeString(this.id);
                this.host.transact(6, parcelObtain, parcelObtain2, 0);
            } catch (RemoteException | SecurityException unused) {
            } finally {
                this.id = null;
                parcelObtain.recycle();
                parcelObtain2.recycle();
            }
        }
    }
}
