.class final Lcom/vino/car3dwall/SnowBudget;
.super Ljava/lang/Object;
.source "SnowBudget.java"


# static fields
.field static final BATCH:I = 0x3


# instance fields
.field private final counts:[I

.field private fallbacks:I

.field private frames:I

.field private frostMaxUs:J

.field private gapMax:I

.field private gaps:I

.field private final intervals:[I

.field private lastMode:I

.field private lastPresentation:J

.field private final maxGap:[I

.field private over150:I

.field private over67:I

.field private particleMaxUs:J

.field private pendingSince:J

.field private prepaints:I

.field private sceneMaxUs:J

.field private swapMaxMs:J

.field private window:J


# direct methods
.method constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    .line 7
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->lastPresentation:J

    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->window:J

    const/16 v0, 0x1f5

    .line 8
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/vino/car3dwall/SnowBudget;->intervals:[I

    const/4 v0, -0x1

    .line 11
    iput v0, p0, Lcom/vino/car3dwall/SnowBudget;->lastMode:I

    const/4 v0, 0x3

    .line 12
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/vino/car3dwall/SnowBudget;->counts:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/vino/car3dwall/SnowBudget;->maxGap:[I

    return-void
.end method

.method private clear()V
    .locals 4

    .line 47
    iget-object v0, p0, Lcom/vino/car3dwall/SnowBudget;->intervals:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 48
    iput v1, p0, Lcom/vino/car3dwall/SnowBudget;->fallbacks:I

    iput v1, p0, Lcom/vino/car3dwall/SnowBudget;->prepaints:I

    iput v1, p0, Lcom/vino/car3dwall/SnowBudget;->over150:I

    iput v1, p0, Lcom/vino/car3dwall/SnowBudget;->over67:I

    iput v1, p0, Lcom/vino/car3dwall/SnowBudget;->gapMax:I

    iput v1, p0, Lcom/vino/car3dwall/SnowBudget;->gaps:I

    iput v1, p0, Lcom/vino/car3dwall/SnowBudget;->frames:I

    const-wide/16 v2, 0x0

    .line 49
    iput-wide v2, p0, Lcom/vino/car3dwall/SnowBudget;->swapMaxMs:J

    iput-wide v2, p0, Lcom/vino/car3dwall/SnowBudget;->frostMaxUs:J

    iput-wide v2, p0, Lcom/vino/car3dwall/SnowBudget;->sceneMaxUs:J

    iput-wide v2, p0, Lcom/vino/car3dwall/SnowBudget;->particleMaxUs:J

    .line 50
    iget-object v0, p0, Lcom/vino/car3dwall/SnowBudget;->counts:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 51
    iget-object v0, p0, Lcom/vino/car3dwall/SnowBudget;->maxGap:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    return-void
.end method

.method static reuseWind(FFI)Z
    .locals 1

    const/4 v0, 0x1

    and-int/2addr p2, v0

    if-eqz p2, :cond_0

    const/high16 p2, 0x41200000    # 10.0f

    cmpl-float p0, p0, p2

    if-ltz p0, :cond_0

    const p0, 0x3ccccccd    # 0.025f

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method inline(JIIZ)Z
    .locals 5

    const-wide/16 v0, -0x1

    const/4 v2, 0x1

    if-nez p5, :cond_3

    if-lt p3, p4, :cond_0

    goto :goto_0

    .line 21
    :cond_0
    iget-wide p3, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    const-wide/16 v3, 0x0

    cmp-long p3, p3, v3

    if-gez p3, :cond_1

    iput-wide p1, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    .line 22
    :cond_1
    iget-wide p3, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    sub-long/2addr p1, p3

    const-wide/16 p3, 0x4e2

    cmp-long p1, p1, p3

    if-gez p1, :cond_2

    const/4 p1, 0x0

    return p1

    .line 23
    :cond_2
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    .line 24
    iget p1, p0, Lcom/vino/car3dwall/SnowBudget;->fallbacks:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/vino/car3dwall/SnowBudget;->fallbacks:I

    return v2

    .line 18
    :cond_3
    :goto_0
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    return v2
.end method

.method interrupt()V
    .locals 2

    const-wide/16 v0, -0x1

    .line 39
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->lastPresentation:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/vino/car3dwall/SnowBudget;->lastMode:I

    return-void
.end method

.method prepared()V
    .locals 2

    const-wide/16 v0, -0x1

    .line 30
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    iget v0, p0, Lcom/vino/car3dwall/SnowBudget;->prepaints:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/vino/car3dwall/SnowBudget;->prepaints:I

    return-void
.end method

.method ready(II)Z
    .locals 1

    if-le p2, p1, :cond_1

    sub-int p1, p2, p1

    const/4 v0, 0x3

    if-ge p1, v0, :cond_0

    const/16 p1, 0xff

    if-ne p2, p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method record(JJZJJJI)Ljava/lang/String;
    .locals 15

    move-object v0, p0

    move-wide/from16 v1, p1

    move/from16 v3, p12

    .line 56
    iget-wide v4, v0, Lcom/vino/car3dwall/SnowBudget;->window:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    iput-wide v1, v0, Lcom/vino/car3dwall/SnowBudget;->window:J

    .line 57
    :cond_0
    iget-wide v4, v0, Lcom/vino/car3dwall/SnowBudget;->sceneMaxUs:J

    move-wide/from16 v8, p8

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/vino/car3dwall/SnowBudget;->sceneMaxUs:J

    .line 58
    iget-wide v4, v0, Lcom/vino/car3dwall/SnowBudget;->frostMaxUs:J

    move-wide/from16 v8, p10

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/vino/car3dwall/SnowBudget;->frostMaxUs:J

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v8, 0x1

    if-ne v3, v5, :cond_1

    move v9, v4

    goto :goto_0

    :cond_1
    if-ne v3, v8, :cond_2

    move v9, v8

    goto :goto_0

    :cond_2
    move v9, v5

    .line 63
    :goto_0
    iget v10, v0, Lcom/vino/car3dwall/SnowBudget;->lastMode:I

    if-eq v10, v3, :cond_3

    invoke-virtual {p0}, Lcom/vino/car3dwall/SnowBudget;->interrupt()V

    .line 64
    :cond_3
    iget-wide v10, v0, Lcom/vino/car3dwall/SnowBudget;->swapMaxMs:J

    move-wide/from16 v12, p3

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    iput-wide v10, v0, Lcom/vino/car3dwall/SnowBudget;->swapMaxMs:J

    const/16 v10, 0x1f4

    if-eqz p5, :cond_6

    .line 66
    iget v11, v0, Lcom/vino/car3dwall/SnowBudget;->frames:I

    add-int/2addr v11, v8

    iput v11, v0, Lcom/vino/car3dwall/SnowBudget;->frames:I

    iget-object v11, v0, Lcom/vino/car3dwall/SnowBudget;->counts:[I

    aget v12, v11, v9

    add-int/2addr v12, v8

    aput v12, v11, v9

    .line 67
    iget-wide v11, v0, Lcom/vino/car3dwall/SnowBudget;->particleMaxUs:J

    move-wide/from16 v13, p6

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    iput-wide v11, v0, Lcom/vino/car3dwall/SnowBudget;->particleMaxUs:J

    .line 68
    iget-wide v11, v0, Lcom/vino/car3dwall/SnowBudget;->lastPresentation:J

    cmp-long v13, v11, v6

    if-ltz v13, :cond_5

    sub-long v11, v1, v11

    .line 69
    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    const-wide/32 v11, 0x7fffffff

    invoke-static {v11, v12, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    .line 70
    iget-object v7, v0, Lcom/vino/car3dwall/SnowBudget;->intervals:[I

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v11

    aget v12, v7, v11

    add-int/2addr v12, v8

    aput v12, v7, v11

    .line 71
    iget v7, v0, Lcom/vino/car3dwall/SnowBudget;->gaps:I

    add-int/2addr v7, v8

    iput v7, v0, Lcom/vino/car3dwall/SnowBudget;->gaps:I

    .line 72
    iget v7, v0, Lcom/vino/car3dwall/SnowBudget;->gapMax:I

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v0, Lcom/vino/car3dwall/SnowBudget;->gapMax:I

    .line 73
    iget-object v7, v0, Lcom/vino/car3dwall/SnowBudget;->maxGap:[I

    aget v11, v7, v9

    invoke-static {v11, v6}, Ljava/lang/Math;->max(II)I

    move-result v11

    aput v11, v7, v9

    const/16 v7, 0x43

    if-le v6, v7, :cond_4

    .line 74
    iget v7, v0, Lcom/vino/car3dwall/SnowBudget;->over67:I

    add-int/2addr v7, v8

    iput v7, v0, Lcom/vino/car3dwall/SnowBudget;->over67:I

    :cond_4
    const/16 v7, 0x96

    if-le v6, v7, :cond_5

    .line 75
    iget v6, v0, Lcom/vino/car3dwall/SnowBudget;->over150:I

    add-int/2addr v6, v8

    iput v6, v0, Lcom/vino/car3dwall/SnowBudget;->over150:I

    .line 77
    :cond_5
    iput-wide v1, v0, Lcom/vino/car3dwall/SnowBudget;->lastPresentation:J

    iput v3, v0, Lcom/vino/car3dwall/SnowBudget;->lastMode:I

    .line 79
    :cond_6
    iget-wide v6, v0, Lcom/vino/car3dwall/SnowBudget;->window:J

    sub-long v6, v1, v6

    const-wide/16 v11, 0x1388

    cmp-long v3, v6, v11

    if-gez v3, :cond_7

    const/4 v1, 0x0

    return-object v1

    .line 80
    :cond_7
    iget v3, v0, Lcom/vino/car3dwall/SnowBudget;->gaps:I

    mul-int/lit8 v3, v3, 0x5f

    add-int/lit8 v3, v3, 0x63

    div-int/lit8 v3, v3, 0x64

    move v6, v4

    :goto_1
    if-ge v6, v10, :cond_8

    .line 81
    iget-object v7, v0, Lcom/vino/car3dwall/SnowBudget;->intervals:[I

    aget v7, v7, v6

    sub-int/2addr v3, v7

    if-lez v3, :cond_8

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 82
    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "snow_stats ms="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v11, v0, Lcom/vino/car3dwall/SnowBudget;->window:J

    sub-long v11, v1, v11

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " updates="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, Lcom/vino/car3dwall/SnowBudget;->frames:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " intervals="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, Lcom/vino/car3dwall/SnowBudget;->gaps:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " gap_p95_ms="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget v7, v0, Lcom/vino/car3dwall/SnowBudget;->gaps:I

    if-nez v7, :cond_9

    const-string v6, "NA"

    goto :goto_2

    :cond_9
    if-ne v6, v10, :cond_a

    const-string v6, "500+"

    goto :goto_2

    :cond_a
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    :goto_2
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " gap_max_ms="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/vino/car3dwall/SnowBudget;->gapMax:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " gt67="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/vino/car3dwall/SnowBudget;->over67:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " gt150="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/vino/car3dwall/SnowBudget;->over150:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " particle_submit_max_us="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v0, Lcom/vino/car3dwall/SnowBudget;->particleMaxUs:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " scene_submit_max_us="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v0, Lcom/vino/car3dwall/SnowBudget;->sceneMaxUs:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " frost_only_submit_max_us="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v0, Lcom/vino/car3dwall/SnowBudget;->frostMaxUs:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " idle_n="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/vino/car3dwall/SnowBudget;->counts:[I

    aget v6, v6, v4

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " idle_gap_max_ms="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/vino/car3dwall/SnowBudget;->maxGap:[I

    aget v4, v6, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " motion_n="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/vino/car3dwall/SnowBudget;->counts:[I

    aget v4, v4, v8

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " motion_gap_max_ms="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/vino/car3dwall/SnowBudget;->maxGap:[I

    aget v4, v4, v8

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " other_n="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/vino/car3dwall/SnowBudget;->counts:[I

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " other_gap_max_ms="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/vino/car3dwall/SnowBudget;->maxGap:[I

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " swap_max_ms="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v0, Lcom/vino/car3dwall/SnowBudget;->swapMaxMs:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " prepaint="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/vino/car3dwall/SnowBudget;->prepaints:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " fallback="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/vino/car3dwall/SnowBudget;->fallbacks:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 89
    iput-wide v1, v0, Lcom/vino/car3dwall/SnowBudget;->window:J

    .line 90
    invoke-direct {p0}, Lcom/vino/car3dwall/SnowBudget;->clear()V

    return-object v3
.end method

.method reset()V
    .locals 2

    const-wide/16 v0, -0x1

    .line 42
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->pendingSince:J

    .line 43
    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->window:J

    iput-wide v0, p0, Lcom/vino/car3dwall/SnowBudget;->lastPresentation:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/vino/car3dwall/SnowBudget;->lastMode:I

    .line 44
    invoke-direct {p0}, Lcom/vino/car3dwall/SnowBudget;->clear()V

    return-void
.end method
