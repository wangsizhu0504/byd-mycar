.class final Lcom/vino/car3dwall/TyreProjection;
.super Ljava/lang/Object;
.source "TyreProjection.java"


# static fields
.field private static final WHEEL_PROJECTION_Z:F = 1.09f


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static update(Lcom/vino/car3dwall/Desk;Lcom/vino/car3dwall/VehicleProfile;Lcom/vino/car3dwall/Orbit;II)V
    .locals 11

    if-nez p0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcom/vino/car3dwall/Desk;->tyreLabelCount:I

    .line 17
    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    if-eqz v1, :cond_a

    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    if-lez p3, :cond_a

    if-gtz p4, :cond_1

    goto/16 :goto_2

    .line 20
    :cond_1
    invoke-virtual {p2}, Lcom/vino/car3dwall/Orbit;->labels()Z

    move-result v1

    .line 21
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    if-nez v1, :cond_3

    goto/16 :goto_2

    .line 25
    :cond_3
    iget-object v1, p2, Lcom/vino/car3dwall/Orbit;->vp:[F

    .line 26
    iget-object p2, p2, Lcom/vino/car3dwall/Orbit;->eye:[F

    const/4 v2, 0x2

    aget p2, p2, v2

    move v2, v0

    move v3, v2

    .line 28
    :goto_0
    iget-object v4, p1, Lcom/vino/car3dwall/VehicleProfile;->wheelList:[Lcom/vino/car3dwall/VehicleProfile$Wheel;

    array-length v4, v4

    if-ge v2, v4, :cond_9

    const/4 v4, 0x4

    if-ge v2, v4, :cond_9

    .line 29
    iget-object v5, p1, Lcom/vino/car3dwall/VehicleProfile;->wheelList:[Lcom/vino/car3dwall/VehicleProfile$Wheel;

    aget-object v5, v5, v2

    .line 30
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v6, 0x0

    mul-float v7, p2, v6

    cmpg-float v7, v7, v6

    if-gez v7, :cond_4

    goto/16 :goto_1

    .line 33
    :cond_4
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    aget v5, v1, v0

    mul-float/2addr v5, v6

    aget v4, v1, v4

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    const/16 v4, 0x8

    aget v4, v1, v4

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    const/16 v4, 0xc

    aget v4, v1, v4

    add-float/2addr v5, v4

    const/4 v4, 0x1

    .line 37
    aget v7, v1, v4

    mul-float/2addr v7, v6

    const/4 v8, 0x5

    aget v8, v1, v8

    mul-float/2addr v8, v6

    add-float/2addr v7, v8

    const/16 v8, 0x9

    aget v8, v1, v8

    mul-float/2addr v8, v6

    add-float/2addr v7, v8

    const/16 v8, 0xd

    aget v8, v1, v8

    add-float/2addr v7, v8

    const/4 v8, 0x3

    .line 38
    aget v8, v1, v8

    mul-float/2addr v8, v6

    const/4 v9, 0x7

    aget v9, v1, v9

    mul-float/2addr v9, v6

    add-float/2addr v8, v9

    const/16 v9, 0xb

    aget v9, v1, v9

    mul-float/2addr v9, v6

    add-float/2addr v8, v9

    const/16 v6, 0xf

    aget v6, v1, v6

    add-float/2addr v8, v6

    const v6, 0x3d4ccccd    # 0.05f

    cmpg-float v6, v8, v6

    if-gtz v6, :cond_5

    goto :goto_1

    :cond_5
    div-float/2addr v5, v8

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v5, v9

    int-to-float v10, p3

    mul-float/2addr v5, v10

    div-float/2addr v7, v8

    sub-float/2addr v6, v7

    mul-float/2addr v6, v9

    int-to-float v7, p4

    mul-float/2addr v6, v7

    .line 44
    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_1

    :cond_6
    const/high16 v8, -0x3d600000    # -80.0f

    cmpg-float v9, v5, v8

    if-ltz v9, :cond_8

    const/high16 v9, 0x42a00000    # 80.0f

    add-float/2addr v10, v9

    cmpl-float v10, v5, v10

    if-gtz v10, :cond_8

    cmpg-float v8, v6, v8

    if-ltz v8, :cond_8

    add-float/2addr v7, v9

    cmpl-float v7, v6, v7

    if-lez v7, :cond_7

    goto :goto_1

    .line 50
    :cond_7
    iget-object v7, p0, Lcom/vino/car3dwall/Desk;->tyreX:[F

    aput v5, v7, v3

    .line 51
    iget-object v5, p0, Lcom/vino/car3dwall/Desk;->tyreY:[F

    aput v6, v5, v3

    .line 52
    iget-object v5, p0, Lcom/vino/car3dwall/Desk;->tyreWheel:[I

    aput v2, v5, v3

    .line 53
    iget-object v5, p0, Lcom/vino/car3dwall/Desk;->tyreVisible:[Z

    aput-boolean v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    :cond_8
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 56
    :cond_9
    iput v3, p0, Lcom/vino/car3dwall/Desk;->tyreLabelCount:I

    :cond_a
    :goto_2
    return-void
.end method
