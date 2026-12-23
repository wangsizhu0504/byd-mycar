.class final Lcom/vino/car3dwall/RenderSlot;
.super Ljava/lang/Object;
.source "RenderSlot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/RenderSlot$Host;,
        Lcom/vino/car3dwall/RenderSlot$Quality;
    }
.end annotation


# static fields
.field private static final IDLE_CLOSE_MS:J = 0x7530L

.field private static final RECOVERY_INTERVAL_MS:J = 0x2710L

.field private static final TAG:Ljava/lang/String; = "HanRender"

.field private static shared:Lcom/vino/car3dwall/RenderSlot;


# instance fields
.field private awaitingModelFrame:Z

.field private awaitingVsync:Z

.field private bound:Lcom/vino/car3dwall/RenderSlot$Host;

.field private final context:Landroid/content/Context;

.field private volatile current:Lcom/vino/car3dwall/RenderSlot$Host;

.field final desk:Lcom/vino/car3dwall/Desk;

.field private final dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private display:Landroid/view/Choreographer;

.field private dragged:Z

.field private final effect:Ljava/lang/Runnable;

.field private egl:Lcom/vino/car3dwall/EglWindow;

.field private feed:Lcom/vino/car3dwall/VehicleLink;

.field private final frame:Landroid/view/Choreographer$FrameCallback;

.field private gpuFailures:I

