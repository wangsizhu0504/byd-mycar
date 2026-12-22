.class final Lcom/vino/car3dwall/BodyMotion$Slice;
.super Ljava/lang/Object;
.source "BodyMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/BodyMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slice"
.end annotation


# instance fields
.field final count:I

.field final first:I

.field final part:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/vino/car3dwall/BodyMotion$Slice;->part:I

    iput p2, p0, Lcom/vino/car3dwall/BodyMotion$Slice;->first:I

    iput p3, p0, Lcom/vino/car3dwall/BodyMotion$Slice;->count:I

    return-void
.end method
