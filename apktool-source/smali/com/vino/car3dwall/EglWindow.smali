.class final Lcom/vino/car3dwall/EglWindow;
.super Ljava/lang/Object;
.source "EglWindow.java"


# instance fields
.field private final config:Landroid/opengl/EGLConfig;

.field private final context:Landroid/opengl/EGLContext;

.field private final display:Landroid/opengl/EGLDisplay;

.field private final idle:Landroid/opengl/EGLSurface;

.field private window:Landroid/opengl/EGLSurface;


# direct methods
.method constructor <init>()V
    .locals 13

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v9

    iput-object v9, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    .line 15
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v1, p0, Lcom/vino/car3dwall/EglWindow;->window:Landroid/opengl/EGLSurface;

    const/4 v1, 0x0

    .line 18
    invoke-static {v9, v1, v0, v1, v0}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v1

    invoke-static {v1}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    const/16 v1, 0xd

    .line 19
    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v10, 0x1

    .line 21
    new-array v11, v10, [Landroid/opengl/EGLConfig;

    .line 22
    new-array v12, v10, [I

    const/4 v6, 0x1

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v1, v9

    move-object v4, v11

    move-object v7, v12

    .line 23
    invoke-static/range {v1 .. v8}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v1

    if-eqz v1, :cond_0

    aget v1, v12, v0

    if-lez v1, :cond_0

    move v1, v10

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-static {v1}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    .line 24
    aget-object v1, v11, v0

    iput-object v1, p0, Lcom/vino/car3dwall/EglWindow;->config:Landroid/opengl/EGLConfig;

    .line 25
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v3, 0x3098

    const/4 v4, 0x3

    const/16 v5, 0x3038

    filled-new-array {v3, v4, v5}, [I

    move-result-object v3

    invoke-static {v9, v1, v2, v3, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v2

    iput-object v2, p0, Lcom/vino/car3dwall/EglWindow;->context:Landroid/opengl/EGLContext;

    .line 27
    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v2, v3, :cond_1

    move v3, v10

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    invoke-static {v3}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    const/16 v3, 0x3057

    const/16 v4, 0x3056

    .line 28
    filled-new-array {v3, v10, v4, v10, v5}, [I

    move-result-object v3

    invoke-static {v9, v1, v3, v0}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, Lcom/vino/car3dwall/EglWindow;->idle:Landroid/opengl/EGLSurface;

    .line 29
    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v1, v3, :cond_2

    move v0, v10

    :cond_2
    invoke-static {v0}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    .line 30
    invoke-static {v9, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    invoke-static {v0}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    return-void

    :array_0
    .array-data 4
        0x3040
        0x40
        0x3033
        0x5
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3038
    .end array-data
.end method

.method private static require(Z)V
    .locals 2

    if-eqz p0, :cond_0

    return-void

    .line 61
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EGL 0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method attach(Landroid/view/Surface;)V
    .locals 4

    .line 34
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/vino/car3dwall/EglWindow;->config:Landroid/opengl/EGLConfig;

    const/16 v2, 0x3038

    filled-new-array {v2}, [I

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v1, p1, v2, v3}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/EglWindow;->window:Landroid/opengl/EGLSurface;

    .line 35
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq p1, v0, :cond_0

    const/4 v3, 0x1

    :cond_0
    invoke-static {v3}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    .line 36
    iget-object p1, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->window:Landroid/opengl/EGLSurface;

    iget-object v1, p0, Lcom/vino/car3dwall/EglWindow;->context:Landroid/opengl/EGLContext;

    invoke-static {p1, v0, v0, v1}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result p1

    invoke-static {p1}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    return-void
.end method

.method close()V
    .locals 4

    .line 52
    invoke-virtual {p0}, Lcom/vino/car3dwall/EglWindow;->detach()V

    .line 53
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 54
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/vino/car3dwall/EglWindow;->idle:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 55
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/vino/car3dwall/EglWindow;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 56
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    invoke-static {v0}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    .line 57
    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    return-void
.end method

.method detach()V
    .locals 3

    .line 44
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->window:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v0, v1, :cond_0

    return-void

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/vino/car3dwall/EglWindow;->idle:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/vino/car3dwall/EglWindow;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    invoke-static {v0}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    .line 47
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/vino/car3dwall/EglWindow;->window:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 48
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/vino/car3dwall/EglWindow;->window:Landroid/opengl/EGLSurface;

    return-void
.end method

.method present()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/vino/car3dwall/EglWindow;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/vino/car3dwall/EglWindow;->window:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    move-result v0

    invoke-static {v0}, Lcom/vino/car3dwall/EglWindow;->require(Z)V

    return-void
.end method
