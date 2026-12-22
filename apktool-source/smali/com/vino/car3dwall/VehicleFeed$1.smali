.class Lcom/vino/car3dwall/VehicleFeed$1;
.super Ljava/lang/Object;
.source "VehicleFeed.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vino/car3dwall/VehicleFeed;->bind(Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vino/car3dwall/VehicleFeed;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/vino/car3dwall/VehicleFeed;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    iput-object p2, p0, Lcom/vino/car3dwall/VehicleFeed$1;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .locals 0

    .line 117
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$1;->onServiceDisconnected(Landroid/content/ComponentName;)V

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 2

    .line 119
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {p1}, Lcom/vino/car3dwall/VehicleFeed;->access$000(Lcom/vino/car3dwall/VehicleFeed;)Landroid/content/ServiceConnection;

    move-result-object p1

    if-ne p1, p0, :cond_0

    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$1;->val$pkg:Ljava/lang/String;

    const-string v1, "bydmodule"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/vino/car3dwall/VehicleFeed;->access$700(Lcom/vino/car3dwall/VehicleFeed;Z)V

    :cond_0
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$000(Lcom/vino/car3dwall/VehicleFeed;)Landroid/content/ServiceConnection;

    move-result-object v0

    if-eq v0, p0, :cond_0

    return-void

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$100(Lcom/vino/car3dwall/VehicleFeed;)V

    .line 108
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    const-string v1, "com.wzw.bydmodule"

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "BydModule"

    goto :goto_0

    :cond_1
    const-string p1, "UiSetting"

    :goto_0
    invoke-static {v0, p1}, Lcom/vino/car3dwall/VehicleFeed;->access$202(Lcom/vino/car3dwall/VehicleFeed;Ljava/lang/String;)Ljava/lang/String;

    .line 109
    new-instance p1, Lcom/vino/car3dwall/VehicleFeed$Session;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$200(Lcom/vino/car3dwall/VehicleFeed;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v2}, Lcom/vino/car3dwall/VehicleFeed;->access$300(Lcom/vino/car3dwall/VehicleFeed;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v0, p2, v1, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;-><init>(Lcom/vino/car3dwall/VehicleFeed;Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    iget-object p2, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {p2, p1}, Lcom/vino/car3dwall/VehicleFeed;->access$402(Lcom/vino/car3dwall/VehicleFeed;Lcom/vino/car3dwall/VehicleFeed$Session;)Lcom/vino/car3dwall/VehicleFeed$Session;

    .line 111
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/vino/car3dwall/VehicleFeed$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/vino/car3dwall/VehicleFeed$1$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 115
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {p1}, Lcom/vino/car3dwall/VehicleFeed;->access$000(Lcom/vino/car3dwall/VehicleFeed;)Landroid/content/ServiceConnection;

    move-result-object p1

    if-ne p1, p0, :cond_0

    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$1;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {p1}, Lcom/vino/car3dwall/VehicleFeed;->access$600(Lcom/vino/car3dwall/VehicleFeed;)V

    :cond_0
    return-void
.end method
