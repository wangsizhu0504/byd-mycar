package com.vino.car3dwall;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.os.Build;
import android.os.Debug;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.util.Log;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
final class DriveLog {
    private final Context context;
    private volatile boolean enabled;
    private final Handler io;
    private Journal journal;
    private boolean queued;
    private boolean running;
    private final Runnable sample = new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda2
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.sample();
        }
    };
    final FrameStats frames = new FrameStats(new Consumer() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda3
        @Override // java.util.function.Consumer
        public final void accept(Object obj) {
            this.f$0.record((FrameStats.Group) obj);
        }
    });
    private final Runnable commit = new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda4
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.flush();
        }
    };

    DriveLog(Context context) {
        this.context = context;
        HandlerThread handlerThread = new HandlerThread("DriveLog", 10);
        handlerThread.start();
        this.io = new Handler(handlerThread.getLooper());
    }

    void visible(final boolean z) {
        if (!this.enabled) {
            if (!z) {
                return;
            }
            this.enabled = true;
            this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.start();
                }
            });
            final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda7
                @Override // java.lang.Thread.UncaughtExceptionHandler
                public final void uncaughtException(Thread thread, Throwable th) {
                    this.f$0.m13lambda$visible$1$comvinocar3dwallDriveLog(defaultUncaughtExceptionHandler, thread, th);
                }
            });
        }
        this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m14lambda$visible$2$comvinocar3dwallDriveLog(z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$visible$1$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m13lambda$visible$1$comvinocar3dwallDriveLog(Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, final Throwable th) {
        try {
            if (thread != this.io.getLooper().getThread()) {
                final CountDownLatch countDownLatch = new CountDownLatch(1);
                this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m12lambda$visible$0$comvinocar3dwallDriveLog(th, countDownLatch);
                    }
                });
                try {
                    countDownLatch.await(350L, TimeUnit.MILLISECONDS);
                } catch (InterruptedException unused) {
                    Thread.currentThread().interrupt();
                }
            }
            if (uncaughtExceptionHandler != null) {
                uncaughtExceptionHandler.uncaughtException(thread, th);
            }
        } catch (Throwable th2) {
            if (uncaughtExceptionHandler != null) {
                uncaughtExceptionHandler.uncaughtException(thread, th);
            }
            throw th2;
        }
    }

    /* JADX INFO: renamed from: lambda$visible$0$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m12lambda$visible$0$comvinocar3dwallDriveLog(Throwable th, CountDownLatch countDownLatch) {
        fault("FATAL", "app", "uncaught", th);
        countDownLatch.countDown();
    }

    /* JADX INFO: renamed from: lambda$visible$2$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m14lambda$visible$2$comvinocar3dwallDriveLog(boolean z) {
        this.running = z;
        Journal journal = this.journal;
        if (journal == null) {
            return;
        }
        journal.visible(z, SystemClock.uptimeMillis());
        write("INFO", "app", "visibility", "visible", Boolean.valueOf(z));
        if (z) {
            sample();
            return;
        }
        this.io.removeCallbacks(this.sample);
        this.io.removeCallbacks(this.commit);
        flush();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void start() {
        Journal.clearLegacy(this.context.getFilesDir());
        this.context.deleteSharedPreferences("usage");
        try {
            this.journal = new Journal(new File(this.context.getFilesDir(), "diagnosticsV1"));
            ActivityManager activityManager = (ActivityManager) this.context.getSystemService(ActivityManager.class);
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            activityManager.getMemoryInfo(memoryInfo);
            write("INFO", "app", "startup", "version", "0.1.6", "build", 25, "android", Build.VERSION.RELEASE, "model", Build.MODEL, "ram_mb", Long.valueOf(memoryInfo.totalMem / 1048576));
            if (Build.VERSION.SDK_INT >= 30) {
                List<ApplicationExitInfo> historicalProcessExitReasons = activityManager.getHistoricalProcessExitReasons(this.context.getPackageName(), 0, 1);
                if (historicalProcessExitReasons.isEmpty()) {
                    return;
                }
                ApplicationExitInfo applicationExitInfo = historicalProcessExitReasons.get(0);
                write("INFO", "app", "last_exit", "reason", Integer.valueOf(applicationExitInfo.getReason()), "time_ms", Long.valueOf(applicationExitInfo.getTimestamp()));
            }
        } catch (IOException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sample() {
        memorySnapshot();
        this.io.postDelayed(this.sample, 30000L);
    }

    private void memorySnapshot() {
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) this.context.getSystemService(ActivityManager.class)).getMemoryInfo(memoryInfo);
        Runtime runtime = Runtime.getRuntime();
        write(memoryInfo.lowMemory ? "WARN" : "INFO", "memory", "sample", "pss_kb", Long.valueOf(Debug.getPss()), "java_kb", Long.valueOf((runtime.totalMemory() - runtime.freeMemory()) / 1024), "native_kb", Long.valueOf(Debug.getNativeHeapAllocatedSize() / 1024), "available_mb", Long.valueOf(memoryInfo.availMem / 1048576), "threshold_mb", Long.valueOf(memoryInfo.threshold / 1048576), "low", Boolean.valueOf(memoryInfo.lowMemory));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void flush() {
        this.queued = false;
        try {
            Journal journal = this.journal;
            journal.flush(journal.at(SystemClock.uptimeMillis()));
        } catch (IOException unused) {
            Log.w("DriveLog", "write failed");
        }
    }

    private void write(String str, String str2, String str3, Object... objArr) {
        Journal journal = this.journal;
        if (journal == null) {
            return;
        }
        try {
            journal.add(SystemClock.uptimeMillis(), str, str2, str3, objArr);
            if (!this.running) {
                flush();
            } else if (!this.queued) {
                this.queued = true;
                this.io.postDelayed(this.commit, 5000L);
            }
        } catch (IOException unused) {
            Log.w("DriveLog", "entry failed");
        }
    }

    void info(final String str, final String str2, final Object... objArr) {
        if (this.enabled) {
            this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m8lambda$info$3$comvinocar3dwallDriveLog(str, str2, objArr);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$info$3$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m8lambda$info$3$comvinocar3dwallDriveLog(String str, String str2, Object[] objArr) {
        write("INFO", str, str2, objArr);
    }

    void trim(final int i) {
        if (this.enabled) {
            this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m11lambda$trim$4$comvinocar3dwallDriveLog(i);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$trim$4$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m11lambda$trim$4$comvinocar3dwallDriveLog(int i) {
        write("WARN", "memory", "trim", "level", Integer.valueOf(i));
        memorySnapshot();
    }

    void error(final String str, final String str2, final Throwable th) {
        if (this.enabled) {
            this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m7lambda$error$5$comvinocar3dwallDriveLog(str, str2, th);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$error$5$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m7lambda$error$5$comvinocar3dwallDriveLog(String str, String str2, Throwable th) {
        fault("ERROR", str, str2, th);
    }

    private void fault(String str, String str2, String str3, Throwable th) {
        StringBuilder sb = new StringBuilder();
        for (StackTraceElement stackTraceElement : th.getStackTrace()) {
            if (sb.length() > 1400) {
                break;
            }
            sb.append(stackTraceElement.getClassName());
            sb.append('.');
            sb.append(stackTraceElement.getMethodName());
            sb.append(':');
            sb.append(stackTraceElement.getLineNumber());
            sb.append('\n');
        }
        String message = th.getMessage();
        String simpleName = th.getClass().getSimpleName();
        String string = sb.toString();
        if (message == null || !message.matches("(EGL 0x[0-9a-f]+|HTTP [0-9]{3})")) {
            message = "";
        }
        write(str, str2, str3, "type", simpleName, "stack", string, "code", message);
    }

    void prepare(Consumer<Journal.Archive> consumer) {
        prepare(false, consumer);
    }

    void prepare(final boolean z, final Consumer<Journal.Archive> consumer) {
        this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() throws IOException {
                this.f$0.m9lambda$prepare$6$comvinocar3dwallDriveLog(z, consumer);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$prepare$6$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m9lambda$prepare$6$comvinocar3dwallDriveLog(boolean z, Consumer consumer) throws IOException {
        Journal.Archive archive = null;
        try {
            Journal journal = this.journal;
            if (journal != null) {
                archive = journal.archive(SystemClock.uptimeMillis(), z);
            }
        } catch (IOException e) {
            fault("ERROR", "log", "archive", e);
        }
        consumer.accept(archive);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void record(final FrameStats.Group group) {
        this.io.post(new Runnable() { // from class: com.vino.car3dwall.DriveLog$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m10lambda$record$7$comvinocar3dwallDriveLog(group);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$record$7$com-vino-car3dwall-DriveLog, reason: not valid java name */
    /* synthetic */ void m10lambda$record$7$comvinocar3dwallDriveLog(FrameStats.Group group) {
        Double d;
        String str;
        String str2 = group.max > 150 ? "WARN" : "INFO";
        String strMode = group.mode();
        String str3 = group.model;
        String strQuality = group.quality();
        String strSurface = group.surface();
        Long lValueOf = Long.valueOf(group.n);
        Double dFps = group.fps();
        Long lValueOf2 = Long.valueOf(group.active);
        String str4 = str2;
        Integer numValueOf = group.target > 0 ? Integer.valueOf(group.target) : null;
        Double dValueOf = Double.valueOf(group.total / group.n);
        Long lValueOf3 = Long.valueOf(group.p95());
        Long lValueOf4 = Long.valueOf(group.max);
        Long lValueOf5 = Long.valueOf(group.swap);
        Double dValueOf2 = Double.valueOf(group.drawCpuNs / 1000000.0d);
        Double dValueOf3 = Double.valueOf(group.swapTotal / group.n);
        Long lP95Gap = group.p95Gap();
        Long lValueOf6 = Long.valueOf(group.gapMax);
        Long lValueOf7 = Long.valueOf(group.gapOver150);
        Long lValueOf8 = Long.valueOf(group.slow);
        Long lValueOf9 = Long.valueOf(group.severe);
        Long lValueOf10 = Long.valueOf(group.freeze);
        Integer numValueOf2 = Integer.valueOf(group.w);
        Integer numValueOf3 = Integer.valueOf(group.h);
        String str5 = group.minW + "x" + group.minH;
        if (group.compact == 0) {
            d = dValueOf3;
            str = "full";
        } else {
            d = dValueOf3;
            str = group.compact == group.n ? "compact" : "mixed";
        }
        write(str4, "render", "performance", "mode", strMode, "vehicle_model", str3, "quality", strQuality, "host", strSurface, "frames", lValueOf, "fps", dFps, "active_ms", lValueOf2, "target_fps", numValueOf, "avg_frame_ms", dValueOf, "p95_frame_ms", lValueOf3, "max_frame_ms", lValueOf4, "swap_max_ms", lValueOf5, "draw_thread_cpu_ms", dValueOf2, "swap_avg_ms", d, "p95_interval_ms", lP95Gap, "max_interval_ms", lValueOf6, "intervals_over_150ms", lValueOf7, "slow_frames", lValueOf8, "severe_frames", lValueOf9, "freeze_frames", lValueOf10, "width", numValueOf2, "height", numValueOf3, "min_resolution", str5, "mesh", str, "compact_frames", Long.valueOf(group.compact), "downshift_count", Long.valueOf(group.drops), "scene", Integer.valueOf(group.scene), "night", Boolean.valueOf(group.night));
    }

    void frame(long j, long j2, long j3, int i, int i2, int i3, boolean z, String str, boolean z2, int i4, boolean z3, int i5, int i6, boolean z4, long j4) {
        if (this.enabled) {
            this.frames.frame(j, j2, j3, i, i2, i3, z, str, z2, i4, z3, i5, i6, z4, j4);
        }
    }

    void finishFrames() {
        this.frames.finish();
    }
}
