.class public final synthetic Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/RenderSlot;

.field public final synthetic f$1:Lcom/vino/car3dwall/VehicleLink;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/VehicleLink;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda11;->f$0:Lcom/vino/car3dwall/RenderSlot;

    iput-object p2, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda11;->f$1:Lcom/vino/car3dwall/VehicleLink;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda11;->f$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda11;->f$1:Lcom/vino/car3dwall/VehicleLink;

    check-cast p1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lcom/vino/car3dwall/RenderSlot;->lambda$unlock$3$com-vino-car3dwall-RenderSlot(Lcom/vino/car3dwall/VehicleLink;Ljava/lang/Runnable;)V

    return-void
.end method