.field private final hosts:[Lcom/vino/car3dwall/RenderSlot$Host;

.field private final idleClose:Ljava/lang/Runnable;

.field private loaded:Z

.field private final log:Lcom/vino/car3dwall/DriveLog;

.field private loggedSurface:Z

.field private final main:Landroid/os/Handler;

.field private nextMemoryCheck:J

.field private volatile orbit:Lcom/vino/car3dwall/Orbit;

.field private owners:I

.field private final pending:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private previouslyActivated:Z

.field private profile:Lcom/vino/car3dwall/VehicleProfile;

.field private volatile quality:Lcom/vino/car3dwall/RenderSlot$Quality;

.field private final recover:Ljava/lang/Runnable;

.field private refreshHz:I

.field private renderer:Lcom/vino/car3dwall/Renderer;

.field private final schedule:Ljava/lang/Runnable;

.field private source:Lcom/vino/car3dwall/AssetVehicleSource;

.field private start:J

.field private final tick:Ljava/lang/Runnable;

.field private weatherOnly:Z

.field private final worker:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$8BsBEij40tUwMkbnv_zhouKAdRc(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->clock()V

    return-void
.end method

.method public static synthetic $r8$lambda$A_gwCMjtdT-X3-cSZcY4tfHzrA4(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->checkMemory()V

    return-void
.end method

.method public static synthetic $r8$lambda$LAPgfyYPf09Qk9L8FRLkkDFuSbE(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->scheduleRecovery()V

    return-void
.end method

.method public static synthetic $r8$lambda$PPveDeD9TcYYUdoH2lEOkDt4G7w(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    return-void
.end method

.method public static synthetic $r8$lambda$W0orcOnw9_O1kjxvt91iTSGoQiU(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->closeIdlePanel()V

    return-void
.end method

.method public static synthetic $r8$lambda$WgE3riNCsQVXfzt6cg6IZEvtllg(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->scheduleFrame()V

    return-void
.end method

.method public static synthetic $r8$lambda$m9NR2bWRTxlmgF3P8m0DrLH1O4w(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->activate()V

    return-void
.end method

.method public static synthetic $r8$lambda$w5oqhkZjMdMB2cUL6HziVCcYbM4(Lcom/vino/car3dwall/RenderSlot;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/RenderSlot;->onDisplayFrame(J)V

    return-void
.end method

.method public static synthetic $r8$lambda$xDSaZqG2dKf3fflqY8B1zcGhUYI(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/CarState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/RenderSlot;->receive(Lcom/vino/car3dwall/CarState;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->main:Landroid/os/Handler;

    .line 37
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda16;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->tick:Ljava/lang/Runnable;

    .line 38
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda4;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->effect:Ljava/lang/Runnable;

    const/4 v0, 0x3

    .line 40
    new-array v0, v0, [Lcom/vino/car3dwall/RenderSlot$Host;

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->hosts:[Lcom/vino/car3dwall/RenderSlot$Host;

    .line 46
    sget-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->FULL:Lcom/vino/car3dwall/RenderSlot$Quality;

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    .line 49
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda17;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->recover:Ljava/lang/Runnable;

    .line 50
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->pending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 51
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda18;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->schedule:Ljava/lang/Runnable;

    .line 55
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda19;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->frame:Landroid/view/Choreographer$FrameCallback;

    .line 70
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda20;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->idleClose:Ljava/lang/Runnable;

    .line 77
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 80
    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    .line 82
    :try_start_0
    new-instance v0, Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/VehicleCatalog;-><init>(Landroid/content/res/AssetManager;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    new-instance v1, Lcom/vino/car3dwall/Desk;

    invoke-virtual {p1}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "wallpaperBackground"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/vino/car3dwall/Desk;-><init>(Landroid/content/SharedPreferences;Lcom/vino/car3dwall/VehicleCatalog;)V

    iput-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    .line 85
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/Desk;->loadPaints(Landroid/content/res/AssetManager;)V

    .line 86
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/Desk;->updateTime(I)V

    .line 87
    new-instance v0, Lcom/vino/car3dwall/DriveLog;

    invoke-direct {v0, p1}, Lcom/vino/car3dwall/DriveLog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    .line 88
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "HanGL"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    return-void

    :catch_0
    move-exception p1

    .line 83
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "catalog.json"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static synthetic access$006(Lcom/vino/car3dwall/RenderSlot;)I
    .locals 1

    .line 20
    iget v0, p0, Lcom/vino/car3dwall/RenderSlot;->owners:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/vino/car3dwall/RenderSlot;->owners:I

    return v0
.end method

.method static synthetic access$008(Lcom/vino/car3dwall/RenderSlot;)I
    .locals 2

    .line 20
    iget v0, p0, Lcom/vino/car3dwall/RenderSlot;->owners:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/vino/car3dwall/RenderSlot;->owners:I

    return v0
.end method

.method static synthetic access$100(Lcom/vino/car3dwall/RenderSlot;)Landroid/os/Handler;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/vino/car3dwall/RenderSlot;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lcom/vino/car3dwall/RenderSlot;->dragged:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/vino/car3dwall/RenderSlot;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot;->dragged:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/VehicleLink;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/vino/car3dwall/RenderSlot;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->unbind()V

    return-void
.end method

.method static synthetic access$1500(Lcom/vino/car3dwall/RenderSlot;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    return p0
.end method

.method static synthetic access$1600(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/RenderSlot$Host;Z)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/RenderSlot;->draw(Lcom/vino/car3dwall/RenderSlot$Host;Z)V

    return-void
.end method

.method static synthetic access$1700(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->release()V

    return-void
.end method

.method static synthetic access$200(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/RenderSlot$Host;Z)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/RenderSlot;->select(Lcom/vino/car3dwall/RenderSlot$Host;Z)V

    return-void
.end method

.method static synthetic access$300(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/RenderSlot$Host;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/RenderSlot;->select(Lcom/vino/car3dwall/RenderSlot$Host;)V

    return-void
.end method

.method static synthetic access$400(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    return-object p0
.end method

.method static synthetic access$500(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    return-void
.end method

.method static synthetic access$600(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/DriveLog;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    return-object p0
.end method

.method static synthetic access$700(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/Orbit;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    return-object p0
.end method

.method static synthetic access$800(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Quality;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    return-object p0
.end method

.method static synthetic access$900(Lcom/vino/car3dwall/RenderSlot;)Ljava/lang/Runnable;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/vino/car3dwall/RenderSlot;->idleClose:Ljava/lang/Runnable;

    return-object p0
.end method

.method private activate()V
    .locals 1

    const/4 v0, 0x0

    .line 205
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/RenderSlot;->activate(Z)V

    return-void
.end method

.method private activate(Z)V
    .locals 3

    .line 207
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-nez v0, :cond_0

    return-void

    .line 208
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/DriveLog;->visible(Z)V

    .line 209
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    iget v2, v2, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/Reports;->visible(ZI)V

    .line 210
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    if-eqz p1, :cond_1

    const-string p1, "acc_wake"

    goto :goto_0

    :cond_1
    iget-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot;->previouslyActivated:Z

    if-eqz p1, :cond_2

    const-string p1, "visibility_resume"

    goto :goto_0

    :cond_2
    const-string p1, "cold_start"

    :goto_0
    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleLink;->start(Ljava/lang/String;)V

    .line 211
    iput-boolean v1, p0, Lcom/vino/car3dwall/RenderSlot;->previouslyActivated:Z

    .line 212
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    iget v0, v0, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    if-eq v0, v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p1, v1}, Lcom/vino/car3dwall/VehicleLink;->wallpaper(Z)V

    return-void
.end method

.method private awaitFrame(Z)V
    .locals 1

    .line 400
    iget-boolean v0, p0, Lcom/vino/car3dwall/RenderSlot;->awaitingVsync:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 401
    iput-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot;->weatherOnly:Z

    :cond_0
    return-void

    .line 404
    :cond_1
    iput-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot;->weatherOnly:Z

    .line 405
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->display:Landroid/view/Choreographer;

    if-nez p1, :cond_2

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->display:Landroid/view/Choreographer;

    :cond_2
    const/4 p1, 0x1

    .line 406
    iput-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot;->awaitingVsync:Z

    .line 407
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->display:Landroid/view/Choreographer;

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->frame:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {p1, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method private bind(Lcom/vino/car3dwall/RenderSlot$Host;Z)Z
    .locals 5

    .line 410
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, p1, :cond_2

    iget-object v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-ne p1, p2, :cond_1

    :cond_0
    move v1, v2

    :cond_1
    return v1

    .line 412
    :cond_2
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->detached:Ljava/util/concurrent/CountDownLatch;

    .line 413
    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    .line 414
    iget-object v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_4

    if-nez p2, :cond_3

    .line 415
    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq p1, p2, :cond_3

    goto :goto_0

    .line 419
    :cond_3
    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    invoke-virtual {p2, v0}, Lcom/vino/car3dwall/EglWindow;->attach(Landroid/view/Surface;)V

    .line 420
    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    iget v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v3, "host"

    const-string v4, "warm"

    filled-new-array {v3, v0, v4, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "egl"

    const-string v3, "attach"

    invoke-virtual {p2, v1, v3, v0}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 421
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "host="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->width:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/vino/car3dwall/RenderSlot$Host;->height:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " warm="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HanRender"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 416
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->unbind()V

    return v1
.end method

.method static canRecover(Landroid/app/ActivityManager$MemoryInfo;)Z
    .locals 4

    .line 351
    iget-boolean v0, p0, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    iget-wide v2, p0, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x8000000

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private changeQuality(Lcom/vino/car3dwall/RenderSlot$Quality;)V
    .locals 5

    .line 355
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    if-ne p1, v0, :cond_0

    return-void

    .line 356
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    invoke-virtual {v0}, Lcom/vino/car3dwall/DriveLog;->finishFrames()V

    .line 357
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-virtual {v1}, Lcom/vino/car3dwall/RenderSlot$Quality;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "to"

    invoke-virtual {p1}, Lcom/vino/car3dwall/RenderSlot$Quality;->name()Ljava/lang/String;

    move-result-object v3

    const-string v4, "from"

    filled-new-array {v4, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "render"

    const-string v3, "quality"

    invoke-virtual {v0, v2, v3, v1}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "quality "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HanRender"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    .line 360
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->effect:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 361
    sget-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    if-ne p1, v0, :cond_4

    .line 363
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->open:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {p1, v0}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 364
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Orbit;->stop()V

    .line 365
    :cond_2
    iget-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Renderer;->releaseModel()V

    .line 366
    :cond_3
    iput-boolean v0, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    .line 367
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->idleClose:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_4
    const-wide/16 v0, 0x0

    .line 369
    iput-wide v0, p0, Lcom/vino/car3dwall/RenderSlot;->start:J

    .line 370
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 371
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    :cond_5
    return-void
.end method

.method private checkMemory()V
    .locals 14

    .line 339
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-nez v0, :cond_0

    return-void

    .line 340
    :cond_0
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 341
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    invoke-virtual {v1, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 342
    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->canRecover(Landroid/app/ActivityManager$MemoryInfo;)Z

    move-result v1

    .line 343
    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-virtual {v3}, Lcom/vino/car3dwall/RenderSlot$Quality;->name()Ljava/lang/String;

    move-result-object v5

    iget-wide v3, v0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v6, 0x100000

    div-long/2addr v3, v6

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-wide v8, v0, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    div-long/2addr v8, v6

    .line 344
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget-boolean v0, v0, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    const-string v12, "ready"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const-string v4, "mode"

    const-string v6, "available_mb"

    const-string v8, "threshold_mb"

    const-string v10, "low"

    move-object v7, v3

    filled-new-array/range {v4 .. v13}, [Ljava/lang/Object;

    move-result-object v0

    .line 343
    const-string v3, "memory"

    const-string v4, "recheck"

    invoke-virtual {v2, v3, v4, v0}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_1

    .line 345
    sget-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->FULL:Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/RenderSlot;->changeQuality(Lcom/vino/car3dwall/RenderSlot$Quality;)V

    .line 346
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/vino/car3dwall/RenderSlot;->nextMemoryCheck:J

    .line 347
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->scheduleRecovery()V

    return-void
.end method

.method private clock()V
    .locals 2

    .line 275
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Desk;->updateTime(I)V

    .line 276
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    .line 277
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->scheduleClock()V

    return-void
.end method

.method private closeIdlePanel()V
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->open:Z

    if-nez v0, :cond_0

    return-void

    .line 376
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 377
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 378
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    return-void
.end method

.method private draw()V
    .locals 2

    .line 450
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 451
    invoke-direct {p0, v0, v1}, Lcom/vino/car3dwall/RenderSlot;->draw(Lcom/vino/car3dwall/RenderSlot$Host;Z)V

    :cond_0
    return-void
.end method

.method private draw(Lcom/vino/car3dwall/RenderSlot$Host;Z)V
    .locals 2

    .line 455
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/vino/car3dwall/RenderSlot;->draw(Lcom/vino/car3dwall/RenderSlot$Host;ZJ)V

    return-void
.end method

.method private draw(Lcom/vino/car3dwall/RenderSlot$Host;ZJ)V
    .locals 54

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    .line 458
    const-string v4, "egl"

    const-string v5, "render"

    const-string v6, "HanRender"

    .line 0
    const-string v7, "car ms="

    const-string v8, "model="

    const-string v9, "background prime="

    .line 458
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 460
    :try_start_0
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;
    :try_end_0
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_0 .. :try_end_0} :catch_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_13

    const-wide/16 v11, 0x0

    if-eq v10, v2, :cond_1

    .line 461
    :try_start_1
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->unbind()V

    move-wide/from16 v16, v14

    .line 462
    iget-wide v13, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    cmp-long v10, v13, v11

    if-nez v10, :cond_0

    move-wide/from16 v13, v16

    iput-wide v13, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    goto :goto_0

    :cond_0
    move-wide/from16 v13, v16

    .line 463
    :goto_0
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    if-nez v10, :cond_2

    new-instance v10, Lcom/vino/car3dwall/EglWindow;

    invoke-direct {v10}, Lcom/vino/car3dwall/EglWindow;-><init>()V

    iput-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;
    :try_end_1
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v26, v4

    move-object v7, v5

    :goto_1
    move-object v3, v6

    goto/16 :goto_27

    :catch_1
    move-exception v0

    move-object v2, v0

    move-object v3, v6

    move-object v6, v4

    goto/16 :goto_28

    :cond_1
    move-wide v13, v14

    .line 465
    :cond_2
    :goto_2
    :try_start_2
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v10, v10, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 466
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;
    :try_end_2
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_2 .. :try_end_2} :catch_12
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_13

    if-eqz v11, :cond_4

    :try_start_3
    iget-object v11, v11, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;
    :try_end_3
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    if-eq v11, v10, :cond_3

    goto :goto_3

    :cond_3
    move-object/from16 v21, v7

    move-object/from16 v22, v8

    const/4 v7, 0x0

    goto/16 :goto_6

    .line 467
    :cond_4
    :goto_3
    :try_start_4
    iget-boolean v11, v1, Lcom/vino/car3dwall/RenderSlot;->loaded:Z
    :try_end_4
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_4 .. :try_end_4} :catch_12
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_13

    if-eqz v11, :cond_6

    :try_start_5
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v11, v11, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v11, :cond_6

    invoke-direct/range {p0 .. p2}, Lcom/vino/car3dwall/RenderSlot;->bind(Lcom/vino/car3dwall/RenderSlot$Host;Z)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 468
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    iget v15, v2, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    const/4 v12, 0x1

    if-ne v15, v12, :cond_5

    const/4 v12, 0x1

    goto :goto_4

    :cond_5
    const/4 v12, 0x0

    :goto_4
    invoke-virtual {v11, v12, v10}, Lcom/vino/car3dwall/Renderer;->showSwitch(ZLcom/vino/car3dwall/VehicleEntry;)V

    .line 469
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    invoke-virtual {v11}, Lcom/vino/car3dwall/EglWindow;->present()V

    .line 470
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    move-object/from16 v21, v7

    move-object/from16 v22, v8

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    invoke-virtual {v11, v7, v8}, Lcom/vino/car3dwall/Renderer;->presented(J)V
    :try_end_5
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_5

    :cond_6
    move-object/from16 v21, v7

    move-object/from16 v22, v8

    .line 472
    :goto_5
    :try_start_6
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->unbind()V

    .line 473
    iget-object v7, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;
    :try_end_6
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_6 .. :try_end_6} :catch_12
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_13

    if-eqz v7, :cond_7

    :try_start_7
    invoke-virtual {v7}, Lcom/vino/car3dwall/Renderer;->close()V
    :try_end_7
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 474
    :cond_7
    :try_start_8
    iget-object v7, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;
    :try_end_8
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_8 .. :try_end_8} :catch_12
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_13

    if-eqz v7, :cond_8

    .line 475
    :try_start_9
    invoke-virtual {v7}, Lcom/vino/car3dwall/Orbit;->stop()V
    :try_end_9
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    :cond_8
    const/4 v7, 0x0

    .line 476
    :try_start_a
    iput-boolean v7, v1, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    const/4 v7, 0x0

    iput-object v7, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    iput-object v7, v1, Lcom/vino/car3dwall/RenderSlot;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iput-object v7, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    .line 477
    new-instance v8, Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v11

    invoke-direct {v8, v11, v10}, Lcom/vino/car3dwall/AssetVehicleSource;-><init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/VehicleEntry;)V

    iput-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    const/4 v8, 0x1

    .line 478
    iput-boolean v8, v1, Lcom/vino/car3dwall/RenderSlot;->awaitingModelFrame:Z

    .line 480
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v8, v8, Lcom/vino/car3dwall/Desk;->open:Z
    :try_end_a
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_a .. :try_end_a} :catch_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_13

    if-nez v8, :cond_9

    :try_start_b
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->idleClose:Ljava/lang/Runnable;

    invoke-virtual {v8, v10}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_b
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    .line 481
    :cond_9
    :try_start_c
    iput-wide v13, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 483
    :goto_6
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;
    :try_end_c
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_c .. :try_end_c} :catch_12
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_13

    const/16 v10, 0x1f01

    if-nez v8, :cond_b

    const/4 v8, 0x0

    .line 484
    :try_start_d
    iput-boolean v8, v1, Lcom/vino/car3dwall/RenderSlot;->loggedSurface:Z

    .line 485
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->profile:Lcom/vino/car3dwall/VehicleProfile;
    :try_end_d
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_d .. :try_end_d} :catch_1
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0

    if-nez v8, :cond_a

    .line 486
    :try_start_e
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    invoke-virtual {v8}, Lcom/vino/car3dwall/AssetVehicleSource;->profile()Lcom/vino/car3dwall/VehicleProfile;

    move-result-object v8

    iput-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->profile:Lcom/vino/car3dwall/VehicleProfile;
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_e .. :try_end_e} :catch_1

    .line 488
    :try_start_f
    new-instance v11, Lcom/vino/car3dwall/Orbit;

    iget-object v12, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v12, v12, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v11, v8, v12}, Lcom/vino/car3dwall/Orbit;-><init>(Lcom/vino/car3dwall/VehicleProfile;Landroid/content/SharedPreferences;)V

    iput-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    goto :goto_7

    :catch_2
    move-exception v0

    move-object v2, v0

    .line 487
    new-instance v3, Lcom/vino/car3dwall/VehicleLoadException;

    invoke-direct {v3, v2}, Lcom/vino/car3dwall/VehicleLoadException;-><init>(Ljava/lang/Exception;)V

    throw v3

    .line 490
    :cond_a
    :goto_7
    new-instance v8, Lcom/vino/car3dwall/Renderer;

    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v11

    iget-object v12, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v7, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-direct {v8, v11, v12, v7}, Lcom/vino/car3dwall/Renderer;-><init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/Orbit;Lcom/vino/car3dwall/Desk;)V

    iput-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    .line 491
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v10}, Landroid/opengl/GLES30;->glGetString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " night="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v8, v8, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_f .. :try_end_f} :catch_1
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_0

    .line 493
    :cond_b
    :try_start_10
    iget v7, v2, Lcom/vino/car3dwall/RenderSlot$Host;->width:I

    iget v8, v2, Lcom/vino/car3dwall/RenderSlot$Host;->height:I
    :try_end_10
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_10 .. :try_end_10} :catch_12
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_13

    if-nez v3, :cond_c

    .line 494
    :try_start_11
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;
    :try_end_11
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_11 .. :try_end_11} :catch_1
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_0

    if-eq v11, v2, :cond_c

    return-void

    .line 495
    :cond_c
    :try_start_12
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    sget-object v12, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    if-ne v11, v12, :cond_d

    const/16 v19, 0x1

    goto :goto_8

    :cond_d
    const/16 v19, 0x0

    .line 496
    :goto_8
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v11, v7, v8}, Lcom/vino/car3dwall/Renderer;->resize(II)Z

    move-result v23

    .line 497
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v11, v11, Lcom/vino/car3dwall/Desk;->agreed:Z
    :try_end_12
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_12 .. :try_end_12} :catch_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_13

    if-eqz v11, :cond_13

    if-nez v23, :cond_e

    :try_start_13
    iget-boolean v11, v1, Lcom/vino/car3dwall/RenderSlot;->loggedSurface:Z

    if-nez v11, :cond_13

    .line 498
    :cond_e
    invoke-static {v10}, Landroid/opengl/GLES30;->glGetString(I)Ljava/lang/String;

    move-result-object v25

    .line 499
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    const-class v11, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v10, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/display/DisplayManager;

    if-nez v10, :cond_f

    const/4 v12, 0x0

    goto :goto_9

    :cond_f
    const/4 v11, 0x0

    .line 500
    invoke-virtual {v10, v11}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v12

    :goto_9
    if-nez v12, :cond_10

    const/4 v10, 0x0

    goto :goto_a

    .line 501
    :cond_10
    invoke-virtual {v12}, Landroid/view/Display;->getRefreshRate()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    :goto_a
    iput v10, v1, Lcom/vino/car3dwall/RenderSlot;->refreshHz:I

    .line 502
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v11, "surface"

    const-string v24, "gpu"

    const-string v26, "width"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const-string v28, "height"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    const-string v30, "preset"

    .line 503
    iget-object v12, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    iget-object v12, v12, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    iget-boolean v12, v12, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    if-eqz v12, :cond_11

    const-string v12, "hd"

    goto :goto_b

    :cond_11
    const-string v12, "balanced"

    :goto_b
    move-object/from16 v31, v12

    const-string v32, "quality"

    iget-object v12, v1, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    .line 504
    invoke-virtual {v12}, Lcom/vino/car3dwall/RenderSlot$Quality;->name()Ljava/lang/String;

    move-result-object v33

    const-string v34, "frame_budget_kb"

    if-eqz v19, :cond_12

    const/4 v12, 0x0

    goto :goto_c

    :cond_12
    iget-object v12, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v12}, Lcom/vino/car3dwall/Renderer;->frameKiB()I

    move-result v12

    :goto_c
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    filled-new-array/range {v24 .. v35}, [Ljava/lang/Object;

    move-result-object v12

    .line 502
    invoke-virtual {v10, v4, v11, v12}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v10, 0x1

    .line 505
    iput-boolean v10, v1, Lcom/vino/car3dwall/RenderSlot;->loggedSurface:Z
    :try_end_13
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_13 .. :try_end_13} :catch_1
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_0

    .line 507
    :cond_13
    :try_start_14
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v18

    .line 508
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v10, v13, v14}, Lcom/vino/car3dwall/Desk;->animate(J)Z

    move-result v24

    .line 509
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v12, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget v11, v2, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I
    :try_end_14
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_14 .. :try_end_14} :catch_12
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_13

    const/4 v15, 0x1

    if-ne v11, v15, :cond_14

    move/from16 v25, v15

    goto :goto_d

    :cond_14
    const/16 v25, 0x0

    :goto_d
    move-object/from16 v26, v4

    move-object/from16 v27, v5

    move-object/from16 v16, v12

    const-wide/16 v4, 0x0

    move-wide v11, v13

    move-wide/from16 v28, v13

    move v13, v7

    move-wide/from16 v37, v28

    move v14, v8

    move v7, v15

    move-object/from16 v15, v16

    move/from16 v16, v25

    :try_start_15
    invoke-virtual/range {v10 .. v16}, Lcom/vino/car3dwall/Orbit;->update(JIILcom/vino/car3dwall/Desk;Z)Z

    move-result v8

    .line 510
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    invoke-virtual {v10}, Lcom/vino/car3dwall/Orbit;->cameraMoving()Z

    move-result v25

    .line 511
    iget-boolean v10, v1, Lcom/vino/car3dwall/RenderSlot;->loaded:Z
    :try_end_15
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_15 .. :try_end_15} :catch_11
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_10

    if-nez v10, :cond_20

    .line 512
    :try_start_16
    iget-wide v10, v1, Lcom/vino/car3dwall/RenderSlot;->start:J
    :try_end_16
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_16 .. :try_end_16} :catch_6
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_5

    cmp-long v8, v10, v4

    if-nez v8, :cond_15

    move-wide/from16 v14, v37

    :try_start_17
    iput-wide v14, v1, Lcom/vino/car3dwall/RenderSlot;->start:J
    :try_end_17
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_17 .. :try_end_17} :catch_6
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_3

    goto :goto_e

    :catch_3
    move-exception v0

    move-object v2, v0

    move-object v3, v6

    move-object/from16 v7, v27

    goto/16 :goto_27

    :cond_15
    :goto_e
    if-nez v3, :cond_1b

    .line 513
    :try_start_18
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v8, v8, Lcom/vino/car3dwall/Desk;->agreed:Z
    :try_end_18
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_18 .. :try_end_18} :catch_6
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_5

    if-eqz v8, :cond_1b

    if-eqz v19, :cond_16

    goto/16 :goto_10

    .line 523
    :cond_16
    const-string v3, "ms"

    if-eqz v23, :cond_18

    :try_start_19
    iget v4, v2, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    if-nez v4, :cond_18

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v4, v4, Lcom/vino/car3dwall/Desk;->open:Z

    if-nez v4, :cond_18

    const/4 v13, 0x0

    .line 524
    invoke-direct {v1, v2, v13}, Lcom/vino/car3dwall/RenderSlot;->bind(Lcom/vino/car3dwall/RenderSlot$Host;Z)Z

    move-result v4

    if-nez v4, :cond_17

    return-void

    .line 525
    :cond_17
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v4, v13, v13}, Lcom/vino/car3dwall/Renderer;->background(ZZ)V

    .line 526
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    invoke-virtual {v4}, Lcom/vino/car3dwall/EglWindow;->present()V

    .line 527
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v5, "background"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iget-wide v10, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    sub-long/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    filled-new-array {v3, v8}, [Ljava/lang/Object;

    move-result-object v8
    :try_end_19
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_19 .. :try_end_19} :catch_6
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_5

    move-object/from16 v12, v27

    :try_start_1a
    invoke-virtual {v4, v12, v5, v8}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_f

    :cond_18
    move-object/from16 v12, v27

    .line 529
    :goto_f
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v4, v4, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v5, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-eq v4, v5, :cond_19

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    return-void

    .line 531
    :cond_19
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->unbind()V

    .line 532
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq v4, v2, :cond_1a

    return-void

    .line 533
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 534
    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v9, v1, Lcom/vino/car3dwall/RenderSlot;->profile:Lcom/vino/car3dwall/VehicleProfile;

    invoke-virtual {v2, v8, v9}, Lcom/vino/car3dwall/Renderer;->upload(Lcom/vino/car3dwall/VehicleSource;Lcom/vino/car3dwall/VehicleProfile;)V

    .line 535
    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v8, "upload"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v4

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v12, v8, v3}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 536
    iput-boolean v7, v1, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    .line 537
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    return-void

    :cond_1b
    :goto_10
    move-object/from16 v12, v27

    const/4 v13, 0x0

    .line 514
    invoke-direct/range {p0 .. p2}, Lcom/vino/car3dwall/RenderSlot;->bind(Lcom/vino/car3dwall/RenderSlot$Host;Z)Z

    move-result v8

    if-nez v8, :cond_1c

    return-void

    .line 515
    :cond_1c
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    iget v2, v2, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    if-ne v2, v7, :cond_1d

    move v13, v7

    :cond_1d
    xor-int/lit8 v2, v3, 0x1

    invoke-virtual {v8, v13, v2}, Lcom/vino/car3dwall/Renderer;->background(ZZ)V

    .line 516
    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    invoke-virtual {v2}, Lcom/vino/car3dwall/EglWindow;->present()V

    if-nez v3, :cond_1e

    .line 517
    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    invoke-virtual {v2, v10, v11}, Lcom/vino/car3dwall/Renderer;->presented(J)V

    .line 518
    :cond_1e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, " unlocked="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v8, v8, Lcom/vino/car3dwall/Desk;->unlocked:Z

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    iput-wide v4, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    if-eqz v23, :cond_1f

    if-nez v3, :cond_1f

    .line 520
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->request()V
    :try_end_1a
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_1a .. :try_end_1a} :catch_6
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_4

    :cond_1f
    return-void

    :catch_4
    move-exception v0

    goto :goto_11

    :catch_5
    move-exception v0

    move-object/from16 v12, v27

    :goto_11
    move-object v2, v0

    move-object v3, v6

    move-object v7, v12

    goto/16 :goto_27

    :catch_6
    move-exception v0

    move-object v2, v0

    move-object v3, v6

    goto/16 :goto_24

    :cond_20
    move-object/from16 v12, v27

    move-wide/from16 v14, v37

    const/4 v13, 0x0

    .line 540
    :try_start_1b
    invoke-direct {v1, v2, v13}, Lcom/vino/car3dwall/RenderSlot;->bind(Lcom/vino/car3dwall/RenderSlot$Host;Z)Z

    move-result v3

    if-nez v3, :cond_21

    return-void

    .line 542
    :cond_21
    invoke-static {}, Landroid/os/Debug;->threadCpuTimeNanos()J

    move-result-wide v27

    if-nez v8, :cond_23

    if-eqz v24, :cond_22

    goto :goto_12

    :cond_22
    move v3, v13

    goto :goto_13

    :cond_23
    :goto_12
    move v3, v7

    .line 544
    :goto_13
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    if-nez v18, :cond_24

    if-nez v3, :cond_24

    move v8, v7

    goto :goto_14

    :cond_24
    move v8, v13

    :goto_14
    iget v9, v1, Lcom/vino/car3dwall/RenderSlot;->refreshHz:I

    iget v11, v2, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I
    :try_end_1b
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_1b .. :try_end_1b} :catch_11
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_f

    if-ne v11, v7, :cond_25

    move/from16 v20, v7

    goto :goto_15

    :cond_25
    move/from16 v20, v13

    :goto_15
    move v11, v3

    move-object v7, v12

    move/from16 v12, v25

    move v4, v13

    move/from16 v13, v24

    move-wide/from16 v32, v14

    move v14, v8

    move-wide/from16 v15, v32

    move-wide/from16 v17, p3

    move/from16 v19, v9

    :try_start_1c
    invoke-virtual/range {v10 .. v20}, Lcom/vino/car3dwall/Renderer;->render(ZZZZJJIZ)Z

    move-result v5

    .line 545
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq v2, v8, :cond_26

    return-void

    .line 546
    :cond_26
    iget-object v8, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v8, v8, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v9, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v9, v9, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;
    :try_end_1c
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_1c .. :try_end_1c} :catch_11
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_e

    if-eq v8, v9, :cond_27

    :try_start_1d
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->request()V
    :try_end_1d
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_1d .. :try_end_1d} :catch_6
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_7

    return-void

    :catch_7
    move-exception v0

    move-object v2, v0

    goto/16 :goto_1

    .line 547
    :cond_27
    :try_start_1e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 548
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    invoke-virtual {v10}, Lcom/vino/car3dwall/EglWindow;->present()V

    .line 549
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 550
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v10, v12, v13}, Lcom/vino/car3dwall/Renderer;->presented(J)V

    .line 551
    iput v4, v1, Lcom/vino/car3dwall/RenderSlot;->gpuFailures:I

    .line 552
    iget-boolean v10, v1, Lcom/vino/car3dwall/RenderSlot;->awaitingModelFrame:Z
    :try_end_1e
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_1e .. :try_end_1e} :catch_11
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_e

    if-eqz v10, :cond_28

    .line 553
    :try_start_1f
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v11, v11, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-virtual {v10, v11}, Lcom/vino/car3dwall/Desk;->presented(Lcom/vino/car3dwall/VehicleEntry;)V

    .line 554
    iput-boolean v4, v1, Lcom/vino/car3dwall/RenderSlot;->awaitingModelFrame:Z

    .line 555
    new-instance v10, Ljava/lang/StringBuilder;

    move-object/from16 v11, v22

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v11, v11, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v11, v11, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_1f .. :try_end_1f} :catch_6
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_7

    .line 557
    :cond_28
    :try_start_20
    iget-object v10, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v10}, Lcom/vino/car3dwall/Renderer;->usedCompact()Z

    move-result v10

    .line 558
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    iget-object v11, v11, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    sub-long v14, v12, v32

    .line 559
    invoke-virtual {v11, v14, v15}, Lcom/vino/car3dwall/MotionQuality;->presented(J)I

    move-result v14
    :try_end_20
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_20 .. :try_end_20} :catch_11
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_e

    if-eqz v14, :cond_29

    .line 560
    :try_start_21
    iget-object v15, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v4, "motion_resolution"

    const-string v34, "level"

    invoke-virtual {v11}, Lcom/vino/car3dwall/MotionQuality;->level()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    const-string v36, "from_w"

    move/from16 p2, v3

    iget-object v3, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    .line 561
    invoke-virtual {v3}, Lcom/vino/car3dwall/Renderer;->renderedWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v37

    const-string v38, "from_h"

    iget-object v3, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v3}, Lcom/vino/car3dwall/Renderer;->renderedHeight()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v39

    const-string v40, "to_w"

    .line 562
    invoke-virtual {v11}, Lcom/vino/car3dwall/MotionQuality;->width()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    const-string v42, "to_h"

    invoke-virtual {v11}, Lcom/vino/car3dwall/MotionQuality;->height()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    const-string v44, "hd"

    iget-boolean v3, v11, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v45

    filled-new-array/range {v34 .. v45}, [Ljava/lang/Object;

    move-result-object v3

    .line 560
    invoke-virtual {v15, v7, v4, v3}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_21
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_21 .. :try_end_21} :catch_6
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_7

    goto :goto_16

    :cond_29
    move/from16 p2, v3

    .line 563
    :goto_16
    :try_start_22
    iget-wide v3, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    const-wide/16 v15, 0x0

    cmp-long v3, v3, v15

    const/4 v4, 0x4

    if-eqz v3, :cond_2a

    move v3, v4

    goto :goto_18

    :cond_2a
    if-eqz v24, :cond_2b

    const/4 v3, 0x5

    goto :goto_18

    :cond_2b
    iget-object v3, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    invoke-virtual {v3}, Lcom/vino/car3dwall/Orbit;->inertia()Z

    move-result v3
    :try_end_22
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_22 .. :try_end_22} :catch_11
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_e

    if-eqz v3, :cond_2c

    const/4 v3, 0x6

    goto :goto_18

    :cond_2c
    if-nez v25, :cond_30

    .line 564
    :try_start_23
    iget-object v3, v1, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    invoke-virtual {v3}, Lcom/vino/car3dwall/Orbit;->freezesWeather()Z

    move-result v3

    if-eqz v3, :cond_2d

    goto :goto_17

    :cond_2d
    if-eqz v5, :cond_2e

    const/4 v3, 0x3

    goto :goto_18

    :cond_2e
    iget-object v3, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v3}, Lcom/vino/car3dwall/Renderer;->weatherActive()Z

    move-result v3
    :try_end_23
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_23 .. :try_end_23} :catch_6
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_7

    if-eqz v3, :cond_2f

    const/4 v3, 0x2

    goto :goto_18

    :cond_2f
    const/4 v3, 0x0

    goto :goto_18

    :cond_30
    :goto_17
    const/4 v3, 0x1

    .line 565
    :goto_18
    :try_start_24
    iget-object v15, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;
    :try_end_24
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_24 .. :try_end_24} :catch_11
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_e

    if-ne v3, v4, :cond_31

    move/from16 p4, v5

    :try_start_25
    iget-wide v4, v1, Lcom/vino/car3dwall/RenderSlot;->start:J
    :try_end_25
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_25 .. :try_end_25} :catch_6
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_7

    move-wide/from16 v35, v4

    goto :goto_19

    :cond_31
    move/from16 p4, v5

    move-wide/from16 v35, v32

    :goto_19
    :try_start_26
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v4}, Lcom/vino/car3dwall/Renderer;->renderedWidth()I

    move-result v42

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    .line 566
    invoke-virtual {v4}, Lcom/vino/car3dwall/Renderer;->renderedHeight()I

    move-result v43

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v4, v4, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v4, v4, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    iget-boolean v5, v11, Lcom/vino/car3dwall/MotionQuality;->hd:Z
    :try_end_26
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_26 .. :try_end_26} :catch_11
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_e

    move-object/from16 v18, v6

    :try_start_27
    iget-object v6, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v6}, Lcom/vino/car3dwall/Renderer;->scene()I

    move-result v47

    iget-object v6, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    .line 567
    invoke-virtual {v6}, Lcom/vino/car3dwall/Renderer;->isNight()Z

    move-result v48

    iget v6, v2, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    iget-boolean v11, v11, Lcom/vino/car3dwall/MotionQuality;->hd:Z
    :try_end_27
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_27 .. :try_end_27} :catch_d
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_c

    if-eqz v11, :cond_32

    :try_start_28
    iget v11, v1, Lcom/vino/car3dwall/RenderSlot;->refreshHz:I
    :try_end_28
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_28 .. :try_end_28} :catch_9
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_8

    goto :goto_1a

    :catch_8
    move-exception v0

    move-object v2, v0

    move-object/from16 v3, v18

    goto/16 :goto_27

    :catch_9
    move-exception v0

    move-object v2, v0

    move-object/from16 v3, v18

    goto/16 :goto_24

    :cond_32
    const/16 v11, 0x1e

    :goto_1a
    move/from16 v50, v11

    if-lez v14, :cond_33

    const/16 v51, 0x1

    goto :goto_1b

    :cond_33
    const/16 v51, 0x0

    .line 568
    :goto_1b
    :try_start_29
    invoke-static {}, Landroid/os/Debug;->threadCpuTimeNanos()J

    move-result-wide v16

    sub-long v52, v16, v27

    move-object/from16 v34, v15

    move-wide/from16 v37, v8

    move-wide/from16 v39, v12

    move/from16 v41, v3

    move/from16 v44, v10

    move-object/from16 v45, v4

    move/from16 v46, v5

    move/from16 v49, v6

    .line 565
    invoke-virtual/range {v34 .. v53}, Lcom/vino/car3dwall/DriveLog;->frame(JJJIIIZLjava/lang/String;ZIZIIZJ)V

    .line 569
    iget-wide v4, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    const-wide/16 v14, 0x0

    cmp-long v4, v4, v14

    if-eqz v4, :cond_35

    .line 570
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v5, "ready"

    const-string v34, "ms"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    move v6, v3

    iget-wide v2, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    sub-long/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v35

    const-string v36, "quality"

    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    .line 571
    invoke-virtual {v2}, Lcom/vino/car3dwall/RenderSlot$Quality;->name()Ljava/lang/String;

    move-result-object v37

    const-string v38, "frame_budget_kb"

    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Renderer;->frameKiB()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v39

    const-string v40, "width"

    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    .line 572
    invoke-virtual {v2}, Lcom/vino/car3dwall/Renderer;->renderedWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    const-string v42, "height"

    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Renderer;->renderedHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    const-string v44, "mesh"
    :try_end_29
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_29 .. :try_end_29} :catch_d
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_c

    if-eqz v10, :cond_34

    .line 573
    :try_start_2a
    const-string v2, "compact"
    :try_end_2a
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_2a .. :try_end_2a} :catch_9
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_8

    goto :goto_1c

    :cond_34
    :try_start_2b
    const-string v2, "full"

    :goto_1c
    move-object/from16 v45, v2

    filled-new-array/range {v34 .. v45}, [Ljava/lang/Object;

    move-result-object v2

    .line 570
    invoke-virtual {v4, v7, v5, v2}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 574
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v21

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v10, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    sub-long/2addr v3, v10

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_2b
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_2b .. :try_end_2b} :catch_d
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_c

    move-object/from16 v3, v18

    :try_start_2c
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x0

    .line 575
    iput-wide v4, v1, Lcom/vino/car3dwall/RenderSlot;->start:J

    goto :goto_1d

    :cond_35
    move v6, v3

    move-object/from16 v3, v18

    .line 577
    :goto_1d
    iget-object v11, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    sub-long v14, v12, v8

    const/4 v2, 0x2

    if-ne v6, v2, :cond_36

    if-nez v23, :cond_36

    if-nez p2, :cond_36

    if-nez v25, :cond_36

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->pending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 578
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_36

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_36

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    move-object/from16 v5, p1

    if-ne v5, v4, :cond_36

    iget-object v4, v5, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    if-eqz v4, :cond_36

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v4, v4, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v5, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v4, v5, :cond_36

    const/16 v17, 0x1

    goto :goto_1e

    :cond_36
    const/16 v17, 0x0

    :goto_1e
    move/from16 v16, v6

    .line 577
    invoke-virtual/range {v11 .. v17}, Lcom/vino/car3dwall/Renderer;->afterSwap(JJIZ)V

    .line 580
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v5, v1, Lcom/vino/car3dwall/RenderSlot;->effect:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-nez v23, :cond_3c

    if-nez p2, :cond_3c

    if-nez p4, :cond_3c

    if-eqz v25, :cond_37

    goto :goto_21

    .line 582
    :cond_37
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-virtual {v4}, Lcom/vino/car3dwall/Renderer;->weatherActive()Z

    move-result v4

    if-eqz v4, :cond_38

    const/4 v4, 0x1

    invoke-direct {v1, v4}, Lcom/vino/car3dwall/RenderSlot;->awaitFrame(Z)V

    goto/16 :goto_29

    .line 584
    :cond_38
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 586
    iget-boolean v5, v4, Lcom/vino/car3dwall/CarState;->left:Z

    const-wide v8, 0x7fffffffffffffffL

    if-nez v5, :cond_3a

    iget-boolean v5, v4, Lcom/vino/car3dwall/CarState;->right:Z

    if-eqz v5, :cond_39

    goto :goto_1f

    :cond_39
    move-wide v14, v8

    goto :goto_20

    :cond_3a
    :goto_1f
    const-wide/16 v5, 0x17c

    add-long v14, v32, v5

    rem-long v5, v32, v5

    sub-long/2addr v14, v5

    .line 587
    :goto_20
    iget v4, v4, Lcom/vino/car3dwall/CarState;->brake:I

    if-ne v4, v2, :cond_3b

    const-wide/16 v4, 0x7d

    add-long v10, v32, v4

    rem-long v4, v32, v4

    sub-long/2addr v10, v4

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v14

    :cond_3b
    cmp-long v2, v14, v8

    if-eqz v2, :cond_3d

    .line 588
    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->effect:Ljava/lang/Runnable;

    invoke-virtual {v2, v4, v14, v15}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    goto/16 :goto_29

    .line 581
    :cond_3c
    :goto_21
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->request()V
    :try_end_2c
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_2c .. :try_end_2c} :catch_b
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_a

    goto/16 :goto_29

    :catch_a
    move-exception v0

    goto :goto_26

    :catch_b
    move-exception v0

    goto :goto_23

    :catch_c
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_26

    :catch_d
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_23

    :catch_e
    move-exception v0

    goto :goto_25

    :catch_f
    move-exception v0

    move-object v3, v6

    move-object v7, v12

    goto :goto_26

    :catch_10
    move-exception v0

    move-object v3, v6

    move-object/from16 v7, v27

    goto :goto_26

    :catch_11
    move-exception v0

    goto :goto_22

    :catch_12
    move-exception v0

    move-object/from16 v26, v4

    :goto_22
    move-object v3, v6

    :goto_23
    move-object v2, v0

    :goto_24
    move-object/from16 v6, v26

    goto :goto_28

    :catch_13
    move-exception v0

    move-object/from16 v26, v4

    move-object v7, v5

    :goto_25
    move-object v3, v6

    :goto_26
    move-object v2, v0

    .line 599
    :goto_27
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v5, "render_failed"

    move-object/from16 v6, v26

    invoke-virtual {v4, v6, v5, v2}, Lcom/vino/car3dwall/DriveLog;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 600
    invoke-static {v3, v7, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 601
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->release()V

    .line 602
    instance-of v2, v2, Lcom/vino/car3dwall/VehicleLoadException;

    if-eqz v2, :cond_3d

    iget-boolean v2, v1, Lcom/vino/car3dwall/RenderSlot;->awaitingModelFrame:Z

    if-eqz v2, :cond_3d

    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v3, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v3, v3, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-virtual {v2, v3}, Lcom/vino/car3dwall/Desk;->fallback(Lcom/vino/car3dwall/VehicleEntry;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 603
    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->main:Landroid/os/Handler;

    new-instance v3, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 604
    iget-object v2, v1, Lcom/vino/car3dwall/RenderSlot;->source:Lcom/vino/car3dwall/AssetVehicleSource;

    iget-object v2, v2, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v2, v2, Lcom/vino/car3dwall/VehicleEntry;->name:Ljava/lang/String;

    iget-object v3, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v3, v3, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v3, v3, Lcom/vino/car3dwall/VehicleEntry;->name:Ljava/lang/String;

    .line 605
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->main:Landroid/os/Handler;

    new-instance v5, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1, v2, v3}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/RenderSlot;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 606
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    goto :goto_29

    :catch_14
    move-exception v0

    move-object v3, v6

    move-object v6, v4

    move-object v2, v0

    .line 591
    :goto_28
    iget-object v4, v1, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v5, "hq_allocation_failed"

    invoke-virtual {v4, v6, v5, v2}, Lcom/vino/car3dwall/DriveLog;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 592
    const-string v4, "HQ GPU allocation failed; dropping GL context"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 593
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->release()V

    .line 594
    iget v2, v1, Lcom/vino/car3dwall/RenderSlot;->gpuFailures:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lcom/vino/car3dwall/RenderSlot;->gpuFailures:I

    .line 595
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x2710

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/vino/car3dwall/RenderSlot;->nextMemoryCheck:J

    .line 596
    sget-object v2, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-direct {v1, v2}, Lcom/vino/car3dwall/RenderSlot;->changeQuality(Lcom/vino/car3dwall/RenderSlot$Quality;)V

    .line 597
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/RenderSlot;->scheduleRecovery()V

    :cond_3d
    :goto_29
    return-void
.end method

.method static get(Landroid/content/Context;)Lcom/vino/car3dwall/RenderSlot;
    .locals 2

    .line 24
    sget-object v0, Lcom/vino/car3dwall/RenderSlot;->shared:Lcom/vino/car3dwall/RenderSlot;

    if-nez v0, :cond_0

    new-instance v0, Lcom/vino/car3dwall/RenderSlot;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/RenderSlot;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/vino/car3dwall/RenderSlot;->shared:Lcom/vino/car3dwall/RenderSlot;

    .line 25
    :cond_0
    sget-object v0, Lcom/vino/car3dwall/RenderSlot;->shared:Lcom/vino/car3dwall/RenderSlot;

    iget-object v0, v0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->unlocked:Z

    if-nez v0, :cond_1

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/vino/car3dwall/RenderSlot;->shared:Lcom/vino/car3dwall/RenderSlot;

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->unlock()V

    .line 26
    :cond_1
    sget-object p0, Lcom/vino/car3dwall/RenderSlot;->shared:Lcom/vino/car3dwall/RenderSlot;

    return-object p0
.end method

.method private onDisplayFrame(J)V
    .locals 4

    const-wide/32 v0, 0xf4240

    .line 59
    div-long/2addr p1, v0

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/vino/car3dwall/RenderSlot;->awaitingVsync:Z

    .line 61
    iget-boolean v1, p0, Lcom/vino/car3dwall/RenderSlot;->weatherOnly:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3, p1, p2}, Lcom/vino/car3dwall/Renderer;->weatherDue(JJ)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x1

    .line 62
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/RenderSlot;->awaitFrame(Z)V

    return-void

    .line 65
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1, p1, p2}, Lcom/vino/car3dwall/Desk;->shouldSkipFrame(J)Z

    move-result v1

    if-eqz v1, :cond_fps_draw

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/RenderSlot;->awaitFrame(Z)V

    return-void

    :cond_fps_draw
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v1, :cond_1

    .line 66
    invoke-direct {p0, v1, v0, p1, p2}, Lcom/vino/car3dwall/RenderSlot;->draw(Lcom/vino/car3dwall/RenderSlot$Host;ZJ)V

    :cond_1
    return-void
