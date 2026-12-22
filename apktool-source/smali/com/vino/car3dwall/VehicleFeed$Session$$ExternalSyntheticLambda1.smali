.class public final synthetic Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/VehicleFeed$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/VehicleFeed$Session;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/VehicleFeed$Session;

    invoke-virtual {v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->lambda$completeRequest$4$com-vino-car3dwall-VehicleFeed$Session()V

    return-void
.end method
