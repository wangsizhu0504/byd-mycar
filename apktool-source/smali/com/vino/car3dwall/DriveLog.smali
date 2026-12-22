.class final Lcom/vino/car3dwall/DriveLog;
.super Ljava/lang/Object;
.source "DriveLog.java"


# instance fields
.field private final commit:Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private volatile enabled:Z

.field final frames:Lcom/vino/car3dwall/FrameStats;

.field private final io:Landroid/os/Handler;

.field private journal:Lcom/vino/car3dwall/Journal;

.field private queued:Z

.field private running:Z

.field private final sample:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$2VitA3ILfzWgkoJTcb80_x4kho0(Lcom/vino/car3dwall/DriveLog;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->sample()V

    return-void
.end method

.method public static synthetic $r8$lambda$dBbkKbWNnEypLcqPZssE1Csx6Z8(Lcom/vino/car3dwall/DriveLog;Lcom/vino/car3dwall/FrameStats$Group;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/DriveLog;->record(Lcom/vino/car3dwall/FrameStats$Group;)V

    return-void
.end method

.method public static synthetic $r8$lambda$prcOy2qgDhZpocZZipduvp147Ys(Lcom/vino/car3dwall/DriveLog;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->start()V

    return-void
.end method

.method public static synthetic $r8$lambda$wI7sn9Q1f4XoxlKHFvdWY-lE3VI(Lcom/vino/car3dwall/DriveLog;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->flush()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/DriveLog;)V

    iput-object v0, p0, Lcom/vino/car3dwall/DriveLog;->sample:Ljava/lang/Runnable;

    .line 20
    new-instance v0, Lcom/vino/car3dwall/FrameStats;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda3;-><init>(Lcom/vino/car3dwall/DriveLog;)V

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/FrameStats;-><init>(Ljava/util/function/Consumer;)V

    iput-object v0, p0, Lcom/vino/car3dwall/DriveLog;->frames:Lcom/vino/car3dwall/FrameStats;

    .line 96
    new-instance v0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda4;-><init>(Lcom/vino/car3dwall/DriveLog;)V

    iput-object v0, p0, Lcom/vino/car3dwall/DriveLog;->commit:Ljava/lang/Runnable;

    .line 23
    iput-object p1, p0, Lcom/vino/car3dwall/DriveLog;->context:Landroid/content/Context;

    .line 24
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "DriveLog"

    const/16 v1, 0xa

    invoke-direct {p1, v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 25
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    return-void
.end method

.method private fault(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 8

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 124
    invoke-virtual {p4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 125
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    const/16 v6, 0x578

    if-le v5, v6, :cond_0

    goto :goto_1

    .line 126
    :cond_0
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x2e

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x3a

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 128
    :cond_1
    :goto_1
    invoke-virtual {p4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v1, :cond_2

    .line 130
    const-string p4, "(EGL 0x[0-9a-f]+|HTTP [0-9]{3})"

    invoke-virtual {v1, p4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_2

    goto :goto_2

    :cond_2
    const-string v1, ""

    :goto_2
    move-object v7, v1

    const-string v2, "type"

    const-string v4, "stack"

    const-string v6, "code"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object p4

    .line 129
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private flush()V
    .locals 3

    const/4 v0, 0x0

    .line 98
    iput-boolean v0, p0, Lcom/vino/car3dwall/DriveLog;->queued:Z

    .line 99
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->journal:Lcom/vino/car3dwall/Journal;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/Journal;->at(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/Journal;->flush(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 100
    :catch_0
    const-string v0, "DriveLog"

    const-string v1, "write failed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private memorySnapshot()V
    .locals 18

    move-object/from16 v0, p0

    .line 87
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 88
    iget-object v2, v0, Lcom/vino/car3dwall/DriveLog;->context:Landroid/content/Context;

    const-class v3, Landroid/app/ActivityManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    invoke-virtual {v2, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 89
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    .line 90
    iget-boolean v3, v1, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    if-eqz v3, :cond_0

    const-string v3, "WARN"

    goto :goto_0

    :cond_0
    const-string v3, "INFO"

    :goto_0
    invoke-static {}, Landroid/os/Debug;->getPss()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 91
    invoke-virtual {v2}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v4

    invoke-virtual {v2}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v8

    sub-long/2addr v4, v8

    const-wide/16 v8, 0x400

    div-long/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 92
    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v4

    div-long/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-wide v4, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v8, 0x100000

    div-long/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    iget-wide v4, v1, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    div-long/2addr v4, v8

    .line 93
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    iget-boolean v1, v1, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    const-string v6, "pss_kb"

    const-string v8, "java_kb"

    const-string v10, "native_kb"

    const-string v12, "available_mb"

    const-string v14, "threshold_mb"

    const-string v16, "low"

    move-object v9, v2

    filled-new-array/range {v6 .. v17}, [Ljava/lang/Object;

    move-result-object v1

    .line 90
    const-string v2, "memory"

    const-string v4, "sample"

    invoke-direct {v0, v3, v2, v4, v1}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private record(Lcom/vino/car3dwall/FrameStats$Group;)V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda5;-><init>(Lcom/vino/car3dwall/DriveLog;Lcom/vino/car3dwall/FrameStats$Group;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sample()V
    .locals 4

    .line 83
    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->memorySnapshot()V

    .line 84
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/DriveLog;->sample:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private start()V
    .locals 13

    .line 64
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Journal;->clearLegacy(Ljava/io/File;)V

    .line 65
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->context:Landroid/content/Context;

    const-string v1, "usage"

    invoke-virtual {v0, v1}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z

    .line 66
    :try_start_0
    new-instance v0, Lcom/vino/car3dwall/Journal;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/vino/car3dwall/DriveLog;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "diagnosticsV1"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/Journal;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/vino/car3dwall/DriveLog;->journal:Lcom/vino/car3dwall/Journal;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 68
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->context:Landroid/content/Context;

    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 69
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 70
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    const/16 v2, 0x19

    .line 71
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v8, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iget-wide v1, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v3, 0x100000

    div-long/2addr v1, v3

    .line 72
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const-string v3, "version"

    const-string v4, "0.1.6"

    const-string v5, "build"

    const-string v7, "android"

    const-string v9, "model"

    const-string v11, "ram_mb"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/Object;

    move-result-object v1

    .line 71
    const-string v2, "INFO"

    const-string v3, "app"

    const-string v4, "startup"

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 73
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v1, v4, :cond_0

    .line 74
    iget-object v1, p0, Lcom/vino/car3dwall/DriveLog;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    .line 75
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 76
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ApplicationExitInfo;

    .line 77
    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v4, "reason"

    const-string v5, "time_ms"

    filled-new-array {v4, v1, v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "last_exit"

    invoke-direct {p0, v2, v3, v1, v0}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :catch_0
    :cond_0
    return-void
.end method

.method private varargs write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 7

    .line 103
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->journal:Lcom/vino/car3dwall/Journal;

    if-nez v0, :cond_0

    return-void

    .line 105
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-virtual/range {v0 .. v6}, Lcom/vino/car3dwall/Journal;->add(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 106
    iget-boolean p1, p0, Lcom/vino/car3dwall/DriveLog;->running:Z

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->flush()V

    goto :goto_0

    .line 107
    :cond_1
    iget-boolean p1, p0, Lcom/vino/car3dwall/DriveLog;->queued:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/vino/car3dwall/DriveLog;->queued:Z

    iget-object p1, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    iget-object p2, p0, Lcom/vino/car3dwall/DriveLog;->commit:Ljava/lang/Runnable;

    const-wide/16 p3, 0x1388

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 108
    :catch_0
    const-string p1, "DriveLog"

    const-string p2, "entry failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 120
    iget-boolean v0, p0, Lcom/vino/car3dwall/DriveLog;->enabled:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;-><init>(Lcom/vino/car3dwall/DriveLog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method finishFrames()V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->frames:Lcom/vino/car3dwall/FrameStats;

    invoke-virtual {v0}, Lcom/vino/car3dwall/FrameStats;->finish()V

    return-void
.end method

.method frame(JJJIIIZLjava/lang/String;ZIZIIZJ)V
    .locals 22

    move-object/from16 v0, p0

    .line 158
    iget-boolean v1, v0, Lcom/vino/car3dwall/DriveLog;->enabled:Z

    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/vino/car3dwall/DriveLog;->frames:Lcom/vino/car3dwall/FrameStats;

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move-object/from16 v13, p11

    move/from16 v14, p12

    move/from16 v15, p13

    move/from16 v16, p14

    move/from16 v17, p15

    move/from16 v18, p16

    move/from16 v19, p17

    move-wide/from16 v20, p18

    invoke-virtual/range {v2 .. v21}, Lcom/vino/car3dwall/FrameStats;->frame(JJJIIIZLjava/lang/String;ZIZIIZJ)V

    :cond_0
    return-void
.end method

.method varargs info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2

    .line 111
    iget-boolean v0, p0, Lcom/vino/car3dwall/DriveLog;->enabled:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda9;-><init>(Lcom/vino/car3dwall/DriveLog;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$error$5$com-vino-car3dwall-DriveLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 120
    const-string v0, "ERROR"

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/vino/car3dwall/DriveLog;->fault(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$info$3$com-vino-car3dwall-DriveLog(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 111
    const-string v0, "INFO"

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$prepare$6$com-vino-car3dwall-DriveLog(ZLjava/util/function/Consumer;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 137
    :try_start_0
    iget-object v1, p0, Lcom/vino/car3dwall/DriveLog;->journal:Lcom/vino/car3dwall/Journal;

    if-eqz v1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3, p1}, Lcom/vino/car3dwall/Journal;->archive(JZ)Lcom/vino/car3dwall/Journal$Archive;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 138
    const-string v1, "log"

    const-string v2, "archive"

    const-string v3, "ERROR"

    invoke-direct {p0, v3, v1, v2, p1}, Lcom/vino/car3dwall/DriveLog;->fault(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 139
    :cond_0
    :goto_0
    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$record$7$com-vino-car3dwall-DriveLog(Lcom/vino/car3dwall/FrameStats$Group;)V
    .locals 59

    .line 0
    move-object/from16 v0, p1

    .line 144
    iget-wide v1, v0, Lcom/vino/car3dwall/FrameStats$Group;->max:J

    const-wide/16 v3, 0x96

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    const-string v1, "WARN"

    goto :goto_0

    :cond_0
    const-string v1, "INFO"

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/FrameStats$Group;->mode()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lcom/vino/car3dwall/FrameStats$Group;->model:Ljava/lang/String;

    .line 145
    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/FrameStats$Group;->quality()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/FrameStats$Group;->surface()Ljava/lang/String;

    move-result-object v9

    iget-wide v10, v0, Lcom/vino/car3dwall/FrameStats$Group;->n:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 146
    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/FrameStats$Group;->fps()Ljava/lang/Double;

    move-result-object v13

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->active:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    iget v2, v0, Lcom/vino/car3dwall/FrameStats$Group;->target:I

    if-lez v2, :cond_1

    iget v2, v0, Lcom/vino/car3dwall/FrameStats$Group;->target:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    move-object/from16 v58, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lcom/vino/car3dwall/FrameStats$Group;->total:J

    long-to-double v1, v1

    move-object/from16 v19, v15

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->n:J

    long-to-double v14, v14

    div-double/2addr v1, v14

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    .line 147
    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/FrameStats$Group;->p95()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->max:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v23

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->swap:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->drawCpuNs:J

    long-to-double v14, v14

    const-wide v26, 0x412e848000000000L    # 1000000.0

    div-double v14, v14, v26

    .line 148
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v27

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->swapTotal:J

    long-to-double v14, v14

    move-object/from16 v29, v1

    iget-wide v1, v0, Lcom/vino/car3dwall/FrameStats$Group;->n:J

    long-to-double v1, v1

    div-double/2addr v14, v1

    .line 149
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/FrameStats$Group;->p95Gap()Ljava/lang/Long;

    move-result-object v31

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->gapMax:J

    .line 150
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v33

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->gapOver150:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v35

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->slow:J

    .line 151
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v37

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->severe:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v39

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->freeze:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v41

    iget v2, v0, Lcom/vino/car3dwall/FrameStats$Group;->w:I

    .line 152
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    iget v2, v0, Lcom/vino/car3dwall/FrameStats$Group;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v45

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v0, Lcom/vino/car3dwall/FrameStats$Group;->minW:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/vino/car3dwall/FrameStats$Group;->minH:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v47

    .line 153
    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->compact:J

    const-wide/16 v48, 0x0

    cmp-long v2, v14, v48

    if-nez v2, :cond_2

    const-string v2, "full"

    move-object/from16 v49, v1

    move-object v1, v2

    goto :goto_2

    :cond_2
    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->compact:J

    move-object/from16 v49, v1

    iget-wide v1, v0, Lcom/vino/car3dwall/FrameStats$Group;->n:J

    cmp-long v1, v14, v1

    if-nez v1, :cond_3

    const-string v1, "compact"

    goto :goto_2

    :cond_3
    const-string v1, "mixed"

    :goto_2
    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->compact:J

    .line 154
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v51

    iget-wide v14, v0, Lcom/vino/car3dwall/FrameStats$Group;->drops:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v53

    iget v2, v0, Lcom/vino/car3dwall/FrameStats$Group;->scene:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    iget-boolean v0, v0, Lcom/vino/car3dwall/FrameStats$Group;->night:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v57

    const-string v2, "mode"

    const-string v4, "vehicle_model"

    const-string v6, "quality"

    const-string v8, "host"

    const-string v10, "frames"

    const-string v12, "fps"

    const-string v14, "active_ms"

    const-string v16, "target_fps"

    const-string v18, "avg_frame_ms"

    const-string v20, "p95_frame_ms"

    const-string v22, "max_frame_ms"

    const-string v24, "swap_max_ms"

    const-string v26, "draw_thread_cpu_ms"

    const-string v28, "swap_avg_ms"

    const-string v30, "p95_interval_ms"

    const-string v32, "max_interval_ms"

    const-string v34, "intervals_over_150ms"

    const-string v36, "slow_frames"

    const-string v38, "severe_frames"

    const-string v40, "freeze_frames"

    const-string v42, "width"

    const-string v44, "height"

    const-string v46, "min_resolution"

    const-string v48, "mesh"

    const-string v50, "compact_frames"

    const-string v52, "downshift_count"

    const-string v54, "scene"

    const-string v56, "night"

    move-object/from16 v15, v19

    move-object/from16 v19, v29

    move-object/from16 v29, v49

    move-object/from16 v49, v1

    filled-new-array/range {v2 .. v57}, [Ljava/lang/Object;

    move-result-object v0

    .line 144
    const-string v1, "render"

    const-string v2, "performance"

    move-object/from16 v3, p0

    move-object/from16 v4, v58

    invoke-direct {v3, v4, v1, v2, v0}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$trim$4$com-vino-car3dwall-DriveLog(I)V
    .locals 3

    .line 115
    const-string v0, "level"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "WARN"

    const-string v1, "memory"

    const-string v2, "trim"

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->memorySnapshot()V

    return-void
.end method

.method synthetic lambda$visible$0$com-vino-car3dwall-DriveLog(Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 3

    .line 40
    const-string v0, "app"

    const-string v1, "uncaught"

    const-string v2, "FATAL"

    invoke-direct {p0, v2, v0, v1, p1}, Lcom/vino/car3dwall/DriveLog;->fault(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 41
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method synthetic lambda$visible$1$com-vino-car3dwall-DriveLog(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4

    .line 37
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    if-eq p2, v0, :cond_0

    .line 38
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 39
    iget-object v1, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v2, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p3, v0}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/DriveLog;Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    :try_start_1
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 44
    :catch_0
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    .line 46
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_2
    throw v0
.end method

.method synthetic lambda$visible$2$com-vino-car3dwall-DriveLog(Z)V
    .locals 4

    .line 50
    iput-boolean p1, p0, Lcom/vino/car3dwall/DriveLog;->running:Z

    .line 51
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->journal:Lcom/vino/car3dwall/Journal;

    if-nez v0, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/vino/car3dwall/Journal;->visible(ZJ)V

    .line 53
    const-string v0, "visible"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "INFO"

    const-string v2, "app"

    const-string v3, "visibility"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/vino/car3dwall/DriveLog;->write(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_1

    .line 54
    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->sample()V

    goto :goto_0

    .line 56
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->sample:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 57
    iget-object p1, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->commit:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 58
    invoke-direct {p0}, Lcom/vino/car3dwall/DriveLog;->flush()V

    :goto_0
    return-void
.end method

.method prepare(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/vino/car3dwall/Journal$Archive;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, v0, p1}, Lcom/vino/car3dwall/DriveLog;->prepare(ZLjava/util/function/Consumer;)V

    return-void
.end method

.method prepare(ZLjava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/function/Consumer<",
            "Lcom/vino/car3dwall/Journal$Archive;",
            ">;)V"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda10;-><init>(Lcom/vino/car3dwall/DriveLog;ZLjava/util/function/Consumer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method trim(I)V
    .locals 2

    .line 114
    iget-boolean v0, p0, Lcom/vino/car3dwall/DriveLog;->enabled:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/DriveLog;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method visible(Z)V
    .locals 2

    .line 30
    iget-boolean v0, p0, Lcom/vino/car3dwall/DriveLog;->enabled:Z

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/vino/car3dwall/DriveLog;->enabled:Z

    .line 33
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda6;-><init>(Lcom/vino/car3dwall/DriveLog;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 34
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 35
    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda7;-><init>(Lcom/vino/car3dwall/DriveLog;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 49
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog;->io:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda8;-><init>(Lcom/vino/car3dwall/DriveLog;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