.end method

.method private receive(Lcom/vino/car3dwall/CarState;)V
    .locals 12

    .line 283
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 284
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1, p1}, Lcom/vino/car3dwall/Desk;->updateVehicle(Lcom/vino/car3dwall/CarState;)V

    .line 285
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    invoke-virtual {v1, p1}, Lcom/vino/car3dwall/UsageReporter;->vehicle(Lcom/vino/car3dwall/CarState;)V

    .line 286
    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameStatus(Lcom/vino/car3dwall/CarState;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v2, "vehicle"

    const-string v3, "status"

    const-string v4, "source"

    const-string v5, "UiPlus"

    const-string v6, "online"

    iget-boolean v7, p1, Lcom/vino/car3dwall/CarState;->online:Z

    .line 287
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    const-string v8, "can_request"

    iget-boolean v9, p1, Lcom/vino/car3dwall/CarState;->canRequest:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    const-string v10, "fields"

    iget v11, p1, Lcom/vino/car3dwall/CarState;->count:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array/range {v4 .. v11}, [Ljava/lang/Object;

    move-result-object v4

    .line 286
    invoke-virtual {v1, v2, v3, v4}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 288
    :cond_0
    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameReadings(Lcom/vino/car3dwall/CarState;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    .line 289
    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v3, :cond_2

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameStatus(Lcom/vino/car3dwall/CarState;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v3, :cond_2

    iget-wide v3, v0, Lcom/vino/car3dwall/CarState;->updated:J

    iget-wide v5, p1, Lcom/vino/car3dwall/CarState;->updated:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_1

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameFogProbe(Lcom/vino/car3dwall/CarState;)Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    move p1, v2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-nez v1, :cond_3

    if-nez p1, :cond_3

    return-void

    .line 291
    :cond_3
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    if-nez p1, :cond_4

    if-eqz v0, :cond_5

    .line 292
    invoke-virtual {v0}, Lcom/vino/car3dwall/Orbit;->inspecting()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 293
    :cond_4
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget v3, v0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v3, v2

    iput v3, v0, Lcom/vino/car3dwall/Desk;->revision:I

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    if-eqz v1, :cond_6

    .line 295
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 296
    :cond_6
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    sget-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    if-eq p1, v0, :cond_7

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    :cond_7
    return-void

    :catchall_0
    move-exception v0

    .line 293
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private release()V
    .locals 4

    .line 436
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    if-eqz v0, :cond_0

    .line 437
    invoke-virtual {v0}, Lcom/vino/car3dwall/Orbit;->stop()V

    .line 438
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    if-nez v0, :cond_1

    return-void

    .line 439
    :cond_1
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->unbind()V

    .line 440
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/vino/car3dwall/Renderer;->close()V

    .line 441
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    invoke-virtual {v0}, Lcom/vino/car3dwall/EglWindow;->close()V

    const/4 v0, 0x0

    .line 442
    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    .line 443
    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    const/4 v0, 0x0

    .line 444
    iput-boolean v0, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    .line 445
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v2, "egl"

    new-array v0, v0, [Ljava/lang/Object;

    const-string v3, "released"

    invoke-virtual {v1, v2, v3, v0}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 446
    const-string v0, "HanRender"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private request()V
    .locals 3

    .line 382
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->pending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->schedule:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private scheduleClock()V
    .locals 6

    .line 280
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->tick:Ljava/lang/Runnable;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    rem-long/2addr v2, v4

    sub-long/2addr v4, v2

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private scheduleFrame()V
    .locals 3

    .line 385
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->pending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 386
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-nez v0, :cond_0

    return-void

    .line 388
    :cond_0
    iget-boolean v2, p0, Lcom/vino/car3dwall/RenderSlot;->loaded:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq v2, v0, :cond_1

    goto :goto_0

    .line 396
    :cond_1
    invoke-direct {p0, v1}, Lcom/vino/car3dwall/RenderSlot;->awaitFrame(Z)V

    return-void

    .line 389
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/RenderSlot;->awaitingVsync:Z

    if-eqz v0, :cond_3

    .line 390
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->display:Landroid/view/Choreographer;

    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->frame:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v2}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 391
    iput-boolean v1, p0, Lcom/vino/car3dwall/RenderSlot;->awaitingVsync:Z

    .line 393
    :cond_3
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->draw()V

    return-void
.end method

.method private scheduleRecovery()V
    .locals 4

    .line 332
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->recover:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 334
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    sget-object v1, Lcom/vino/car3dwall/RenderSlot$Quality;->FULL:Lcom/vino/car3dwall/RenderSlot$Quality;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/RenderSlot;->gpuFailures:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 335
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->recover:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/vino/car3dwall/RenderSlot;->nextMemoryCheck:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private select(Lcom/vino/car3dwall/RenderSlot$Host;)V
    .locals 1

    const/4 v0, 0x0

    .line 215
    invoke-direct {p0, p1, v0}, Lcom/vino/car3dwall/RenderSlot;->select(Lcom/vino/car3dwall/RenderSlot$Host;Z)V

    return-void
.end method

.method private select(Lcom/vino/car3dwall/RenderSlot$Host;Z)V
    .locals 7

    .line 217
    iget-boolean v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->visible:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->hosts:[Lcom/vino/car3dwall/RenderSlot$Host;

    iget v1, p1, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    aput-object p1, v0, v1

    goto :goto_0

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->hosts:[Lcom/vino/car3dwall/RenderSlot$Host;

    iget v1, p1, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    aget-object v0, v0, v1

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->hosts:[Lcom/vino/car3dwall/RenderSlot$Host;

    iget v1, p1, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    const/4 v2, 0x0

    aput-object v2, v0, v1

    .line 219
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->hosts:[Lcom/vino/car3dwall/RenderSlot$Host;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    aget-object v1, v0, v2

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    aget-object v1, v0, v3

    .line 220
    :goto_1
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-ne v1, v0, :cond_4

    if-eq v1, p1, :cond_4

    return-void

    .line 221
    :cond_4
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    .line 222
    iget-object v4, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq v1, v4, :cond_5

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/vino/car3dwall/Orbit;->stop()V

    .line 223
    :cond_5
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-nez v0, :cond_6

    if-eqz v1, :cond_6

    move v0, v2

    goto :goto_2

    :cond_6
    move v0, v3

    .line 224
    :goto_2
    iget-object v4, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v4, :cond_7

    if-nez v1, :cond_7

    move v4, v2

    goto :goto_3

    :cond_7
    move v4, v3

    .line 225
    :goto_3
    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq v5, v1, :cond_8

    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v5, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v5, v3}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 226
    :cond_8
    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v5, :cond_9

    if-eqz v1, :cond_9

    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq v1, v5, :cond_9

    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 227
    :cond_9
    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eq v1, v5, :cond_a

    move v5, v2

    goto :goto_4

    :cond_a
    move v5, v3

    .line 228
    :goto_4
    iput-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v0, :cond_d

    .line 231
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/vino/car3dwall/RenderSlot;->start:J

    .line 232
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v0, :cond_c

    if-eqz p2, :cond_b

    if-ne v1, p1, :cond_b

    goto :goto_5

    :cond_b
    move v2, v3

    :goto_5
    invoke-direct {p0, v2}, Lcom/vino/car3dwall/RenderSlot;->activate(Z)V

    .line 233
    :cond_c
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    new-instance p2, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 234
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/RenderSlot;->configurationChanged(I)V

    .line 235
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->scheduleClock()V

    goto :goto_7

    :cond_d
    if-eqz v5, :cond_10

    .line 236
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz p1, :cond_10

    if-eqz v1, :cond_e

    .line 238
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1, v3, v3}, Lcom/vino/car3dwall/Reports;->visible(ZI)V

    .line 239
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget p2, v1, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-virtual {p1, v2, p2}, Lcom/vino/car3dwall/Reports;->visible(ZI)V

    .line 241
    :cond_e
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    if-eqz v1, :cond_f

    iget p2, v1, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    if-eq p2, v2, :cond_f

    goto :goto_6

    :cond_f
    move v2, v3

    :goto_6
    invoke-virtual {p1, v2}, Lcom/vino/car3dwall/VehicleLink;->wallpaper(Z)V

    :cond_10
    :goto_7
    if-eqz v4, :cond_11

    const-wide/16 p1, 0x0

    .line 244
    iput-wide p1, p0, Lcom/vino/car3dwall/RenderSlot;->start:J

    .line 245
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 246
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->recover:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 247
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->effect:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 248
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz p1, :cond_11

    .line 249
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1, v3, v3}, Lcom/vino/car3dwall/Reports;->visible(ZI)V

    .line 250
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    invoke-virtual {p1}, Lcom/vino/car3dwall/VehicleLink;->stop()V

    .line 251
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    invoke-virtual {p1, v3}, Lcom/vino/car3dwall/DriveLog;->visible(Z)V

    :cond_11
    if-nez v1, :cond_12

    .line 255
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object p2, p0, Lcom/vino/car3dwall/RenderSlot;->idleClose:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 256
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    new-instance p2, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda3;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8

    .line 264
    :cond_12
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    :goto_8
    return-void
.end method

.method private unbind()V
    .locals 3

    .line 425
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    if-nez v0, :cond_0

    return-void

    .line 426
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->renderer:Lcom/vino/car3dwall/Renderer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/vino/car3dwall/Renderer;->pause()V

    :cond_1
    const/4 v0, 0x0

    .line 427
    :try_start_0
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->egl:Lcom/vino/car3dwall/EglWindow;

    invoke-virtual {v1}, Lcom/vino/car3dwall/EglWindow;->detach()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 429
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    iget-object v1, v1, Lcom/vino/car3dwall/RenderSlot$Host;->detached:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 430
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    iput-object v0, v1, Lcom/vino/car3dwall/RenderSlot$Host;->detached:Ljava/util/concurrent/CountDownLatch;

    .line 431
    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    .line 433
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    invoke-virtual {v0}, Lcom/vino/car3dwall/DriveLog;->finishFrames()V

    return-void

    :catchall_0
    move-exception v1

    .line 429
    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    iget-object v2, v2, Lcom/vino/car3dwall/RenderSlot$Host;->detached:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 430
    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    iput-object v0, v2, Lcom/vino/car3dwall/RenderSlot$Host;->detached:Ljava/util/concurrent/CountDownLatch;

    .line 431
    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->bound:Lcom/vino/car3dwall/RenderSlot$Host;

    .line 432
    throw v1
.end method

.method private unlock()V
    .locals 9

    .line 94
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    new-instance v1, Lcom/vino/car3dwall/Reports;

    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    new-instance v4, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda4;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/vino/car3dwall/Reports;-><init>(Landroid/content/Context;Lcom/vino/car3dwall/Desk;Lcom/vino/car3dwall/DriveLog;Ljava/lang/Runnable;)V

    iput-object v1, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    .line 95
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    new-instance v1, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda5;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iput-object v1, v0, Lcom/vino/car3dwall/Desk;->consent:Ljava/lang/Runnable;

    .line 96
    new-instance v0, Lcom/vino/car3dwall/VehicleLink;

    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    new-instance v4, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda6;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    new-instance v6, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda7;

    invoke-direct {v6, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda7;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    new-instance v7, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda8;-><init>(Lcom/vino/car3dwall/RenderSlot;)V

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda9;

    invoke-direct {v8, v1}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda9;-><init>(Lcom/vino/car3dwall/Desk;)V

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/vino/car3dwall/VehicleLink;-><init>(Landroid/content/Context;Ljava/util/function/Consumer;Lcom/vino/car3dwall/DriveLog;Ljava/util/function/Supplier;Ljava/util/function/IntSupplier;Ljava/util/function/BooleanSupplier;)V

    .line 97
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    new-instance v2, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda10;-><init>(Lcom/vino/car3dwall/VehicleLink;)V

    iput-object v2, v1, Lcom/vino/car3dwall/Desk;->diagnosticConsentChanged:Ljava/lang/Runnable;

    .line 98
    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    .line 99
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    new-instance v2, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda11;-><init>(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/VehicleLink;)V

    invoke-virtual {v1, v2}, Lcom/vino/car3dwall/Reports;->beforeArchive(Ljava/util/function/Consumer;)V

    .line 100
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda12;

    invoke-direct {v2, v1}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda12;-><init>(Lcom/vino/car3dwall/VehicleLink;)V

    iput-object v2, v0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    .line 101
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda13;

    invoke-direct {v2, v1}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda13;-><init>(Lcom/vino/car3dwall/VehicleLink;)V

    iput-object v2, v0, Lcom/vino/car3dwall/Desk;->authorize:Ljava/lang/Runnable;

    .line 102
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    const-string v2, "drive"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Desk;->restore(Landroid/content/SharedPreferences;)V

    .line 103
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->orbit:Lcom/vino/car3dwall/Orbit;

    if-eqz v0, :cond_0

    .line 104
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->profile:Lcom/vino/car3dwall/VehicleProfile;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v2, v2, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Orbit;->restore(Landroid/content/SharedPreferences;)V

    .line 105
    :cond_0
    const-string v0, "HanRender"

    const-string v1, "user unlocked"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v0, :cond_2

    .line 107
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->activate()V

    .line 108
    :cond_1
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    :cond_2
    return-void
.end method


# virtual methods
.method closePanel()Z
    .locals 5

    .line 299
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Announcements;->back()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 300
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->open:Z

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    .line 301
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Desk;->dismissTip()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0, v2}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 302
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->idleClose:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 304
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    iget-object v2, p0, Lcom/vino/car3dwall/RenderSlot;->idleClose:Ljava/lang/Runnable;

    const-wide/16 v3, 0x7530

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 305
    :cond_3
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->dirty:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 306
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    :cond_4
    :goto_0
    return v1
.end method

.method configurationChanged(I)V
    .locals 4

    .line 268
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/Desk;->updateTime(I)V

    .line 269
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    and-int/lit8 p1, p1, 0x30

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->mode:I

    .line 270
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "system_night"

    const-string v3, "mode"

    filled-new-array {v2, p1, v3, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 269
    const-string v1, "display"

    const-string v2, "theme"

    invoke-virtual {v0, v1, v2, p1}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 271
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->request()V

    :cond_1
    return-void
.end method

.method synthetic lambda$draw$6$com-vino-car3dwall-RenderSlot()V
    .locals 1

    .line 603
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->feed:Lcom/vino/car3dwall/VehicleLink;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/vino/car3dwall/VehicleLink;->modelChanged()V

    :cond_0
    return-void
.end method

.method synthetic lambda$draw$7$com-vino-car3dwall-RenderSlot(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 605
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u52a0\u8f7d\u5931\u8d25\uff0c\u5df2\u5207\u56de"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$select$4$com-vino-car3dwall-RenderSlot()V
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz v0, :cond_0

    return-void

    .line 258
    :cond_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/RenderSlot;->awaitingVsync:Z

    if-eqz v0, :cond_1

    .line 259
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->display:Landroid/view/Choreographer;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot;->frame:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/vino/car3dwall/RenderSlot;->awaitingVsync:Z

    .line 262
    :cond_1
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->unbind()V

    return-void
.end method

.method synthetic lambda$trim$5$com-vino-car3dwall-RenderSlot(ZI)V
    .locals 4

    .line 0
    if-eqz p1, :cond_0

    .line 317
    sget-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/RenderSlot;->changeQuality(Lcom/vino/car3dwall/RenderSlot$Quality;)V

    .line 318
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/vino/car3dwall/RenderSlot;->nextMemoryCheck:J

    .line 320
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-nez v0, :cond_2

    if-nez p1, :cond_1

    const/16 p1, 0xa

    if-eq p2, p1, :cond_1

    const/16 p1, 0x28

    if-lt p2, p1, :cond_2

    .line 322
    :cond_1
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->release()V

    goto :goto_0

    .line 323
    :cond_2
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->current:Lcom/vino/car3dwall/RenderSlot$Host;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->quality:Lcom/vino/car3dwall/RenderSlot$Quality;

    sget-object p2, Lcom/vino/car3dwall/RenderSlot$Quality;->FULL:Lcom/vino/car3dwall/RenderSlot$Quality;

    if-eq p1, p2, :cond_3

    .line 324
    invoke-direct {p0}, Lcom/vino/car3dwall/RenderSlot;->scheduleRecovery()V

    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$unlock$0$com-vino-car3dwall-RenderSlot()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v0, v0, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    return-object v0
.end method

.method synthetic lambda$unlock$1$com-vino-car3dwall-RenderSlot()I
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->mode:I

    return v0
.end method

.method synthetic lambda$unlock$2$com-vino-car3dwall-RenderSlot(Ljava/lang/Runnable;)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->main:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$unlock$3$com-vino-car3dwall-RenderSlot(Lcom/vino/car3dwall/VehicleLink;Ljava/lang/Runnable;)V
    .locals 1

    .line 99
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p2}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda14;-><init>(Lcom/vino/car3dwall/RenderSlot;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Lcom/vino/car3dwall/VehicleLink;->flushDiagnostic(Ljava/lang/Runnable;)V

    return-void
.end method

.method trim(I)V
    .locals 2

    const/16 v0, 0x14

    if-ne p1, v0, :cond_0

    return-void

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot;->log:Lcom/vino/car3dwall/DriveLog;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/DriveLog;->trim(I)V

    const/16 v0, 0xf

    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 314
    :goto_0
    new-instance v1, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, v0, p1}, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda15;-><init>(Lcom/vino/car3dwall/RenderSlot;ZI)V

    if-eqz v0, :cond_2

    .line 327
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 328
    :cond_2
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot;->worker:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method
