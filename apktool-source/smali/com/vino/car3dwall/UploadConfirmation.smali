.class final Lcom/vino/car3dwall/UploadConfirmation;
.super Ljava/lang/Object;
.source "UploadConfirmation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/UploadConfirmation$Selection;
    }
.end annotation


# instance fields
.field private final readyAt:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method constructor <init>()V
    .locals 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide v1, 0x7fffffffffffffffL

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation;->readyAt:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method


# virtual methods
.method accepts(J)Z
    .locals 4

    .line 14
    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation;->readyAt:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    cmp-long p1, p1, v0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method presented(J)V
    .locals 3

    .line 10
    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation;->readyAt:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x1a4

    add-long/2addr p1, v1

    const-wide v1, 0x7fffffffffffffffL

    invoke-virtual {v0, v1, v2, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    return-void
.end method
