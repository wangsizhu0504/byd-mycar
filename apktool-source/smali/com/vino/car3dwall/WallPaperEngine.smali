.class public final Lcom/vino/car3dwall/WallPaperEngine;
.super Landroid/service/wallpaper/WallpaperService;
.source "WallPaperEngine.java"


# instance fields
.field private final acc:Lcom/vino/car3dwall/AccMonitor;

.field private final displays:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field private final events:Landroid/content/BroadcastReceiver;

.field private powered:Z

.field private screenOn:Z


# direct methods
.method public static synthetic $r8$lambda$LDt64dUhz7V_-HDKqB-CXytxUq8(Lcom/vino/car3dwall/WallPaperEngine;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/WallPaperEngine;->power(Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Landroid/service/wallpaper/WallpaperService;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->displays:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->powered:Z

    .line 14
    new-instance v0, Lcom/vino/car3dwall/AccMonitor;

    new-instance v1, Lcom/vino/car3dwall/WallPaperEngine$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/WallPaperEngine$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/WallPaperEngine;)V

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/AccMonitor;-><init>(Ljava/util/function/Consumer;)V

    iput-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->acc:Lcom/vino/car3dwall/AccMonitor;

    .line 15
    new-instance v0, Lcom/vino/car3dwall/WallPaperEngine$1;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/WallPaperEngine$1;-><init>(Lcom/vino/car3dwall/WallPaperEngine;)V

    iput-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->events:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/vino/car3dwall/WallPaperEngine;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/vino/car3dwall/WallPaperEngine;->screenOn:Z

    return p0
.end method

.method static synthetic access$002(Lcom/vino/car3dwall/WallPaperEngine;Z)Z
    .locals 0

    .line 11
    iput-boolean p1, p0, Lcom/vino/car3dwall/WallPaperEngine;->screenOn:Z

    return p1
.end method

.method static synthetic access$100(Lcom/vino/car3dwall/WallPaperEngine;)Ljava/util/ArrayList;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/vino/car3dwall/WallPaperEngine;->displays:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/vino/car3dwall/WallPaperEngine;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/vino/car3dwall/WallPaperEngine;->powered:Z

    return p0
.end method

.method private power(Z)V
    .locals 3

    .line 36
    iget-boolean v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->powered:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 37
    :cond_0
    iput-boolean p1, p0, Lcom/vino/car3dwall/WallPaperEngine;->powered:Z

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "power="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HanRender"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->displays:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 80
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 81
    invoke-static {p0}, Lcom/vino/car3dwall/RenderSlot;->get(Landroid/content/Context;)Lcom/vino/car3dwall/RenderSlot;

    move-result-object v0

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/RenderSlot;->configurationChanged(I)V

    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 26
    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService;->onCreate()V

    .line 27
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.USER_UNLOCKED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 28
    iget-object v1, p0, Lcom/vino/car3dwall/WallPaperEngine;->acc:Lcom/vino/car3dwall/AccMonitor;

    invoke-virtual {v1}, Lcom/vino/car3dwall/AccMonitor;->register()Z

    move-result v1

    .line 29
    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {p0, v2}, Lcom/vino/car3dwall/WallPaperEngine;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    invoke-virtual {v2}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v2

    iput-boolean v2, p0, Lcom/vino/car3dwall/WallPaperEngine;->screenOn:Z

    .line 30
    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 31
    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 32
    iget-object v2, p0, Lcom/vino/car3dwall/WallPaperEngine;->events:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2, v0}, Lcom/vino/car3dwall/WallPaperEngine;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "wallpaper service created acc="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HanRender"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;
    .locals 1

    .line 47
    new-instance v0, Lcom/vino/car3dwall/WallPaperEngine$2;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/WallPaperEngine$2;-><init>(Lcom/vino/car3dwall/WallPaperEngine;)V

    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->events:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/WallPaperEngine;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 43
    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine;->acc:Lcom/vino/car3dwall/AccMonitor;

    invoke-virtual {v0}, Lcom/vino/car3dwall/AccMonitor;->unregister()V

    .line 44
    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .locals 2

    .line 84
    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService;->onLowMemory()V

    invoke-static {p0}, Lcom/vino/car3dwall/RenderSlot;->get(Landroid/content/Context;)Lcom/vino/car3dwall/RenderSlot;

    move-result-object v0

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/RenderSlot;->trim(I)V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 83
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService;->onTrimMemory(I)V

    invoke-static {p0}, Lcom/vino/car3dwall/RenderSlot;->get(Landroid/content/Context;)Lcom/vino/car3dwall/RenderSlot;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/RenderSlot;->trim(I)V

    return-void
.end method
