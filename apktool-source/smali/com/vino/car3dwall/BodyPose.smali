.class Lcom/vino/car3dwall/BodyPose;
.super Ljava/lang/Object;
.source "CarState.java"


# static fields
.field static final BRAKE_HALF_PERIOD:J = 0x7dL

.field static final TURN_HALF_PERIOD:J = 0x17cL

.field private static final duration:[I


# instance fields
.field private final begin:[J

.field blink:Z

.field brakeLit:Z

.field exposed:Z

.field final from:[F

.field final goal:[F

.field private final span:[F

.field state:Lcom/vino/car3dwall/CarState;

.field final value:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xb

    .line 92
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/vino/car3dwall/BodyPose;->duration:[I

    return-void

    :array_0
    .array-data 4
        0x35c
        0x35c
        0x35c
        0x35c
        0x47e
        0x47e
        0x47e
        0x47e
        0x4d8
        0x578
        0x280
    .end array-data
.end method

.method constructor <init>()V
    .locals 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xb

    .line 90
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/vino/car3dwall/BodyPose;->value:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/vino/car3dwall/BodyPose;->from:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    .line 91
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/vino/car3dwall/BodyPose;->begin:[J

    .line 93
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/vino/car3dwall/BodyPose;->span:[F

    .line 110
    sget-object v0, Lcom/vino/car3dwall/CarState;->OFFLINE:Lcom/vino/car3dwall/CarState;

    iput-object v0, p0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    return-void
.end method

.method private advance(IJ)V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->value:[F

    aget v0, v0, p1

    iget-object v1, p0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aget v1, v1, p1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    return-void

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->begin:[J

    aget-wide v1, v0, p1

    sub-long/2addr p2, v1

    long-to-float p2, p2

    iget-object p3, p0, Lcom/vino/car3dwall/BodyPose;->span:[F

    aget p3, p3, p1

    div-float/2addr p2, p3

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 107
    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->value:[F

    cmpl-float p3, p2, p3

    if-nez p3, :cond_1

    iget-object p2, p0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aget p2, p2, p1

    goto :goto_0

    :cond_1
    iget-object p3, p0, Lcom/vino/car3dwall/BodyPose;->from:[F

    aget p3, p3, p1

    iget-object v1, p0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aget v1, v1, p1

    sub-float/2addr v1, p3

    mul-float/2addr v1, p2

    mul-float/2addr v1, p2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr p2, v2

    const/high16 v2, 0x40400000    # 3.0f

    sub-float/2addr v2, p2

    mul-float/2addr v1, v2

    add-float p2, p3, v1

    :goto_0
    aput p2, v0, p1

    return-void
.end method

.method static durationMs(IFJ)F
    .locals 2

    const/4 v0, 0x4

    if-lt p0, v0, :cond_1

    const/16 v0, 0x8

    if-ge p0, v0, :cond_1

    const v0, 0x3df5c28f    # 0.12f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    const/high16 p0, 0x42aa0000    # 85.0f

    return p0

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_1

    const-wide/16 v0, 0xc8

    cmp-long v0, p2, v0

    if-gtz v0, :cond_1

    const v0, 0x3ecccccd    # 0.4f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_1

    const-wide/16 p0, 0x50

    .line 99
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 p2, 0x96

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-float p0, p0

    return p0

    .line 101
    :cond_1
    sget-object p2, Lcom/vino/car3dwall/BodyPose;->duration:[I

    aget p0, p2, p0

    int-to-float p0, p0

    const p2, 0x3f3ae148    # 0.73f

    mul-float/2addr p1, p2

    const p2, 0x3e8a3d71    # 0.27f

    add-float/2addr p1, p2

    mul-float/2addr p0, p1

    return p0
.end method


# virtual methods
.method daylightLit()Z
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    iget v0, v0, Lcom/vino/car3dwall/CarState;->daylight:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    iget v0, v0, Lcom/vino/car3dwall/CarState;->daylight:I

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    iget v0, v0, Lcom/vino/car3dwall/CarState;->lamps:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method markerLevel()F
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    iget v0, v0, Lcom/vino/car3dwall/CarState;->side:I

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->value:[F

    const/16 v1, 0xa

    aget v0, v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    iget v0, v0, Lcom/vino/car3dwall/CarState;->side:I

    int-to-float v0, v0

    :goto_0
    return v0
.end method

.method step(Lcom/vino/car3dwall/CarState;ZJ)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v3, p3

    .line 117
    iget-object v5, v0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    const/16 v6, 0xb

    const/16 v7, 0xa

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eq v1, v5, :cond_0

    goto :goto_1

    .line 118
    :cond_0
    iget-object v5, v0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aget v5, v5, v7

    iget v12, v1, Lcom/vino/car3dwall/CarState;->lamps:I

    if-gez v12, :cond_2

    if-eqz v2, :cond_1

    move v12, v11

    goto :goto_0

    :cond_1
    move v12, v10

    goto :goto_0

    :cond_2
    iget v12, v1, Lcom/vino/car3dwall/CarState;->lamps:I

    invoke-static {v12, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    :goto_0
    int-to-float v12, v12

    cmpl-float v5, v5, v12

    if-eqz v5, :cond_8

    :goto_1
    move v5, v10

    :goto_2
    if-ge v5, v6, :cond_7

    if-ge v5, v7, :cond_3

    .line 120
    iget-object v12, v1, Lcom/vino/car3dwall/CarState;->position:[F

    aget v12, v12, v5

    goto :goto_3

    :cond_3
    iget v12, v1, Lcom/vino/car3dwall/CarState;->lamps:I

    if-gez v12, :cond_4

    int-to-float v12, v2

    goto :goto_3

    :cond_4
    iget v12, v1, Lcom/vino/car3dwall/CarState;->lamps:I

    invoke-static {v12, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    int-to-float v12, v12

    .line 121
    :goto_3
    iget-object v13, v0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aget v13, v13, v5

    cmpl-float v13, v12, v13

    if-nez v13, :cond_5

    goto :goto_5

    .line 122
    :cond_5
    invoke-direct {v0, v5, v3, v4}, Lcom/vino/car3dwall/BodyPose;->advance(IJ)V

    .line 123
    iget-object v13, v0, Lcom/vino/car3dwall/BodyPose;->span:[F

    iget-object v14, v0, Lcom/vino/car3dwall/BodyPose;->value:[F

    aget v14, v14, v5

    sub-float v14, v12, v14

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    iget-object v15, v0, Lcom/vino/car3dwall/BodyPose;->begin:[J

    aget-wide v16, v15, v5

    cmp-long v15, v16, v8

    if-nez v15, :cond_6

    move-wide v6, v8

    goto :goto_4

    :cond_6
    sub-long v15, v3, v16

    move-wide v6, v15

    :goto_4
    invoke-static {v5, v14, v6, v7}, Lcom/vino/car3dwall/BodyPose;->durationMs(IFJ)F

    move-result v6

    aput v6, v13, v5

    .line 124
    iget-object v6, v0, Lcom/vino/car3dwall/BodyPose;->from:[F

    iget-object v7, v0, Lcom/vino/car3dwall/BodyPose;->value:[F

    aget v7, v7, v5

    aput v7, v6, v5

    iget-object v6, v0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aput v12, v6, v5

    iget-object v6, v0, Lcom/vino/car3dwall/BodyPose;->begin:[J

    aput-wide v3, v6, v5

    :goto_5
    add-int/lit8 v5, v5, 0x1

    const/16 v6, 0xb

    const/16 v7, 0xa

    goto :goto_2

    .line 126
    :cond_7
    iput-object v1, v0, Lcom/vino/car3dwall/BodyPose;->state:Lcom/vino/car3dwall/CarState;

    :cond_8
    const-wide/16 v5, 0x17c

    .line 128
    div-long v5, v3, v5

    const-wide/16 v12, 0x2

    rem-long/2addr v5, v12

    cmp-long v2, v5, v8

    if-nez v2, :cond_9

    move v2, v11

    goto :goto_6

    :cond_9
    move v2, v10

    :goto_6
    iput-boolean v2, v0, Lcom/vino/car3dwall/BodyPose;->blink:Z

    .line 129
    iget v2, v1, Lcom/vino/car3dwall/CarState;->brake:I

    if-eq v2, v11, :cond_b

    iget v1, v1, Lcom/vino/car3dwall/CarState;->brake:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_a

    const-wide/16 v1, 0x7d

    div-long v1, v3, v1

    rem-long/2addr v1, v12

    cmp-long v1, v1, v8

    if-nez v1, :cond_a

    goto :goto_7

    :cond_a
    move v1, v10

    goto :goto_8

    :cond_b
    :goto_7
    move v1, v11

    :goto_8
    iput-boolean v1, v0, Lcom/vino/car3dwall/BodyPose;->brakeLit:Z

    .line 131
    iput-boolean v10, v0, Lcom/vino/car3dwall/BodyPose;->exposed:Z

    move v1, v10

    move v2, v1

    const/16 v5, 0xb

    :goto_9
    if-ge v1, v5, :cond_f

    .line 133
    iget-object v6, v0, Lcom/vino/car3dwall/BodyPose;->value:[F

    aget v6, v6, v1

    iget-object v7, v0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aget v7, v7, v1

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_d

    .line 134
    invoke-direct {v0, v1, v3, v4}, Lcom/vino/car3dwall/BodyPose;->advance(IJ)V

    .line 135
    iget-object v6, v0, Lcom/vino/car3dwall/BodyPose;->value:[F

    aget v6, v6, v1

    iget-object v7, v0, Lcom/vino/car3dwall/BodyPose;->goal:[F

    aget v7, v7, v1

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_c

    move v6, v11

    goto :goto_a

    :cond_c
    move v6, v10

    :goto_a
    or-int/2addr v2, v6

    .line 137
    :cond_d
    iget-boolean v6, v0, Lcom/vino/car3dwall/BodyPose;->exposed:Z

    const/16 v7, 0xa

    if-ge v1, v7, :cond_e

    iget-object v8, v0, Lcom/vino/car3dwall/BodyPose;->value:[F

    aget v8, v8, v1

    const/4 v9, 0x0

    cmpl-float v8, v8, v9

    if-lez v8, :cond_e

    move v8, v11

    goto :goto_b

    :cond_e
    move v8, v10

    :goto_b
    or-int/2addr v6, v8

    iput-boolean v6, v0, Lcom/vino/car3dwall/BodyPose;->exposed:Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_f
    return v2
.end method
