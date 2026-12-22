.class public final Lcom/vino/car3dwall/Viewer;
.super Landroid/app/Activity;
.source "Viewer.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback2;


# instance fields
.field private host:Lcom/vino/car3dwall/RenderSlot$Host;

.field private slot:Lcom/vino/car3dwall/RenderSlot;


# direct methods
.method public static synthetic $r8$lambda$Jj9RmCKYZZI31Eajc6PAvkPdCv0(Lcom/vino/car3dwall/Viewer;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/Viewer;->choose()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private choose()V
    .locals 3

    .line 36
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.service.wallpaper.CHANGE_LIVE_WALLPAPER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 37
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/vino/car3dwall/WallPaperEngine;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "android.service.wallpaper.extra.LIVE_WALLPAPER_COMPONENT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 38
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/Viewer;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 40
    :catch_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.service.wallpaper.LIVE_WALLPAPER_CHOOSER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/Viewer;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 42
    :catch_1
    const-string v0, "\u7cfb\u7edf\u672a\u63d0\u4f9b\u58c1\u7eb8\u9009\u62e9\u5668"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private immersive()V
    .locals 2

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 49
    invoke-virtual {p0}, Lcom/vino/car3dwall/Viewer;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 50
    invoke-virtual {p0}, Lcom/vino/car3dwall/Viewer;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x2

    .line 52
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 53
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    goto :goto_0

    .line 54
    :cond_1
    invoke-virtual {p0}, Lcom/vino/car3dwall/Viewer;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-vino-car3dwall-Viewer(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 23
    iget-object p1, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/RenderSlot$Host;->touch(Landroid/view/MotionEvent;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onBackPressed()V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    iget-object v0, v0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    invoke-virtual {v0}, Lcom/vino/car3dwall/RenderSlot;->closePanel()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :cond_1
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 67
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 68
    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/RenderSlot;->configurationChanged(I)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 17
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 18
    invoke-static {p0}, Lcom/vino/car3dwall/RenderSlot;->get(Landroid/content/Context;)Lcom/vino/car3dwall/RenderSlot;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    .line 19
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lcom/vino/car3dwall/RenderSlot$Host;-><init>(Lcom/vino/car3dwall/RenderSlot;I)V

    iput-object v0, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    .line 20
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Landroid/view/SurfaceView;

    invoke-direct {v0, p0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 22
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-interface {v1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 23
    new-instance v1, Lcom/vino/car3dwall/Viewer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/Viewer$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/Viewer;)V

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 24
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 25
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Viewer;->setContentView(Landroid/view/View;)V

    .line 26
    invoke-direct {p0}, Lcom/vino/car3dwall/Viewer;->immersive()V

    .line 27
    iget-object p1, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->viewerStarted()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {v0}, Lcom/vino/car3dwall/RenderSlot$Host;->dispose()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .locals 2

    .line 71
    invoke-super {p0}, Landroid/app/Activity;->onLowMemory()V

    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/RenderSlot;->trim(I)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 63
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    iget-object v0, v0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    new-instance v1, Lcom/vino/car3dwall/Viewer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/Viewer$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/Viewer;)V

    iput-object v1, v0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/RenderSlot$Host;->show(Z)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    iget-object v0, v0, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/RenderSlot$Host;->show(Z)V

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    iget-object v0, p0, Lcom/vino/car3dwall/Viewer;->slot:Lcom/vino/car3dwall/RenderSlot;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/RenderSlot;->trim(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 58
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/vino/car3dwall/Viewer;->immersive()V

    :cond_0
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 60
    iget-object p2, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {p2, p1, p3, p4}, Lcom/vino/car3dwall/RenderSlot$Host;->resize(Landroid/view/SurfaceHolder;II)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 62
    iget-object p1, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {p1}, Lcom/vino/car3dwall/RenderSlot$Host;->destroy()V

    return-void
.end method

.method public surfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 61
    iget-object p1, p0, Lcom/vino/car3dwall/Viewer;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {p1}, Lcom/vino/car3dwall/RenderSlot$Host;->redraw()V

    return-void
.end method
