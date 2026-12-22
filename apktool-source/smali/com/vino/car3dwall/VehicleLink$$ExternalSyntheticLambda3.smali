.class public final synthetic Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/VehicleLink;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/VehicleLink;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda3;->f$0:Lcom/vino/car3dwall/VehicleLink;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda3;->f$0:Lcom/vino/car3dwall/VehicleLink;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleLink;->receive(Ljava/lang/String;)V

    return-void
.end method
