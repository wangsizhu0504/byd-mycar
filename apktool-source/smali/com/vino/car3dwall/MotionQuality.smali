.class final Lcom/vino/car3dwall/MotionQuality;
.super Ljava/lang/Object;
.source "MotionQuality.java"


# static fields
.field private static final BALANCED_DEEP_SCALE:D = 0.69

.field private static final BALANCED_IDLE_PIXELS:D = 1600000.0

.field private static final BALANCED_LOW_SCALE:D = 0.61

.field private static final BALANCED_MOVE_SCALE:D = 0.84

.field private static final HD_PIXELS:D = 4194304.0

.field private static final PANEL_LOW_PIXELS:D = 1000000.0

.field private static final PANEL_PIXELS:D = 1300000.0


# instance fields
.field private fast:I

.field hd:Z

.field private final heights:[I

.field private level:I

.field private moving:Z

.field private panel:Z

.field private final panelH:[I

.field private final panelW:[I

.field private slow:I

.field private final widths:[I


# direct methods
.method constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 25
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/vino/car3dwall/MotionQuality;->widths:[I

    .line 26
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->heights:[I

    const/4 v0, 0x2

    .line 27
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/vino/car3dwall/MotionQuality;->panelW:[I

    .line 28
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->panelH:[I

    return-void
.end method

.method private size(IIID)V
    .locals 4

    .line 73
    iget-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->widths:[I

    int-to-double v1, p2

    mul-double/2addr v1, p4

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int p2, v1

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    aput p2, v0, p1

    .line 74
    iget-object p2, p0, Lcom/vino/car3dwall/MotionQuality;->heights:[I

    int-to-double v2, p3

    mul-double/2addr v2, p4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide p3

    long-to-int p3, p3

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    aput p3, p2, p1

    return-void
.end method


# virtual methods
.method begin(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 112
    invoke-virtual {p0, p1, v0}, Lcom/vino/car3dwall/MotionQuality;->begin(ZZ)V

    return-void
.end method

.method begin(ZZ)V
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move p1, v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 117
    :goto_1
    iput-boolean p1, p0, Lcom/vino/car3dwall/MotionQuality;->moving:Z

    if-eqz p1, :cond_2

    .line 118
    iget-boolean p1, p0, Lcom/vino/car3dwall/MotionQuality;->panel:Z

    if-eq p1, p2, :cond_3

    .line 119
    :cond_2
    iput v0, p0, Lcom/vino/car3dwall/MotionQuality;->fast:I

    .line 120
    iput v0, p0, Lcom/vino/car3dwall/MotionQuality;->slow:I

    .line 121
    iput v0, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    .line 123
    :cond_3
    iput-boolean p2, p0, Lcom/vino/car3dwall/MotionQuality;->panel:Z

    return-void
.end method

.method compact(Z)Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->moving:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->panel:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    if-nez v0, :cond_1

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method configure(IIIIZ)V
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p5

    .line 40
    iput-boolean v1, v0, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    move/from16 v2, p1

    int-to-double v6, v2

    move/from16 v3, p2

    int-to-double v8, v3

    move/from16 v4, p3

    int-to-double v4, v4

    div-double/2addr v4, v6

    move/from16 v10, p4

    int-to-double v10, v10

    div-double/2addr v10, v8

    .line 43
    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    mul-double v12, v6, v8

    const-wide v4, 0x41386a0000000000L    # 1600000.0

    div-double/2addr v4, v12

    .line 44
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    .line 45
    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    const/16 p3, 0x2

    if-eqz v1, :cond_0

    const-wide/high16 v16, 0x4150000000000000L    # 4194304.0

    div-double v16, v16, v12

    const/16 v18, 0x0

    .line 47
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    const-wide/high16 v1, 0x3ff8000000000000L    # 1.5

    invoke-static {v1, v2, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    mul-double v10, v6, v1

    double-to-int v10, v10

    const/4 v11, 0x1

    .line 48
    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    mul-double/2addr v1, v8

    double-to-int v1, v1

    .line 49
    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 50
    iget-object v2, v0, Lcom/vino/car3dwall/MotionQuality;->widths:[I

    aput v10, v2, v11

    .line 51
    aput v10, v2, v18

    .line 52
    iget-object v2, v0, Lcom/vino/car3dwall/MotionQuality;->heights:[I

    aput v1, v2, v11

    .line 53
    aput v1, v2, v18

    const/4 v1, 0x2

    move/from16 v2, p1

    .line 54
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/MotionQuality;->size(IIID)V

    .line 55
    iget-object v1, v0, Lcom/vino/car3dwall/MotionQuality;->widths:[I

    aget v2, v1, p3

    aget v3, v1, v18

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aput v2, v1, p3

    .line 56
    iget-object v1, v0, Lcom/vino/car3dwall/MotionQuality;->heights:[I

    aget v2, v1, p3

    aget v3, v1, v18

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    aput v2, v1, p3

    goto :goto_0

    :cond_0
    const/16 v18, 0x0

    const/4 v1, 0x0

    move/from16 v2, p1

    move/from16 v3, p2

    .line 58
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/MotionQuality;->size(IIID)V

    move-wide v14, v4

    const-wide v0, 0x3feae147ae147ae1L    # 0.84

    mul-double v4, v14, v0

    .line 59
    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    const/4 v1, 0x1

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/MotionQuality;->size(IIID)V

    const-wide v0, 0x3fe6147ae147ae14L    # 0.69

    mul-double v4, v14, v0

    .line 60
    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    const/4 v1, 0x2

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/MotionQuality;->size(IIID)V

    const-wide v0, 0x3fe3851eb851eb85L    # 0.61

    mul-double v4, v14, v0

    .line 61
    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    const/4 v1, 0x3

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/MotionQuality;->size(IIID)V

    :goto_0
    const-wide v1, 0x4133d62000000000L    # 1300000.0

    div-double/2addr v1, v12

    .line 63
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    const-wide v3, 0x3feb333333333333L    # 0.85

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    move/from16 v4, p3

    move/from16 v3, v18

    :goto_1
    if-ge v3, v4, :cond_2

    if-nez v3, :cond_1

    move-wide v10, v1

    goto :goto_2

    :cond_1
    const-wide v10, 0x412e848000000000L    # 1000000.0

    div-double/2addr v10, v12

    .line 65
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    .line 66
    :goto_2
    iget-object v5, v0, Lcom/vino/car3dwall/MotionQuality;->panelW:[I

    iget-object v14, v0, Lcom/vino/car3dwall/MotionQuality;->widths:[I

    aget v14, v14, v18

    mul-double v15, v6, v10

    move-object/from16 v17, v5

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v14, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    aput v4, v17, v3

    .line 67
    iget-object v4, v0, Lcom/vino/car3dwall/MotionQuality;->panelH:[I

    iget-object v14, v0, Lcom/vino/car3dwall/MotionQuality;->heights:[I

    aget v14, v14, v18

    mul-double/2addr v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    long-to-int v10, v10

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v14, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    aput v10, v4, v3

    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x2

    goto :goto_1

    :cond_2
    move/from16 v3, v18

    .line 69
    invoke-virtual {v0, v3}, Lcom/vino/car3dwall/MotionQuality;->begin(Z)V

    return-void
.end method

.method height()I
    .locals 2

    .line 93
    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->panel:Z

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->panelH:[I

    iget v1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    aget v0, v0, v1

    return v0

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->heights:[I

    iget-boolean v1, p0, Lcom/vino/car3dwall/MotionQuality;->moving:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    aget v0, v0, v1

    return v0
.end method

.method level()I
    .locals 1

    .line 100
    iget v0, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    return v0
.end method

.method maxHeight()I
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->heights:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method maxWidth()I
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->widths:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method presented(J)I
    .locals 5

    .line 127
    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->moving:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-wide/16 v2, 0x22

    cmp-long v0, p1, v2

    const/4 v2, 0x1

    if-lez v0, :cond_3

    .line 131
    iput v1, p0, Lcom/vino/car3dwall/MotionQuality;->fast:I

    .line 132
    iget p1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    iget-boolean p2, p0, Lcom/vino/car3dwall/MotionQuality;->panel:Z

    if-nez p2, :cond_2

    iget-boolean p2, p0, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x2

    goto :goto_1

    :cond_2
    :goto_0
    move p2, v2

    :goto_1
    if-ge p1, p2, :cond_5

    .line 133
    iget p2, p0, Lcom/vino/car3dwall/MotionQuality;->slow:I

    add-int/2addr p2, v2

    iput p2, p0, Lcom/vino/car3dwall/MotionQuality;->slow:I

    const/4 v0, 0x3

    if-lt p2, v0, :cond_5

    add-int/2addr p1, v2

    .line 135
    iput p1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    .line 136
    iput v1, p0, Lcom/vino/car3dwall/MotionQuality;->slow:I

    return v2

    :cond_3
    const-wide/16 v3, 0x16

    cmp-long p1, p1, v3

    if-gtz p1, :cond_4

    .line 141
    iput v1, p0, Lcom/vino/car3dwall/MotionQuality;->slow:I

    .line 142
    iget p1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    if-lez p1, :cond_5

    .line 143
    iget p2, p0, Lcom/vino/car3dwall/MotionQuality;->fast:I

    add-int/2addr p2, v2

    iput p2, p0, Lcom/vino/car3dwall/MotionQuality;->fast:I

    const/16 v0, 0x12

    if-lt p2, v0, :cond_5

    sub-int/2addr p1, v2

    .line 145
    iput p1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    .line 146
    iput v1, p0, Lcom/vino/car3dwall/MotionQuality;->fast:I

    const/4 p1, -0x1

    return p1

    .line 151
    :cond_4
    iput v1, p0, Lcom/vino/car3dwall/MotionQuality;->fast:I

    .line 152
    iput v1, p0, Lcom/vino/car3dwall/MotionQuality;->slow:I

    :cond_5
    return v1
.end method

.method samples()I
    .locals 1

    .line 108
    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->moving:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->panel:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x7

    return v0

    :cond_1
    :goto_0
    const/16 v0, 0xe

    return v0
.end method

.method width()I
    .locals 2

    .line 86
    iget-boolean v0, p0, Lcom/vino/car3dwall/MotionQuality;->panel:Z

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->panelW:[I

    iget v1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    aget v0, v0, v1

    return v0

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/MotionQuality;->widths:[I

    iget-boolean v1, p0, Lcom/vino/car3dwall/MotionQuality;->moving:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/vino/car3dwall/MotionQuality;->level:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    aget v0, v0, v1

    return v0
.end method
