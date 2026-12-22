.class Lcom/vino/car3dwall/WallPaperEngine$2;
.super Landroid/service/wallpaper/WallpaperService$Engine;
.source "WallPaperEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vino/car3dwall/WallPaperEngine;->onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private host:Lcom/vino/car3dwall/RenderSlot$Host;

.field final synthetic this$0:Lcom/vino/car3dwall/WallPaperEngine;

.field private final update:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private visible:Z


# direct methods
.method constructor <init>(Lcom/vino/car3dwall/WallPaperEngine;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-direct {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;-><init>(Landroid/service/wallpaper/WallpaperService;)V

    .line 50
    new-instance p1, Lcom/vino/car3dwall/WallPaperEngine$2$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/vino/car3dwall/WallPaperEngine$2$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/WallPaperEngine$2;)V

    iput-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->update:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method synthetic lambda$$0$com-vino-car3dwall-WallPaperEngine$2(Ljava/lang/Boolean;)V
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    iget-boolean v1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->visible:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-static {v1}, Lcom/vino/car3dwall/WallPaperEngine;->access$200(Lcom/vino/car3dwall/WallPaperEngine;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-static {v1}, Lcom/vino/car3dwall/WallPaperEngine;->access$000(Lcom/vino/car3dwall/WallPaperEngine;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/vino/car3dwall/RenderSlot$Host;->show(ZZ)V

    return-void
.end method

.method public onCreate(Landroid/view/SurfaceHolder;)V
    .locals 3

    .line 52
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onCreate(Landroid/view/SurfaceHolder;)V

    .line 53
    new-instance p1, Lcom/vino/car3dwall/RenderSlot$Host;

    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->get(Landroid/content/Context;)Lcom/vino/car3dwall/RenderSlot;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/vino/car3dwall/WallPaperEngine$2;->isPreview()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-direct {p1, v0, v1}, Lcom/vino/car3dwall/RenderSlot$Host;-><init>(Lcom/vino/car3dwall/RenderSlot;I)V

    iput-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    .line 54
    iget-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-static {p1}, Lcom/vino/car3dwall/WallPaperEngine;->access$100(Lcom/vino/car3dwall/WallPaperEngine;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->update:Ljava/util/function/Consumer;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "engine created preview="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/vino/car3dwall/WallPaperEngine$2;->isPreview()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HanRender"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 56
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/WallPaperEngine$2;->setTouchEventsEnabled(Z)V

    .line 57
    invoke-virtual {p0, v2}, Lcom/vino/car3dwall/WallPaperEngine$2;->setOffsetNotificationsEnabled(Z)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-static {v0}, Lcom/vino/car3dwall/WallPaperEngine;->access$100(Lcom/vino/car3dwall/WallPaperEngine;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->update:Ljava/util/function/Consumer;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {v0}, Lcom/vino/car3dwall/RenderSlot$Host;->dispose()V

    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->onDestroy()V

    return-void
.end method

.method public onSurfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 66
    iget-object p2, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {p2, p1, p3, p4}, Lcom/vino/car3dwall/RenderSlot$Host;->resize(Landroid/view/SurfaceHolder;II)V

    return-void
.end method

.method public onSurfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 3

    .line 60
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 61
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v0

    .line 62
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "surface created "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HanRender"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual {v1, p1, v2, v0}, Lcom/vino/car3dwall/RenderSlot$Host;->resize(Landroid/view/SurfaceHolder;II)V

    :cond_0
    return-void
.end method

.method public onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {p1}, Lcom/vino/car3dwall/RenderSlot$Host;->destroy()V

    return-void
.end method

.method public onSurfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 68
    iget-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {p1}, Lcom/vino/car3dwall/RenderSlot$Host;->redraw()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->host:Lcom/vino/car3dwall/RenderSlot$Host;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/RenderSlot$Host;->touch(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onVisibilityChanged(Z)V
    .locals 2

    .line 70
    iput-boolean p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->visible:Z

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wallpaper visible="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HanRender"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$2;->update:Ljava/util/function/Consumer;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method
