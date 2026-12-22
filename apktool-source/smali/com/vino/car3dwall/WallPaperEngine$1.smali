.class Lcom/vino/car3dwall/WallPaperEngine$1;
.super Landroid/content/BroadcastReceiver;
.source "WallPaperEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/WallPaperEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vino/car3dwall/WallPaperEngine;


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

    .line 15
    iput-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$1;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 17
    const-string v0, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->get(Landroid/content/Context;)Lcom/vino/car3dwall/RenderSlot;

    goto :goto_1

    .line 19
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$1;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-static {p1, p2}, Lcom/vino/car3dwall/WallPaperEngine;->access$002(Lcom/vino/car3dwall/WallPaperEngine;Z)Z

    .line 20
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "screen="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/vino/car3dwall/WallPaperEngine$1;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-static {p2}, Lcom/vino/car3dwall/WallPaperEngine;->access$000(Lcom/vino/car3dwall/WallPaperEngine;)Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HanRender"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    iget-object p1, p0, Lcom/vino/car3dwall/WallPaperEngine$1;->this$0:Lcom/vino/car3dwall/WallPaperEngine;

    invoke-static {p1}, Lcom/vino/car3dwall/WallPaperEngine;->access$100(Lcom/vino/car3dwall/WallPaperEngine;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/function/Consumer;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
