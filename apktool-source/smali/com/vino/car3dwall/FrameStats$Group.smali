.class final Lcom/vino/car3dwall/FrameStats$Group;
.super Ljava/lang/Object;
.source "FrameStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/FrameStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Group"
.end annotation


# instance fields
.field active:J

.field compact:J

.field drawCpuNs:J

.field drops:J

.field freeze:J

.field gapMax:J

.field gapOver150:J

.field final gaps:[J

.field h:I

.field final hd:Z

.field final hist:[J

.field final host:I

.field intervals:J

.field max:J

.field minH:I

.field minW:I

.field final mode:I

.field final model:Ljava/lang/String;

.field n:J

.field final night:Z

.field final scene:I

.field severe:J

.field slow:J

.field swap:J

.field swapTotal:J

.field final target:I

.field total:J

.field w:I


# direct methods
.method constructor <init>(Ljava/lang/String;ZIZIII)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    invoke-static {}, Lcom/vino/car3dwall/FrameStats;->access$000()[I

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->hist:[J

    invoke-static {}, Lcom/vino/car3dwall/FrameStats;->access$000()[I

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->gaps:[J

    .line 27
    iput-object p1, p0, Lcom/vino/car3dwall/FrameStats$Group;->model:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/vino/car3dwall/FrameStats$Group;->hd:Z

    iput p3, p0, Lcom/vino/car3dwall/FrameStats$Group;->scene:I

    iput-boolean p4, p0, Lcom/vino/car3dwall/FrameStats$Group;->night:Z

    .line 28
    iput p5, p0, Lcom/vino/car3dwall/FrameStats$Group;->host:I

    iput p6, p0, Lcom/vino/car3dwall/FrameStats$Group;->mode:I

    iput p7, p0, Lcom/vino/car3dwall/FrameStats$Group;->target:I

    return-void
.end method


# virtual methods
.method fps()Ljava/lang/Double;
    .locals 6

    .line 47
    iget-wide v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->active:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    iget-wide v2, p0, Lcom/vino/car3dwall/FrameStats$Group;->intervals:J

    long-to-double v2, v2

    const-wide v4, 0x40c3880000000000L    # 10000.0

    mul-double/2addr v2, v4

    long-to-double v0, v0

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method matches(Ljava/lang/String;ZIZIII)Z
    .locals 1

    .line 31
    iget v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->mode:I

    if-ne v0, p6, :cond_0

    iget p6, p0, Lcom/vino/car3dwall/FrameStats$Group;->scene:I

    if-ne p6, p3, :cond_0

    iget-boolean p3, p0, Lcom/vino/car3dwall/FrameStats$Group;->night:Z

    if-ne p3, p4, :cond_0

    iget-boolean p3, p0, Lcom/vino/car3dwall/FrameStats$Group;->hd:Z

    if-ne p3, p2, :cond_0

    iget p2, p0, Lcom/vino/car3dwall/FrameStats$Group;->host:I

    if-ne p2, p5, :cond_0

    iget p2, p0, Lcom/vino/car3dwall/FrameStats$Group;->target:I

    if-ne p2, p7, :cond_0

    iget-object p2, p0, Lcom/vino/car3dwall/FrameStats$Group;->model:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method mode()Ljava/lang/String;
    .locals 2

    .line 48
    invoke-static {}, Lcom/vino/car3dwall/FrameStats;->access$100()[Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/vino/car3dwall/FrameStats$Group;->mode:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method p95()J
    .locals 6

    .line 37
    iget-wide v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->n:J

    const-wide/16 v2, 0x5f

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x63

    add-long/2addr v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    const/4 v2, 0x0

    .line 38
    :goto_0
    iget-object v3, p0, Lcom/vino/car3dwall/FrameStats$Group;->hist:[J

    array-length v4, v3

    if-ge v2, v4, :cond_1

    aget-wide v4, v3, v2

    sub-long/2addr v0, v4

    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-gtz v3, :cond_0

    iget-wide v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->max:J

    invoke-static {}, Lcom/vino/car3dwall/FrameStats;->access$000()[I

    move-result-object v3

    aget v2, v3, v2

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 39
    :cond_1
    iget-wide v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->max:J

    return-wide v0
.end method

.method p95Gap()Ljava/lang/Long;
    .locals 8

    .line 42
    iget-wide v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->intervals:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const-wide/16 v4, 0x5f

    mul-long/2addr v0, v4

    const-wide/16 v4, 0x63

    add-long/2addr v0, v4

    const-wide/16 v4, 0x64

    .line 43
    div-long/2addr v0, v4

    const/4 v4, 0x0

    .line 44
    :goto_0
    iget-object v5, p0, Lcom/vino/car3dwall/FrameStats$Group;->gaps:[J

    array-length v6, v5

    if-ge v4, v6, :cond_2

    aget-wide v6, v5, v4

    sub-long/2addr v0, v6

    cmp-long v5, v0, v2

    if-gtz v5, :cond_1

    iget-wide v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->gapMax:J

    invoke-static {}, Lcom/vino/car3dwall/FrameStats;->access$000()[I

    move-result-object v2

    aget v2, v2, v4

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 45
    :cond_2
    iget-wide v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->gapMax:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method quality()Ljava/lang/String;
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->hd:Z

    if-eqz v0, :cond_0

    const-string v0, "hd"

    goto :goto_0

    :cond_0
    const-string v0, "balanced"

    :goto_0
    return-object v0
.end method

.method size(II)V
    .locals 7

    .line 34
    iget v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->minW:I

    if-eqz v0, :cond_0

    int-to-long v1, p1

    int-to-long v3, p2

    mul-long/2addr v1, v3

    int-to-long v3, v0

    iget v0, p0, Lcom/vino/car3dwall/FrameStats$Group;->minH:I

    int-to-long v5, v0

    mul-long/2addr v3, v5

    cmp-long v0, v1, v3

    if-gez v0, :cond_1

    :cond_0
    iput p1, p0, Lcom/vino/car3dwall/FrameStats$Group;->minW:I

    iput p2, p0, Lcom/vino/car3dwall/FrameStats$Group;->minH:I

    :cond_1
    return-void
.end method

.method surface()Ljava/lang/String;
    .locals 2

    .line 49
    invoke-static {}, Lcom/vino/car3dwall/FrameStats;->access$200()[Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/vino/car3dwall/FrameStats$Group;->host:I

    aget-object v0, v0, v1

    return-object v0
.end method
