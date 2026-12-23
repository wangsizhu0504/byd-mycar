package com.vino.car3dwall;

import android.app.ActivityManager;
import android.content.Context;
import android.hardware.display.DisplayManager;
import android.opengl.GLES30;
import android.os.Debug;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.os.UserManager;
import android.util.Log;
import android.view.Choreographer;
import android.view.Display;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.widget.Toast;
import java.util.Objects;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.IntSupplier;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes.dex */
final class RenderSlot {
    private static final long IDLE_CLOSE_MS = 30000;
    private static final long RECOVERY_INTERVAL_MS = 10000;
    private static final String TAG = "HanRender";
    private static RenderSlot shared;
    private boolean awaitingModelFrame;
    private boolean awaitingVsync;
    private Host bound;
    private final Context context;
    private volatile Host current;
    final Desk desk;
    private Choreographer display;
    private boolean dragged;
    private EglWindow egl;
    private VehicleLink feed;
    private int gpuFailures;
    private boolean loaded;
    private final DriveLog log;
    private boolean loggedSurface;
    private long nextMemoryCheck;
    private volatile Orbit orbit;
    private int owners;
    private boolean previouslyActivated;
    private VehicleProfile profile;
    private int refreshHz;
    private Renderer renderer;
    private AssetVehicleSource source;
    private long start;
    private boolean weatherOnly;
    private final Handler worker;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable tick = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda16
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.clock();
        }
    };
    private final Runnable effect = new RenderSlot$$ExternalSyntheticLambda4(this);
    private final Host[] hosts = new Host[3];
    private volatile Quality quality = Quality.FULL;
    private final Runnable recover = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda17
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.checkMemory();
        }
    };
    private final AtomicBoolean pending = new AtomicBoolean();
    private final Runnable schedule = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda18
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.scheduleFrame();
        }
    };
    private final Choreographer.FrameCallback frame = new Choreographer.FrameCallback() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda19
        @Override // android.view.Choreographer.FrameCallback
        public final void doFrame(long j) {
            this.f$0.onDisplayFrame(j);
        }
    };
    private final Runnable idleClose = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda20
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.closeIdlePanel();
        }
    };
    private final AtomicBoolean dirty = new AtomicBoolean();

    enum Quality {
        FULL,
        BACKGROUND
    }

    static /* synthetic */ int access$006(RenderSlot renderSlot) {
        int i = renderSlot.owners - 1;
        renderSlot.owners = i;
        return i;
    }

    static /* synthetic */ int access$008(RenderSlot renderSlot) {
        int i = renderSlot.owners;
        renderSlot.owners = i + 1;
        return i;
    }

    static RenderSlot get(Context context) {
        if (shared == null) {
            shared = new RenderSlot(context.getApplicationContext());
        }
        if (!shared.desk.unlocked && ((UserManager) context.getSystemService(UserManager.class)).isUserUnlocked()) {
            shared.unlock();
        }
        return shared;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onDisplayFrame(long j) {
        long j2 = j / 1000000;
        this.awaitingVsync = false;
        if (this.weatherOnly && this.loaded && this.current != null && !this.renderer.weatherDue(SystemClock.uptimeMillis(), j2)) {
            awaitFrame(true);
            return;
        }
        if (this.desk.shouldSkipFrame(j2)) {
            awaitFrame(false);
            return;
        }
        Host host = this.current;
        if (host != null) {
            draw(host, false, j2);
        }
    }

    private RenderSlot(Context context) {
        this.context = context;
        try {
            Desk desk = new Desk(context.createDeviceProtectedStorageContext().getSharedPreferences("wallpaperBackground", 0), new VehicleCatalog(context.getAssets()));
            this.desk = desk;
            desk.loadPaints(context.getAssets());
            desk.updateTime(context.getResources().getConfiguration().uiMode);
            this.log = new DriveLog(context);
            HandlerThread handlerThread = new HandlerThread("HanGL");
            handlerThread.start();
            this.worker = new Handler(handlerThread.getLooper());
        } catch (Exception e) {
            throw new IllegalStateException("catalog.json", e);
        }
    }

    private void unlock() {
        VehicleProfile vehicleProfile;
        Desk desk = this.desk;
        desk.reports = new Reports(this.context, desk, this.log, new RenderSlot$$ExternalSyntheticLambda4(this));
        this.desk.consent = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.activate();
            }
        };
        Context context = this.context;
        Consumer consumer = new Consumer() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda6
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.receive((CarState) obj);
            }
        };
        DriveLog driveLog = this.log;
        Supplier supplier = new Supplier() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda7
            @Override // java.util.function.Supplier
            public final Object get() {
                return this.f$0.m22lambda$unlock$0$comvinocar3dwallRenderSlot();
            }
        };
        IntSupplier intSupplier = new IntSupplier() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda8
            @Override // java.util.function.IntSupplier
            public final int getAsInt() {
                return this.f$0.m23lambda$unlock$1$comvinocar3dwallRenderSlot();
            }
        };
        final Desk desk2 = this.desk;
        Objects.requireNonNull(desk2);
        final VehicleLink vehicleLink = new VehicleLink(context, consumer, driveLog, supplier, intSupplier, new BooleanSupplier() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda9
            @Override // java.util.function.BooleanSupplier
            public final boolean getAsBoolean() {
                return desk2.vehicleDetailAllowed();
            }
        });
        this.desk.diagnosticConsentChanged = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                vehicleLink.diagnosticConsentChanged();
            }
        };
        this.feed = vehicleLink;
        this.desk.reports.beforeArchive(new Consumer() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda11
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m25lambda$unlock$3$comvinocar3dwallRenderSlot(vehicleLink, (Runnable) obj);
            }
        });
        Desk desk3 = this.desk;
        final VehicleLink vehicleLink2 = this.feed;
        Objects.requireNonNull(vehicleLink2);
        desk3.refresh = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                vehicleLink2.refresh();
            }
        };
        Desk desk4 = this.desk;
        final VehicleLink vehicleLink3 = this.feed;
        Objects.requireNonNull(vehicleLink3);
        desk4.authorize = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                vehicleLink3.authorize();
            }
        };
        this.desk.restore(this.context.getSharedPreferences("drive", 0));
        Orbit orbit = this.orbit;
        if (orbit != null && (vehicleProfile = this.profile) != null && vehicleProfile.id.equals(this.desk.model.id)) {
            orbit.restore(this.desk.prefs);
        }
        Log.i(TAG, "user unlocked");
        if (this.current != null) {
            if (this.desk.agreed) {
                activate();
            }
            request();
        }
    }

    /* JADX INFO: renamed from: lambda$unlock$0$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ String m22lambda$unlock$0$comvinocar3dwallRenderSlot() {
        return this.desk.model.id;
    }

    /* JADX INFO: renamed from: lambda$unlock$1$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ int m23lambda$unlock$1$comvinocar3dwallRenderSlot() {
        return this.desk.mode;
    }

    /* JADX INFO: renamed from: lambda$unlock$2$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ void m24lambda$unlock$2$comvinocar3dwallRenderSlot(Runnable runnable) {
        this.main.post(runnable);
    }

    /* JADX INFO: renamed from: lambda$unlock$3$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ void m25lambda$unlock$3$comvinocar3dwallRenderSlot(VehicleLink vehicleLink, final Runnable runnable) {
        vehicleLink.flushDiagnostic(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m24lambda$unlock$2$comvinocar3dwallRenderSlot(runnable);
            }
        });
    }

    final class Host {
        volatile CountDownLatch detached;
        int height;
        final int priority;
        volatile Surface surface;
        boolean visible;
        int width;

        Host(int i) {
            this.priority = i;
            RenderSlot.access$008(RenderSlot.this);
        }

        void dispose() {
            show(false);
            if (RenderSlot.access$006(RenderSlot.this) == 0) {
                RenderSlot.this.worker.post(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$Host$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m27lambda$dispose$0$comvinocar3dwallRenderSlot$Host();
                    }
                });
            }
        }

        /* JADX INFO: renamed from: lambda$dispose$0$com-vino-car3dwall-RenderSlot$Host, reason: not valid java name */
        /* synthetic */ void m27lambda$dispose$0$comvinocar3dwallRenderSlot$Host() {
            if (RenderSlot.this.current == null) {
                RenderSlot.this.release();
            }
        }

        void show(boolean z) {
            show(z, false);
        }

        void show(boolean z, boolean z2) {
            this.visible = z;
            RenderSlot.this.select(this, z && z2);
        }

        void resize(SurfaceHolder surfaceHolder, int i, int i2) {
            boolean z = this.surface == null;
            this.width = i;
            this.height = i2;
            this.surface = (i <= 0 || i2 <= 0) ? null : surfaceHolder.getSurface();
            RenderSlot.this.select(this);
            if (!z || this.priority != 0 || this.surface == null || this.visible) {
                return;
            }
            RenderSlot.this.worker.post(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$Host$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m28lambda$resize$1$comvinocar3dwallRenderSlot$Host();
                }
            });
        }

        /* JADX INFO: renamed from: lambda$resize$1$com-vino-car3dwall-RenderSlot$Host, reason: not valid java name */
        /* synthetic */ void m28lambda$resize$1$comvinocar3dwallRenderSlot$Host() {
            if (RenderSlot.this.current != null || this.surface == null || RenderSlot.this.loaded) {
                return;
            }
            RenderSlot.this.draw(this, true);
            if (RenderSlot.this.current != this) {
                RenderSlot.this.unbind();
            }
        }

        void redraw() {
            if (RenderSlot.this.current == this) {
                RenderSlot.this.request();
            }
        }

        void destroy() {
            this.surface = null;
            RenderSlot.this.select(this);
            CountDownLatch countDownLatch = this.detached;
            if (countDownLatch == null) {
                return;
            }
            long jUptimeMillis = SystemClock.uptimeMillis();
            RenderSlot.this.worker.postAtFrontOfQueue(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$Host$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m26lambda$destroy$2$comvinocar3dwallRenderSlot$Host();
                }
            });
            boolean z = false;
            while (countDownLatch.getCount() != 0) {
                try {
                    if (!countDownLatch.await(1000L, TimeUnit.MILLISECONDS)) {
                        RenderSlot.this.log.info("egl", "detach_pending", "host", Integer.valueOf(this.priority), "ms", Long.valueOf(SystemClock.uptimeMillis() - jUptimeMillis));
                        Log.w(RenderSlot.TAG, "waiting for EGL detach, host=" + this.priority);
                    }
                } catch (InterruptedException unused) {
                    z = true;
                }
            }
            if (z) {
                Thread.currentThread().interrupt();
            }
            long jUptimeMillis2 = SystemClock.uptimeMillis() - jUptimeMillis;
            RenderSlot.this.log.info("egl", "destroy_wait", "host", Integer.valueOf(this.priority), "ms", Long.valueOf(jUptimeMillis2));
            if (jUptimeMillis2 >= 100) {
                Log.w(RenderSlot.TAG, "surface detach ms=" + jUptimeMillis2);
            }
        }

        /* JADX INFO: renamed from: lambda$destroy$2$com-vino-car3dwall-RenderSlot$Host, reason: not valid java name */
        /* synthetic */ void m26lambda$destroy$2$comvinocar3dwallRenderSlot$Host() {
            if (RenderSlot.this.bound == this) {
                RenderSlot.this.unbind();
            }
        }

        void touch(MotionEvent motionEvent) {
            Orbit orbit = RenderSlot.this.orbit;
            if (RenderSlot.this.desk.unlocked && RenderSlot.this.current == this && orbit != null) {
                if (RenderSlot.this.quality == Quality.BACKGROUND && RenderSlot.this.desk.agreed && RenderSlot.this.desk.reports.notices.active == null) {
                    return;
                }
                int actionMasked = motionEvent.getActionMasked();
                if (actionMasked == 0) {
                    RenderSlot.this.worker.removeCallbacks(RenderSlot.this.idleClose);
                    RenderSlot.this.dragged = false;
                }
                int i = RenderSlot.this.desk.revision;
                boolean z = RenderSlot.this.desk.settingsPressed;
                VehicleEntry vehicleEntry = RenderSlot.this.desk.model;
                if (RenderSlot.this.desk.touch(motionEvent, this.width, this.height, this.priority == 1, orbit.inspecting())) {
                    if (RenderSlot.this.desk.model != vehicleEntry && RenderSlot.this.feed != null) {
                        RenderSlot.this.feed.modelChanged();
                    }
                    if (z != RenderSlot.this.desk.settingsPressed) {
                        RenderSlot.this.request();
                    }
                    if (actionMasked == 1 || i != RenderSlot.this.desk.revision) {
                        RenderSlot.this.dirty.set(true);
                        RenderSlot.this.request();
                    }
                    if ((actionMasked == 1 || actionMasked == 3) && RenderSlot.this.desk.open && RenderSlot.this.desk.agreed && RenderSlot.this.desk.reports.notices.active == null) {
                        RenderSlot.this.worker.postDelayed(RenderSlot.this.idleClose, RenderSlot.IDLE_CLOSE_MS);
                        return;
                    }
                    return;
                }
                boolean zInspecting = orbit.inspecting();
                if (orbit.touch(motionEvent, this.width, this.height, RenderSlot.this.desk.state.tyres)) {
                    if (!zInspecting && orbit.inspecting()) {
                        RenderSlot.this.desk.reports.tyres();
                    }
                    if (actionMasked == 2) {
                        if (!RenderSlot.this.dragged) {
                            RenderSlot.this.desk.reports.rotation();
                            RenderSlot.this.dragged = true;
                        } else {
                            RenderSlot.this.desk.reports.interaction();
                        }
                    }
                    RenderSlot.this.dirty.set(true);
                    RenderSlot.this.request();
                }
                if ((actionMasked == 1 || actionMasked == 3) && RenderSlot.this.desk.open && RenderSlot.this.desk.agreed && RenderSlot.this.desk.reports.notices.active == null) {
                    RenderSlot.this.worker.postDelayed(RenderSlot.this.idleClose, RenderSlot.IDLE_CLOSE_MS);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void activate() {
        activate(false);
    }

    private void activate(boolean z) {
        String str;
        if (this.current == null) {
            return;
        }
        this.log.visible(true);
        this.desk.reports.visible(true, this.current.priority);
        VehicleLink vehicleLink = this.feed;
        if (z) {
            str = "acc_wake";
        } else {
            str = this.previouslyActivated ? "visibility_resume" : "cold_start";
        }
        vehicleLink.start(str);
        this.previouslyActivated = true;
        this.feed.wallpaper(this.current.priority != 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void select(Host host) {
        select(host, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void select(Host host, boolean z) {
        if (host.visible && host.surface != null) {
            this.hosts[host.priority] = host;
        } else if (this.hosts[host.priority] == host) {
            this.hosts[host.priority] = null;
        }
        Host[] hostArr = this.hosts;
        Host host2 = hostArr[2];
        if (host2 == null && (host2 = hostArr[1]) == null) {
            host2 = hostArr[0];
        }
        if (host2 != this.current || host2 == host) {
            Orbit orbit = this.orbit;
            if (host2 != this.current && orbit != null) {
                orbit.stop();
            }
            boolean z2 = this.current == null && host2 != null;
            boolean z3 = this.current != null && host2 == null;
            if (this.current != host2 && this.desk.open) {
                this.desk.panel(false);
            }
            if (this.current != null && host2 != null && host2 != this.current) {
                this.dirty.set(true);
            }
            boolean z4 = host2 != this.current;
            this.current = host2;
            if (z2) {
                this.start = SystemClock.uptimeMillis();
                if (this.desk.agreed) {
                    activate(z && host2 == host);
                }
                this.worker.post(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.scheduleRecovery();
                    }
                });
                configurationChanged(this.context.getResources().getConfiguration().uiMode);
                scheduleClock();
            } else if (z4 && this.desk.agreed) {
                if (host2 != null) {
                    this.desk.reports.visible(false, 0);
                    this.desk.reports.visible(true, host2.priority);
                }
                this.feed.wallpaper((host2 == null || host2.priority == 1) ? false : true);
            }
            if (z3) {
                this.start = 0L;
                this.main.removeCallbacks(this.tick);
                this.worker.removeCallbacks(this.recover);
                this.worker.removeCallbacks(this.effect);
                if (this.desk.agreed) {
                    this.desk.reports.visible(false, 0);
                    this.feed.stop();
                    this.log.visible(false);
                }
            }
            if (host2 == null) {
                this.worker.removeCallbacks(this.idleClose);
                this.worker.post(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m20lambda$select$4$comvinocar3dwallRenderSlot();
                    }
                });
            } else {
                request();
            }
        }
    }

    /* JADX INFO: renamed from: lambda$select$4$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ void m20lambda$select$4$comvinocar3dwallRenderSlot() {
        if (this.current != null) {
            return;
        }
        if (this.awaitingVsync) {
            this.display.removeFrameCallback(this.frame);
            this.awaitingVsync = false;
        }
        unbind();
    }

    void configurationChanged(int i) {
        this.desk.updateTime(i);
        if (this.current != null) {
            this.log.info("display", "theme", "system_night", Integer.valueOf(i & 48), "mode", Integer.valueOf(this.desk.mode));
        }
        if (this.current != null) {
            request();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void clock() {
        this.desk.updateTime(this.context.getResources().getConfiguration().uiMode);
        request();
        scheduleClock();
    }

    private void scheduleClock() {
        this.main.postDelayed(this.tick, 60000 - (System.currentTimeMillis() % 60000));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void receive(CarState carState) {
        CarState carState2 = this.desk.state;
        this.desk.updateVehicle(carState);
        this.desk.reports.usage.vehicle(carState);
        if (!carState2.sameStatus(carState)) {
            this.log.info("vehicle", "status", "source", "UiPlus", "online", Boolean.valueOf(carState.online), "can_request", Boolean.valueOf(carState.canRequest), "fields", Integer.valueOf(carState.count));
        }
        boolean z = !carState2.sameReadings(carState);
        boolean z2 = this.desk.open && (!carState2.sameStatus(carState) || (this.desk.diagnostics && !(carState2.updated == carState.updated && carState2.sameFogProbe(carState))));
        if (z || z2) {
            Orbit orbit = this.orbit;
            if (z2 || (orbit != null && orbit.inspecting())) {
                synchronized (this.desk) {
                    this.desk.revision++;
                }
            }
            if (z) {
                this.dirty.set(true);
            }
            if (this.current == null || this.quality == Quality.BACKGROUND) {
                return;
            }
            request();
        }
    }

    boolean closePanel() {
        if (this.desk.agreed && !this.desk.reports.notices.back()) {
            if (!this.desk.open) {
                return false;
            }
            if (!this.desk.cancelPaint() && !this.desk.dismissTip()) {
                this.desk.panel(false);
            }
            this.worker.removeCallbacks(this.idleClose);
            if (this.desk.open) {
                this.worker.postDelayed(this.idleClose, IDLE_CLOSE_MS);
            }
            this.dirty.set(true);
            request();
        }
        return true;
    }

    void trim(final int i) {
        if (i == 20) {
            return;
        }
        this.log.trim(i);
        final boolean z = i == 15;
        Runnable runnable = new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m21lambda$trim$5$comvinocar3dwallRenderSlot(z, i);
            }
        };
        if (z) {
            this.worker.postAtFrontOfQueue(runnable);
        } else {
            this.worker.post(runnable);
        }
    }

    /* JADX INFO: renamed from: lambda$trim$5$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ void m21lambda$trim$5$comvinocar3dwallRenderSlot(boolean z, int i) {
        if (z) {
            changeQuality(Quality.BACKGROUND);
            this.nextMemoryCheck = SystemClock.uptimeMillis() + RECOVERY_INTERVAL_MS;
        }
        if (this.current == null && (z || i == 10 || i >= 40)) {
            release();
        } else {
            if (this.current == null || this.quality == Quality.FULL) {
                return;
            }
            scheduleRecovery();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scheduleRecovery() {
        this.worker.removeCallbacks(this.recover);
        if (this.quality == Quality.FULL || this.current == null || this.gpuFailures >= 2) {
            return;
        }
        this.worker.postAtTime(this.recover, this.nextMemoryCheck);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkMemory() {
        if (this.current == null) {
            return;
        }
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) this.context.getSystemService(ActivityManager.class)).getMemoryInfo(memoryInfo);
        boolean zCanRecover = canRecover(memoryInfo);
        this.log.info("memory", "recheck", "mode", this.quality.name(), "available_mb", Long.valueOf(memoryInfo.availMem / 1048576), "threshold_mb", Long.valueOf(memoryInfo.threshold / 1048576), "low", Boolean.valueOf(memoryInfo.lowMemory), "ready", Boolean.valueOf(zCanRecover));
        if (zCanRecover) {
            changeQuality(Quality.FULL);
        }
        this.nextMemoryCheck = SystemClock.uptimeMillis() + RECOVERY_INTERVAL_MS;
        scheduleRecovery();
    }

    static boolean canRecover(ActivityManager.MemoryInfo memoryInfo) {
        return !memoryInfo.lowMemory && memoryInfo.availMem - memoryInfo.threshold >= 134217728;
    }

    private void changeQuality(Quality quality) {
        if (quality == this.quality) {
            return;
        }
        this.log.finishFrames();
        this.log.info("render", "quality", "from", this.quality.name(), "to", quality.name());
        Log.i(TAG, "quality " + this.quality + " -> " + quality);
        this.quality = quality;
        this.worker.removeCallbacks(this.effect);
        if (quality == Quality.BACKGROUND) {
            if (this.desk.open) {
                this.desk.panel(false);
            }
            if (this.orbit != null) {
                this.orbit.stop();
            }
            if (this.loaded) {
                this.renderer.releaseModel();
            }
            this.loaded = false;
            this.worker.removeCallbacks(this.idleClose);
        }
        this.start = 0L;
        this.dirty.set(true);
        if (this.current != null) {
            request();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeIdlePanel() {
        if (this.desk.open) {
            this.desk.panel(false);
            this.dirty.set(true);
            request();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void request() {
        if (this.current == null || !this.pending.compareAndSet(false, true)) {
            return;
        }
        this.worker.post(this.schedule);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scheduleFrame() {
        this.pending.set(false);
        Host host = this.current;
        if (host == null) {
            return;
        }
        if (!this.loaded || this.bound != host) {
            if (this.awaitingVsync) {
                this.display.removeFrameCallback(this.frame);
                this.awaitingVsync = false;
            }
            draw();
            return;
        }
        awaitFrame(false);
    }

    private void awaitFrame(boolean z) {
        if (this.awaitingVsync) {
            if (z) {
                return;
            }
            this.weatherOnly = false;
        } else {
            this.weatherOnly = z;
            if (this.display == null) {
                this.display = Choreographer.getInstance();
            }
            this.awaitingVsync = true;
            this.display.postFrameCallback(this.frame);
        }
    }

    private boolean bind(Host host, boolean z) {
        if (this.bound == host) {
            if (host.surface != null) {
                return z || host == this.current;
            }
            return false;
        }
        host.detached = new CountDownLatch(1);
        this.bound = host;
        Surface surface = host.surface;
        if (surface == null || (!z && host != this.current)) {
            unbind();
            return false;
        }
        this.egl.attach(surface);
        this.log.info("egl", "attach", "host", Integer.valueOf(host.priority), "warm", Boolean.valueOf(this.loaded));
        Log.i(TAG, "host=" + host.priority + " " + host.width + "x" + host.height + " warm=" + this.loaded);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void unbind() {
        if (this.bound == null) {
            return;
        }
        Renderer renderer = this.renderer;
        if (renderer != null) {
            renderer.pause();
        }
        try {
            this.egl.detach();
            this.bound.detached.countDown();
            this.bound.detached = null;
            this.bound = null;
            this.log.finishFrames();
        } catch (Throwable th) {
            this.bound.detached.countDown();
            this.bound.detached = null;
            this.bound = null;
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void release() {
        Orbit orbit = this.orbit;
        if (orbit != null) {
            orbit.stop();
        }
        if (this.egl == null) {
            return;
        }
        unbind();
        Renderer renderer = this.renderer;
        if (renderer != null) {
            renderer.close();
        }
        this.egl.close();
        this.egl = null;
        this.renderer = null;
        this.loaded = false;
        this.log.info("egl", "released", new Object[0]);
        Log.i(TAG, "released");
    }

    private void draw() {
        Host host = this.current;
        if (host != null) {
            draw(host, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void draw(Host host, boolean z) {
        draw(host, z, SystemClock.uptimeMillis());
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v11, types: [com.vino.car3dwall.Orbit] */
    /* JADX WARN: Type inference failed for: r12v5, types: [com.vino.car3dwall.Desk] */
    /* JADX WARN: Type inference failed for: r12v6 */
    /* JADX WARN: Type inference failed for: r12v7 */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v16 */
    /* JADX WARN: Type inference failed for: r7v22 */
    /* JADX WARN: Type inference failed for: r7v23 */
    /* JADX WARN: Type inference failed for: r7v24 */
    /* JADX WARN: Type inference failed for: r7v3, types: [java.lang.String] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private void draw(Host host, boolean z, long j) {
        String str;
        String str2;
        Renderer.GpuAllocationException gpuAllocationException;
        String str3;
        String str4;
        ?? r7;
        Exception exc;
        String str5;
        long j2;
        String str6;
        int i;
        int i2;
        String str7 = "car ms=";
        String str8 = "model=";
        long jUptimeMillis = SystemClock.uptimeMillis();
        try {
            try {
                if (this.bound != host) {
                    try {
                        try {
                            unbind();
                            if (this.start == 0) {
                                j2 = jUptimeMillis;
                                this.start = j2;
                            } else {
                                j2 = jUptimeMillis;
                            }
                            if (this.egl == null) {
                                this.egl = new EglWindow();
                            }
                        } catch (Renderer.GpuAllocationException e) {
                            gpuAllocationException = e;
                            str = TAG;
                            str2 = "egl";
                        }
                    } catch (Exception e2) {
                        exc = e2;
                        str3 = "egl";
                        str5 = "render";
                        str = TAG;
                        r7 = str5;
                        this.log.error(str3, "render_failed", exc);
                        Log.e(str, r7, exc);
                        release();
                        if (!(exc instanceof VehicleLoadException)) {
                            return;
                        } else {
                            return;
                        }
                    }
                } else {
                    j2 = jUptimeMillis;
                }
                try {
                    VehicleEntry vehicleEntry = this.desk.model;
                    AssetVehicleSource assetVehicleSource = this.source;
                    if (assetVehicleSource == null || assetVehicleSource.model != vehicleEntry) {
                        if (this.loaded && this.desk.open && bind(host, z)) {
                            this.renderer.showSwitch(host.priority == 1, vehicleEntry);
                            this.egl.present();
                            this.renderer.presented(SystemClock.uptimeMillis());
                        }
                        unbind();
                        Renderer renderer = this.renderer;
                        if (renderer != null) {
                            renderer.close();
                        }
                        Orbit orbit = this.orbit;
                        if (orbit != null) {
                            orbit.stop();
                        }
                        this.loaded = false;
                        this.renderer = null;
                        this.profile = null;
                        this.orbit = null;
                        this.source = new AssetVehicleSource(this.context.getAssets(), vehicleEntry);
                        this.awaitingModelFrame = true;
                        if (!this.desk.open) {
                            this.worker.removeCallbacks(this.idleClose);
                        }
                        this.start = j2;
                        this.dirty.set(true);
                    } else {
                        str7 = "car ms=";
                        str8 = "model=";
                    }
                    if (this.renderer == null) {
                        this.loggedSurface = false;
                        if (this.profile == null) {
                            try {
                                VehicleProfile vehicleProfileProfile = this.source.profile();
                                this.profile = vehicleProfileProfile;
                                this.orbit = new Orbit(vehicleProfileProfile, this.desk.prefs);
                            } catch (Exception e3) {
                                throw new VehicleLoadException(e3);
                            }
                        }
                        this.renderer = new Renderer(this.context.getAssets(), this.orbit, this.desk);
                        Log.i(TAG, GLES30.glGetString(7937) + " night=" + this.desk.night);
                    }
                    int i3 = host.width;
                    int i4 = host.height;
                    if (z || this.current == host) {
                        boolean z2 = this.quality == Quality.BACKGROUND;
                        boolean zResize = this.renderer.resize(i3, i4);
                        if (this.desk.agreed && (zResize || !this.loggedSurface)) {
                            String strGlGetString = GLES30.glGetString(7937);
                            DisplayManager displayManager = (DisplayManager) this.context.getSystemService(DisplayManager.class);
                            Display display = displayManager == null ? null : displayManager.getDisplay(0);
                            this.refreshHz = display == null ? 0 : Math.round(display.getRefreshRate());
                            this.log.info("egl", "surface", "gpu", strGlGetString, "width", Integer.valueOf(i3), "height", Integer.valueOf(i4), "preset", this.renderer.budget.hd ? "hd" : "balanced", "quality", this.quality.name(), "frame_budget_kb", Integer.valueOf(z2 ? 0 : this.renderer.frameKiB()));
                            this.loggedSurface = true;
                        }
                        boolean andSet = this.dirty.getAndSet(false);
                        boolean zAnimate = this.desk.animate(j2);
                        ?? r10 = this.orbit;
                        ?? r12 = this.desk;
                        str3 = "egl";
                        long j3 = j2;
                        try {
                            try {
                                boolean zUpdate = r10.update(j2, i3, i4, r12, host.priority == 1);
                                boolean zCameraMoving = this.orbit.cameraMoving();
                                try {
                                    if (this.loaded) {
                                        try {
                                            if (!bind(host, false)) {
                                                return;
                                            }
                                            long jThreadCpuTimeNanos = Debug.threadCpuTimeNanos();
                                            boolean z3 = zUpdate || zAnimate;
                                            str4 = "render";
                                            try {
                                                boolean zRender = this.renderer.render(z3, zCameraMoving, zAnimate, (andSet || z3) ? false : true, j3, j, this.refreshHz, host.priority == 1);
                                                if (host != this.current) {
                                                    return;
                                                }
                                                try {
                                                    if (this.source.model != this.desk.model) {
                                                        request();
                                                        return;
                                                    }
                                                    long jUptimeMillis2 = SystemClock.uptimeMillis();
                                                    this.egl.present();
                                                    long jUptimeMillis3 = SystemClock.uptimeMillis();
                                                    this.renderer.presented(jUptimeMillis3);
                                                    this.gpuFailures = 0;
                                                    if (this.awaitingModelFrame) {
                                                        this.desk.presented(this.source.model);
                                                        this.awaitingModelFrame = false;
                                                        Log.i(TAG, str8 + this.source.model.id);
                                                    }
                                                    boolean zUsedCompact = this.renderer.usedCompact();
                                                    MotionQuality motionQuality = this.renderer.budget;
                                                    int iPresented = motionQuality.presented(jUptimeMillis3 - j3);
                                                    if (iPresented != 0) {
                                                        this.log.info(str4, "motion_resolution", "level", Integer.valueOf(motionQuality.level()), "from_w", Integer.valueOf(this.renderer.renderedWidth()), "from_h", Integer.valueOf(this.renderer.renderedHeight()), "to_w", Integer.valueOf(motionQuality.width()), "to_h", Integer.valueOf(motionQuality.height()), "hd", Boolean.valueOf(motionQuality.hd));
                                                    }
                                                    if (this.start != 0) {
                                                        i = 4;
                                                    } else if (zAnimate) {
                                                        i = 5;
                                                    } else if (this.orbit.inertia()) {
                                                        i = 6;
                                                    } else if (zCameraMoving || this.orbit.freezesWeather()) {
                                                        i = 1;
                                                    } else if (zRender) {
                                                        i = 3;
                                                    } else {
                                                        i = this.renderer.weatherActive() ? 2 : 0;
                                                    }
                                                    DriveLog driveLog = this.log;
                                                    long j4 = i == 4 ? this.start : j3;
                                                    int iRenderedWidth = this.renderer.renderedWidth();
                                                    int iRenderedHeight = this.renderer.renderedHeight();
                                                    String str9 = this.source.model.id;
                                                    boolean z4 = motionQuality.hd;
                                                    try {
                                                        int iScene = this.renderer.scene();
                                                        boolean zIsNight = this.renderer.isNight();
                                                        int i5 = host.priority;
                                                        if (motionQuality.hd) {
                                                            try {
                                                                i2 = this.refreshHz;
                                                            } catch (Renderer.GpuAllocationException e4) {
                                                                gpuAllocationException = e4;
                                                                str = TAG;
                                                            } catch (Exception e5) {
                                                                exc = e5;
                                                                str = TAG;
                                                                r7 = str4;
                                                            }
                                                        } else {
                                                            i2 = 30;
                                                        }
                                                        driveLog.frame(j4, jUptimeMillis2, jUptimeMillis3, i, iRenderedWidth, iRenderedHeight, zUsedCompact, str9, z4, iScene, zIsNight, i5, i2, iPresented > 0, Debug.threadCpuTimeNanos() - jThreadCpuTimeNanos);
                                                        if (this.start != 0) {
                                                            this.log.info(str4, "ready", "ms", Long.valueOf(SystemClock.uptimeMillis() - this.start), "quality", this.quality.name(), "frame_budget_kb", Integer.valueOf(this.renderer.frameKiB()), "width", Integer.valueOf(this.renderer.renderedWidth()), "height", Integer.valueOf(this.renderer.renderedHeight()), "mesh", zUsedCompact ? "compact" : "full");
                                                            String str10 = str7 + (SystemClock.uptimeMillis() - this.start);
                                                            str = TAG;
                                                            try {
                                                                Log.i(str, str10);
                                                                this.start = 0L;
                                                            } catch (Renderer.GpuAllocationException e6) {
                                                                e = e6;
                                                            } catch (Exception e7) {
                                                                e = e7;
                                                            }
                                                        }
                                                        this.renderer.afterSwap(jUptimeMillis3, jUptimeMillis3 - jUptimeMillis2, i, (i != 2 || zResize || z3 || zCameraMoving || this.pending.get() || this.dirty.get() || host != this.current || host.surface == null || this.source.model != this.desk.model) ? false : true);
                                                        this.worker.removeCallbacks(this.effect);
                                                        if (!zResize && z3 == 0 && !zRender && !zCameraMoving) {
                                                            if (this.renderer.weatherActive()) {
                                                                awaitFrame(true);
                                                                return;
                                                            }
                                                            CarState carState = this.desk.state;
                                                            long jMin = (carState.left || carState.right) ? (j3 + 380) - (j3 % 380) : Long.MAX_VALUE;
                                                            if (carState.brake == 2) {
                                                                jMin = Math.min(jMin, (j3 + 125) - (j3 % 125));
                                                            }
                                                            if (jMin != Long.MAX_VALUE) {
                                                                this.worker.postAtTime(this.effect, jMin);
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                        request();
                                                        return;
                                                    } catch (Renderer.GpuAllocationException e8) {
                                                        e = e8;
                                                        str = TAG;
                                                    } catch (Exception e9) {
                                                        e = e9;
                                                        str = TAG;
                                                    }
                                                } catch (Exception e10) {
                                                    exc = e10;
                                                    str5 = str4;
                                                    str = TAG;
                                                    r7 = str5;
                                                }
                                            } catch (Exception e11) {
                                                e = e11;
                                                str = TAG;
                                            }
                                        } catch (Exception e12) {
                                            e = e12;
                                            str = TAG;
                                            str4 = "render";
                                        }
                                        exc = e;
                                        r7 = str4;
                                    } else {
                                        try {
                                            if (this.start == 0) {
                                                try {
                                                    this.start = j3;
                                                } catch (Exception e13) {
                                                    exc = e13;
                                                    str = TAG;
                                                    r7 = "render";
                                                }
                                            }
                                            try {
                                                if (z || !this.desk.agreed || z2) {
                                                    if (bind(host, z)) {
                                                        this.renderer.background(host.priority == 1, !z);
                                                        this.egl.present();
                                                        if (!z) {
                                                            this.renderer.presented(SystemClock.uptimeMillis());
                                                        }
                                                        Log.i(TAG, "background prime=" + z + " unlocked=" + this.desk.unlocked);
                                                        this.start = 0L;
                                                        if (!zResize || z) {
                                                            return;
                                                        }
                                                        request();
                                                        return;
                                                    }
                                                    return;
                                                }
                                                if (!zResize || host.priority != 0 || this.desk.open) {
                                                    str6 = "render";
                                                } else {
                                                    if (!bind(host, false)) {
                                                        return;
                                                    }
                                                    this.renderer.background(false, false);
                                                    this.egl.present();
                                                    str6 = "render";
                                                    this.log.info(str6, "background", "ms", Long.valueOf(SystemClock.uptimeMillis() - this.start));
                                                }
                                                if (this.source.model != this.desk.model) {
                                                    request();
                                                    return;
                                                }
                                                unbind();
                                                if (this.current != host) {
                                                    return;
                                                }
                                                long jUptimeMillis4 = SystemClock.uptimeMillis();
                                                this.renderer.upload(this.source, this.profile);
                                                this.log.info(str6, "upload", "ms", Long.valueOf(SystemClock.uptimeMillis() - jUptimeMillis4));
                                                this.loaded = true;
                                                request();
                                                return;
                                            } catch (Exception e14) {
                                                e = e14;
                                            }
                                        } catch (Exception e15) {
                                            e = e15;
                                            r12 = "render";
                                        }
                                        exc = e;
                                        str = TAG;
                                        r7 = r12;
                                    }
                                } catch (Renderer.GpuAllocationException e16) {
                                    gpuAllocationException = e16;
                                    str = TAG;
                                }
                            } catch (Renderer.GpuAllocationException e17) {
                                e = e17;
                                str = TAG;
                            }
                        } catch (Exception e18) {
                            e = e18;
                            str = TAG;
                            str4 = "render";
                        }
                        this.log.error(str3, "render_failed", exc);
                        Log.e(str, r7, exc);
                        release();
                        if (!(exc instanceof VehicleLoadException) && this.awaitingModelFrame && this.desk.fallback(this.source.model)) {
                            this.main.post(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda0
                                @Override // java.lang.Runnable
                                public final void run() {
                                    this.f$0.m18lambda$draw$6$comvinocar3dwallRenderSlot();
                                }
                            });
                            final String str11 = this.source.model.name;
                            final String str12 = this.desk.model.name;
                            this.main.post(new Runnable() { // from class: com.vino.car3dwall.RenderSlot$$ExternalSyntheticLambda1
                                @Override // java.lang.Runnable
                                public final void run() {
                                    this.f$0.m19lambda$draw$7$comvinocar3dwallRenderSlot(str11, str12);
                                }
                            });
                            request();
                            return;
                        }
                        return;
                    }
                    return;
                } catch (Renderer.GpuAllocationException e19) {
                    e = e19;
                    str3 = "egl";
                }
                str = TAG;
                gpuAllocationException = e;
                str2 = str3;
            } catch (Exception e20) {
                e = e20;
                str3 = "egl";
                str4 = "render";
            }
        } catch (Renderer.GpuAllocationException e21) {
            str = TAG;
            str2 = "egl";
            gpuAllocationException = e21;
        }
        this.log.error(str2, "hq_allocation_failed", gpuAllocationException);
        Log.e(str, "HQ GPU allocation failed; dropping GL context", gpuAllocationException);
        release();
        this.gpuFailures++;
        this.nextMemoryCheck = SystemClock.uptimeMillis() + RECOVERY_INTERVAL_MS;
        changeQuality(Quality.BACKGROUND);
        scheduleRecovery();
    }

    /* JADX INFO: renamed from: lambda$draw$6$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ void m18lambda$draw$6$comvinocar3dwallRenderSlot() {
        VehicleLink vehicleLink = this.feed;
        if (vehicleLink != null) {
            vehicleLink.modelChanged();
        }
    }

    /* JADX INFO: renamed from: lambda$draw$7$com-vino-car3dwall-RenderSlot, reason: not valid java name */
    /* synthetic */ void m19lambda$draw$7$comvinocar3dwallRenderSlot(String str, String str2) {
        Toast.makeText(this.context, str + " 加载失败，已切回" + str2, 0).show();
    }
}
