.class public final synthetic Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/Desk;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/Desk;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda9;->f$0:Lcom/vino/car3dwall/Desk;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda9;->f$0:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Desk;->vehicleDetailAllowed()Z

    move-result v0

    return v0
.end method
