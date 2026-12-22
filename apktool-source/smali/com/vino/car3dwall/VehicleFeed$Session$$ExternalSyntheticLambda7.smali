.class public final synthetic Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/VehicleFeed$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda7;->f$0:Lcom/vino/car3dwall/VehicleFeed$Session;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda7;->f$0:Lcom/vino/car3dwall/VehicleFeed$Session;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lorg/json/JSONObject;

    invoke-static {v0, p1, p2}, Lcom/vino/car3dwall/VehicleFeed$Session;->$r8$lambda$zavwzwmZiNiR6WSen78CYrl8RPY(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
