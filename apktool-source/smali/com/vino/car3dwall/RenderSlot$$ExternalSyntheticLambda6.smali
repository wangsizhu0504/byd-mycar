.class public final synthetic Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/RenderSlot;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/RenderSlot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda6;->f$0:Lcom/vino/car3dwall/RenderSlot;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$$ExternalSyntheticLambda6;->f$0:Lcom/vino/car3dwall/RenderSlot;

    check-cast p1, Lcom/vino/car3dwall/CarState;

    invoke-static {v0, p1}, Lcom/vino/car3dwall/RenderSlot;->$r8$lambda$xDSaZqG2dKf3fflqY8B1zcGhUYI(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/CarState;)V

    return-void
.end method
