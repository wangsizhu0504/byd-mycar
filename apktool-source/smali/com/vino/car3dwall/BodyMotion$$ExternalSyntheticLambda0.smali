.class public final synthetic Lcom/vino/car3dwall/BodyMotion$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/vino/car3dwall/BodyMotion$Slice;

    invoke-static {p1}, Lcom/vino/car3dwall/BodyMotion;->lambda$new$0(Lcom/vino/car3dwall/BodyMotion$Slice;)I

    move-result p1

    return p1
.end method
