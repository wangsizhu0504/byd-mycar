.class final Lcom/vino/car3dwall/Weather;
.super Ljava/lang/Object;
.source "Weather.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Weather$Flake;
    }
.end annotation


# static fields
.field private static final FALLEN_VERTICES:I = 0x15

.field private static final FAN_VERTICES:I = 0x6f


# instance fields
.field private balancedSnow:Z

.field private final clock:Lcom/vino/car3dwall/WeatherPolicy;

.field private count:I

.field private fullUpload:Z

.field private final gl:Lcom/vino/car3dwall/GL$Program;

.field private final height:Ljava/nio/ShortBuffer;

.field private final lamp:[F

.field private packed:Z

.field particleUs:J

.field private phase:I

.field private final points:Ljava/nio/FloatBuffer;

.field private final pool:[Lcom/vino/car3dwall/Weather$Flake;

.field private final rand:Ljava/util/Random;

.field private sizePx:F

.field private spin:F

.field private travel:F

.field private updatePoints:Z

.field private final vao:[I

.field private final vbo:[I

.field private vp:[F

.field private winter:Z


# direct methods
.method constructor <init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/VehicleSource;[F)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 38
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 14
    new-array v2, v0, [I

    iput-object v2, v1, Lcom/vino/car3dwall/Weather;->vao:[I

    const/4 v3, 0x2

    new-array v4, v3, [I

    iput-object v4, v1, Lcom/vino/car3dwall/Weather;->vbo:[I

    .line 15
    new-instance v5, Ljava/util/Random;

    const-wide/16 v6, 0x349

    invoke-direct {v5, v6, v7}, Ljava/util/Random;-><init>(J)V

    iput-object v5, v1, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    const/16 v5, 0x2ee0

    .line 17
    invoke-static {v5}, Lcom/vino/car3dwall/Weather;->floats(I)Ljava/nio/FloatBuffer;

    move-result-object v5

    iput-object v5, v1, Lcom/vino/car3dwall/Weather;->points:Ljava/nio/FloatBuffer;

    const/16 v5, 0x7d0

    .line 18
    new-array v6, v5, [Lcom/vino/car3dwall/Weather$Flake;

    iput-object v6, v1, Lcom/vino/car3dwall/Weather;->pool:[Lcom/vino/car3dwall/Weather$Flake;

    .line 21
    new-instance v6, Lcom/vino/car3dwall/WeatherPolicy;

    invoke-direct {v6}, Lcom/vino/car3dwall/WeatherPolicy;-><init>()V

    iput-object v6, v1, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    move-object/from16 v6, p3

    .line 39
    iput-object v6, v1, Lcom/vino/car3dwall/Weather;->lamp:[F

    .line 40
    :try_start_0
    sget-object v6, Lcom/vino/car3dwall/VehicleAsset;->HEIGHT:Lcom/vino/car3dwall/VehicleAsset;

    const/4 v7, 0x0

    move-object/from16 v8, p2

    invoke-interface {v8, v6, v7}, Lcom/vino/car3dwall/VehicleSource;->open(Lcom/vino/car3dwall/VehicleAsset;I)Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6}, Lcom/vino/car3dwall/Assets;->buffer(Ljava/io/InputStream;)Ljava/nio/ByteBuffer;

    move-result-object v6

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v6

    iput-object v6, v1, Lcom/vino/car3dwall/Weather;->height:Ljava/nio/ShortBuffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    new-instance v6, Lcom/vino/car3dwall/GL$Program;

    const-string v8, "weather"

    move-object/from16 v9, p1

    invoke-direct {v6, v9, v8, v8}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v6, v1, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    .line 43
    array-length v6, v2

    invoke-static {v6, v2, v7}, Landroid/opengl/GLES30;->glGenVertexArrays(I[II)V

    .line 44
    array-length v6, v4

    invoke-static {v6, v4, v7}, Landroid/opengl/GLES30;->glGenBuffers(I[II)V

    .line 45
    aget v6, v4, v7

    const v8, 0x8892

    invoke-static {v8, v6}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    const v6, 0xbb80

    const v9, 0x88e0

    const/4 v10, 0x0

    .line 46
    invoke-static {v8, v6, v10, v9}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    const/16 v6, 0x210

    .line 48
    invoke-static {v6}, Lcom/vino/car3dwall/Weather;->floats(I)Ljava/nio/FloatBuffer;

    move-result-object v6

    const/16 v9, 0xc

    .line 49
    invoke-static {v6, v9, v3}, Lcom/vino/car3dwall/Weather;->ginkgo(Ljava/nio/FloatBuffer;II)V

    const/4 v9, 0x6

    const/4 v11, 0x1

    .line 50
    invoke-static {v6, v9, v11}, Lcom/vino/car3dwall/Weather;->ginkgo(Ljava/nio/FloatBuffer;II)V

    .line 51
    invoke-virtual {v6}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    .line 52
    aget v9, v4, v11

    invoke-static {v8, v9}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 53
    invoke-virtual {v6}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v9

    mul-int/2addr v9, v0

    const v12, 0x88e4

    invoke-static {v8, v9, v6, v12}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    const/4 v6, 0x3

    .line 56
    aget v2, v2, v6

    invoke-static {v2}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 57
    aget v2, v4, v7

    invoke-static {v8, v2}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 58
    invoke-static {v7}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/16 v16, 0x10

    const/16 v17, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x4

    const/16 v14, 0x1406

    const/4 v15, 0x0

    .line 59
    invoke-static/range {v12 .. v17}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    move v2, v7

    :goto_0
    if-ge v2, v6, :cond_6

    .line 61
    iget-object v4, v1, Lcom/vino/car3dwall/Weather;->vao:[I

    aget v4, v4, v2

    invoke-static {v4}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 62
    iget-object v4, v1, Lcom/vino/car3dwall/Weather;->vbo:[I

    aget v4, v4, v7

    invoke-static {v8, v4}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    move v4, v7

    :goto_1
    if-ge v4, v3, :cond_3

    .line 64
    invoke-static {v4}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    if-nez v4, :cond_0

    move v13, v0

    goto :goto_2

    :cond_0
    move v13, v3

    :goto_2
    mul-int/lit8 v9, v4, 0x10

    if-ne v2, v3, :cond_1

    const/16 v12, 0x1518

    goto :goto_3

    :cond_1
    move v12, v7

    :goto_3
    add-int v17, v9, v12

    const/16 v14, 0x1406

    const/4 v15, 0x0

    const/16 v16, 0x18

    move v12, v4

    .line 65
    invoke-static/range {v12 .. v17}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    if-nez v2, :cond_2

    move v9, v7

    goto :goto_4

    :cond_2
    move v9, v11

    .line 66
    :goto_4
    invoke-static {v4, v9}, Landroid/opengl/GLES30;->glVertexAttribDivisor(II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    if-eqz v2, :cond_5

    .line 69
    iget-object v4, v1, Lcom/vino/car3dwall/Weather;->vbo:[I

    aget v4, v4, v11

    invoke-static {v8, v4}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 70
    invoke-static {v3}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    if-ne v2, v3, :cond_4

    const/16 v4, 0x6f0

    move/from16 v17, v4

    goto :goto_5

    :cond_4
    move/from16 v17, v7

    :goto_5
    const/4 v12, 0x2

    const/4 v13, 0x4

    const/16 v14, 0x1406

    const/4 v15, 0x0

    const/16 v16, 0x10

    .line 71
    invoke-static/range {v12 .. v17}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 74
    :cond_6
    invoke-static {v7}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    invoke-static {v8, v7}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    :goto_6
    if-ge v7, v5, :cond_7

    .line 75
    iget-object v0, v1, Lcom/vino/car3dwall/Weather;->pool:[Lcom/vino/car3dwall/Weather$Flake;

    new-instance v2, Lcom/vino/car3dwall/Weather$Flake;

    invoke-direct {v2, v10}, Lcom/vino/car3dwall/Weather$Flake;-><init>(Lcom/vino/car3dwall/Weather$1;)V

    aput-object v2, v0, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_7
    return-void

    :catch_0
    move-exception v0

    .line 41
    new-instance v2, Lcom/vino/car3dwall/VehicleLoadException;

    invoke-direct {v2, v0}, Lcom/vino/car3dwall/VehicleLoadException;-><init>(Ljava/lang/Exception;)V

    throw v2
.end method

.method private centered(F)F
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    mul-float/2addr v0, p1

    return v0
.end method

.method private fall(Lcom/vino/car3dwall/Weather$Flake;FZ)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 240
    iget v3, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-direct {v0, v3, v4}, Lcom/vino/car3dwall/Weather;->surface(FF)F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    if-eqz p3, :cond_1

    .line 241
    iget v6, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    const v7, -0x4099999a    # -0.9f

    cmpg-float v6, v6, v7

    if-ltz v6, :cond_0

    iget v6, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3f23d70a    # 0.64f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_1

    iget v6, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v4

    if-gez v6, :cond_1

    :cond_0
    move v3, v5

    .line 242
    :cond_1
    iget-boolean v6, v1, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    const v7, 0x3de147ae    # 0.11f

    const/high16 v8, 0x40b00000    # 5.5f

    const/4 v9, 0x0

    if-eqz v6, :cond_5

    .line 243
    iget v6, v1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    add-float/2addr v6, v2

    iput v6, v1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    .line 244
    iget v6, v1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    const/high16 v10, 0x41d80000    # 27.0f

    cmpl-float v6, v6, v10

    if-lez v6, :cond_2

    invoke-direct {v0, v1, v9}, Lcom/vino/car3dwall/Weather;->spawn(Lcom/vino/car3dwall/Weather$Flake;Z)V

    return-void

    .line 245
    :cond_2
    iget v6, v0, Lcom/vino/car3dwall/Weather;->spin:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    iget v10, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    float-to-double v10, v10

    iget v12, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    float-to-double v12, v12

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v10, v10

    const v11, 0x3ee147ae    # 0.44f

    mul-float/2addr v10, v11

    const v11, 0x3f0f5c29    # 0.56f

    add-float/2addr v10, v11

    mul-float/2addr v6, v10

    .line 246
    iget v10, v1, Lcom/vino/car3dwall/Weather$Flake;->strain:F

    const/high16 v11, 0x42280000    # 42.0f

    sub-float/2addr v6, v11

    iget v11, v1, Lcom/vino/car3dwall/Weather$Flake;->seed:F

    const/high16 v12, 0x43070000    # 135.0f

    mul-float/2addr v11, v12

    sub-float/2addr v6, v11

    mul-float/2addr v6, v2

    add-float/2addr v10, v6

    invoke-static {v5, v10}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v1, Lcom/vino/car3dwall/Weather$Flake;->strain:F

    cmpl-float v6, v3, v5

    if-eqz v6, :cond_4

    .line 247
    iget v6, v1, Lcom/vino/car3dwall/Weather$Flake;->strain:F

    iget v10, v1, Lcom/vino/car3dwall/Weather$Flake;->seed:F

    const/high16 v11, 0x41500000    # 13.0f

    mul-float/2addr v10, v11

    const/high16 v11, 0x40a00000    # 5.0f

    add-float/2addr v10, v11

    cmpl-float v6, v6, v10

    if-lez v6, :cond_3

    goto :goto_0

    :cond_3
    return-void

    .line 248
    :cond_4
    :goto_0
    iput-boolean v9, v1, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    .line 249
    iget v6, v0, Lcom/vino/car3dwall/Weather;->spin:F

    const v10, 0x3c8ef34d    # 0.01745f

    mul-float/2addr v6, v10

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/high16 v10, -0x3f500000    # -5.5f

    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 250
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v11, 0x3e75c28f    # 0.24f

    mul-float/2addr v10, v11

    .line 251
    iget v11, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    mul-float/2addr v11, v6

    const v12, 0x3ee66666    # 0.45f

    mul-float/2addr v11, v12

    iget v13, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    mul-float/2addr v13, v10

    add-float/2addr v11, v13

    iput v11, v1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    neg-float v11, v6

    .line 252
    iget v13, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    mul-float/2addr v11, v13

    mul-float/2addr v11, v12

    iget v12, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    mul-float/2addr v10, v12

    add-float/2addr v11, v10

    iput v11, v1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    .line 253
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    mul-float/2addr v6, v7

    const v10, 0x3e570a3d    # 0.21f

    add-float/2addr v6, v10

    iput v6, v1, Lcom/vino/car3dwall/Weather$Flake;->vy:F

    .line 256
    :cond_5
    iget-object v6, v0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget v6, v6, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    const v10, 0x401ccccd    # 2.45f

    mul-float/2addr v6, v10

    iget v10, v1, Lcom/vino/car3dwall/Weather$Flake;->seed:F

    const/high16 v11, 0x41a80000    # 21.0f

    mul-float/2addr v10, v11

    add-float/2addr v6, v10

    .line 257
    iget v10, v0, Lcom/vino/car3dwall/Weather;->spin:F

    const v11, 0x3aabb44e    # 0.00131f

    mul-float/2addr v10, v11

    neg-float v11, v2

    .line 258
    iget v12, v1, Lcom/vino/car3dwall/Weather$Flake;->strain:F

    cmpl-float v12, v12, v5

    if-lez v12, :cond_6

    const v12, 0x3fb9999a    # 1.45f

    goto :goto_1

    :cond_6
    const v12, 0x404ccccd    # 3.2f

    :goto_1
    mul-float/2addr v12, v11

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    double-to-float v12, v12

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v12, v13, v12

    .line 259
    iget-object v14, v0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget v14, v14, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    const v15, 0x3f333333    # 0.7f

    mul-float/2addr v14, v15

    iget v15, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    add-float/2addr v14, v15

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    const v15, 0x3e19999a    # 0.15f

    mul-float/2addr v14, v15

    const v15, 0x3e428f5c    # 0.19f

    add-float/2addr v14, v15

    .line 260
    iget v15, v1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, v4

    add-float/2addr v14, v8

    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    mul-float/2addr v4, v10

    add-float/2addr v14, v4

    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    sub-float/2addr v14, v4

    mul-float/2addr v14, v12

    add-float/2addr v15, v14

    iput v15, v1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    .line 261
    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    const v8, 0x3f9851ec    # 1.19f

    mul-float/2addr v8, v6

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    const v9, 0x3eb851ec    # 0.36f

    mul-float/2addr v8, v9

    iget v9, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    mul-float/2addr v9, v10

    sub-float/2addr v8, v9

    iget v9, v1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v12

    add-float/2addr v4, v8

    iput v4, v1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    .line 262
    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->vy:F

    iget v8, v1, Lcom/vino/car3dwall/Weather$Flake;->size:F

    const/high16 v9, 0x40600000    # 3.5f

    mul-float/2addr v8, v9

    const v9, -0x416b851f    # -0.29f

    sub-float/2addr v9, v8

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v8, v6

    float-to-double v14, v8

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v8, v14

    const v10, 0x3e2e147b    # 0.17f

    mul-float/2addr v8, v10

    sub-float/2addr v9, v8

    iget v8, v1, Lcom/vino/car3dwall/Weather$Flake;->vy:F

    sub-float/2addr v9, v8

    const v8, 0x40b66666    # 5.7f

    mul-float/2addr v11, v8

    float-to-double v10, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    double-to-float v8, v10

    sub-float/2addr v13, v8

    mul-float/2addr v9, v13

    add-float/2addr v4, v9

    iput v4, v1, Lcom/vino/car3dwall/Weather$Flake;->vy:F

    .line 263
    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v8, v1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    mul-float/2addr v8, v2

    add-float/2addr v4, v8

    iput v4, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    iget v8, v1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    mul-float/2addr v8, v2

    add-float/2addr v4, v8

    iput v4, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    iget v8, v1, Lcom/vino/car3dwall/Weather$Flake;->vy:F

    mul-float/2addr v8, v2

    add-float/2addr v4, v8

    iput v4, v1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    .line 264
    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->angle:F

    iget v8, v1, Lcom/vino/car3dwall/Weather$Flake;->strain:F

    cmpl-float v8, v8, v5

    if-lez v8, :cond_7

    const/high16 v8, 0x40b00000    # 5.5f

    goto :goto_2

    :cond_7
    const v8, 0x3fe66666    # 1.8f

    :goto_2
    mul-float/2addr v2, v8

    const v8, 0x3ebd70a4    # 0.37f

    mul-float/2addr v6, v8

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v6, v8

    mul-float/2addr v2, v6

    add-float/2addr v4, v2

    iput v4, v1, Lcom/vino/car3dwall/Weather$Flake;->angle:F

    .line 265
    iget v2, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v4, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-direct {v0, v2, v4}, Lcom/vino/car3dwall/Weather;->surface(FF)F

    move-result v2

    cmpl-float v3, v3, v5

    const/4 v4, 0x1

    if-lez v3, :cond_8

    const v3, 0x3f19999a    # 0.6f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_8

    .line 266
    iget v3, v1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    const v6, 0x3c8b4396    # 0.017f

    add-float/2addr v6, v2

    cmpg-float v3, v3, v6

    if-gtz v3, :cond_8

    iget v3, v1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    const v6, 0x3db851ec    # 0.09f

    sub-float v6, v2, v6

    cmpl-float v3, v3, v6

    if-ltz v3, :cond_8

    iget v3, v1, Lcom/vino/car3dwall/Weather$Flake;->strain:F

    cmpl-float v3, v3, v5

    if-nez v3, :cond_8

    iget v3, v1, Lcom/vino/car3dwall/Weather$Flake;->vy:F

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_8

    const v3, 0x3c1374bc    # 0.009f

    add-float/2addr v2, v3

    .line 267
    iput v2, v1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    iput v5, v1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    iput-boolean v4, v1, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    .line 269
    :cond_8
    iget v2, v1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    const v3, 0x3c75c28f    # 0.015f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_9

    iget v2, v1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_9

    iget v2, v1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_b

    :cond_9
    iget-object v2, v0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    cmpg-float v2, v2, v7

    if-gez v2, :cond_a

    move v9, v4

    goto :goto_3

    :cond_a
    const/4 v9, 0x0

    :goto_3
    invoke-direct {v0, v1, v9}, Lcom/vino/car3dwall/Weather;->spawn(Lcom/vino/car3dwall/Weather$Flake;Z)V

    :cond_b
    return-void
.end method

.method private static floats(I)Ljava/nio/FloatBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    .line 35
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p0

    return-object p0
.end method

.method private static ginkgo(Ljava/nio/FloatBuffer;II)V
    .locals 5

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    if-gt v1, p2, :cond_2

    move v2, v0

    :goto_1
    if-gt v2, p1, :cond_1

    add-int/lit8 v3, v2, -0x1

    .line 81
    invoke-static {p0, v3, v1, p1, p2}, Lcom/vino/car3dwall/Weather;->vertex(Ljava/nio/FloatBuffer;IIII)V

    add-int/lit8 v4, v1, -0x1

    .line 82
    invoke-static {p0, v3, v4, p1, p2}, Lcom/vino/car3dwall/Weather;->vertex(Ljava/nio/FloatBuffer;IIII)V

    .line 83
    invoke-static {p0, v2, v1, p1, p2}, Lcom/vino/car3dwall/Weather;->vertex(Ljava/nio/FloatBuffer;IIII)V

    if-le v1, v0, :cond_0

    .line 85
    invoke-static {p0, v2, v1, p1, p2}, Lcom/vino/car3dwall/Weather;->vertex(Ljava/nio/FloatBuffer;IIII)V

    .line 86
    invoke-static {p0, v3, v4, p1, p2}, Lcom/vino/car3dwall/Weather;->vertex(Ljava/nio/FloatBuffer;IIII)V

    .line 87
    invoke-static {p0, v2, v4, p1, p2}, Lcom/vino/car3dwall/Weather;->vertex(Ljava/nio/FloatBuffer;IIII)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const p1, -0x43bb645a    # -0.012f

    .line 91
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    const v0, -0x4147ae14    # -0.36f

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    const p1, 0x3c449ba6    # 0.012f

    .line 92
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    const p1, 0x3d75c28f    # 0.06f

    .line 93
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p0

    const p1, 0x3ca3d70a    # 0.02f

    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p0

    const p1, -0x40c7ae14    # -0.72f

    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p0

    const p1, 0x3ef5c28f    # 0.48f

    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    return-void
.end method

.method private move(Lcom/vino/car3dwall/BodyMotion;)V
    .locals 18

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    .line 273
    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget v10, v0, Lcom/vino/car3dwall/WeatherPolicy;->dt:F

    .line 274
    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget v0, v0, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    const v1, 0x3f1c28f6    # 0.61f

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3db851ec    # 0.09f

    mul-float/2addr v0, v1

    const v1, 0x3de147ae    # 0.11f

    add-float v11, v0, v1

    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget v0, v0, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3d8f5c29    # 0.07f

    mul-float v12, v0, v1

    .line 275
    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->points:Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 276
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->balancedSnow:Z

    iput-boolean v0, v8, Lcom/vino/car3dwall/Weather;->packed:Z

    .line 277
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    const/4 v13, 0x1

    if-eqz v0, :cond_0

    iget v0, v8, Lcom/vino/car3dwall/Weather;->phase:I

    xor-int/2addr v0, v13

    iput v0, v8, Lcom/vino/car3dwall/Weather;->phase:I

    .line 280
    :cond_0
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->winter:Z

    if-nez v0, :cond_2

    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->fullUpload:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0xe1

    goto :goto_1

    :cond_2
    :goto_0
    iget v0, v8, Lcom/vino/car3dwall/Weather;->count:I

    :goto_1
    move v14, v0

    const/4 v15, 0x0

    move v7, v15

    :goto_2
    if-ge v7, v14, :cond_b

    .line 282
    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->pool:[Lcom/vino/car3dwall/Weather$Flake;

    aget-object v6, v0, v7

    .line 283
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->winter:Z

    if-eqz v0, :cond_4

    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    if-eqz v0, :cond_4

    .line 284
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->packed:Z

    if-eqz v0, :cond_3

    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->vp:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    iget v1, v6, Lcom/vino/car3dwall/Weather$Flake;->x:F

    mul-float/2addr v0, v1

    iget-object v1, v8, Lcom/vino/car3dwall/Weather;->vp:[F

    const/4 v2, 0x7

    aget v1, v1, v2

    iget v2, v6, Lcom/vino/car3dwall/Weather$Flake;->y:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget-object v1, v8, Lcom/vino/car3dwall/Weather;->vp:[F

    const/16 v2, 0xb

    aget v1, v1, v2

    iget v2, v6, Lcom/vino/car3dwall/Weather$Flake;->z:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iget-object v1, v8, Lcom/vino/car3dwall/Weather;->vp:[F

    const/16 v2, 0xf

    aget v1, v1, v2

    add-float/2addr v0, v1

    iget v1, v6, Lcom/vino/car3dwall/Weather$Flake;->size:F

    iget v2, v8, Lcom/vino/car3dwall/Weather;->phase:I

    add-int/2addr v2, v7

    invoke-static {v0, v1, v2}, Lcom/vino/car3dwall/SnowBudget;->reuseWind(FFI)Z

    move-result v0

    if-eqz v0, :cond_3

    move/from16 v16, v13

    goto :goto_3

    :cond_3
    move/from16 v16, v15

    .line 286
    :goto_3
    iget v0, v8, Lcom/vino/car3dwall/Weather;->spin:F

    const v1, 0x3c8ef34d    # 0.01745f

    mul-float v3, v0, v1

    iget-boolean v5, v9, Lcom/vino/car3dwall/BodyMotion;->exposed:Z

    move-object/from16 v0, p0

    move-object v1, v6

    move v2, v10

    move v4, v11

    move/from16 v17, v5

    move v5, v12

    move-object v13, v6

    move/from16 v6, v17

    move/from16 v17, v7

    move/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lcom/vino/car3dwall/Weather;->snow(Lcom/vino/car3dwall/Weather$Flake;FFFFZZ)V

    goto :goto_4

    :cond_4
    move-object v13, v6

    move/from16 v17, v7

    .line 287
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    if-eqz v0, :cond_5

    iget-boolean v0, v13, Lcom/vino/car3dwall/Weather$Flake;->ground:Z

    if-nez v0, :cond_5

    iget-boolean v0, v9, Lcom/vino/car3dwall/BodyMotion;->exposed:Z

    invoke-direct {v8, v13, v10, v0}, Lcom/vino/car3dwall/Weather;->fall(Lcom/vino/car3dwall/Weather$Flake;FZ)V

    .line 288
    :cond_5
    :goto_4
    iget v0, v13, Lcom/vino/car3dwall/Weather$Flake;->size:F

    .line 289
    iget-boolean v1, v8, Lcom/vino/car3dwall/Weather;->winter:Z

    if-eqz v1, :cond_7

    iget-boolean v1, v13, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_6

    iget v1, v13, Lcom/vino/car3dwall/Weather$Flake;->age:F

    mul-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v2

    goto :goto_5

    :cond_6
    const v1, 0x40c66666    # 6.2f

    iget v4, v13, Lcom/vino/car3dwall/Weather$Flake;->y:F

    sub-float/2addr v1, v4

    mul-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    :goto_5
    mul-float/2addr v0, v1

    .line 290
    :cond_7
    iget-object v1, v8, Lcom/vino/car3dwall/Weather;->points:Ljava/nio/FloatBuffer;

    iget v2, v13, Lcom/vino/car3dwall/Weather$Flake;->x:F

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    iget v2, v13, Lcom/vino/car3dwall/Weather$Flake;->y:F

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    iget v2, v13, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    .line 291
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->packed:Z

    if-nez v0, :cond_a

    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->points:Ljava/nio/FloatBuffer;

    iget v1, v13, Lcom/vino/car3dwall/Weather$Flake;->angle:F

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iget v1, v13, Lcom/vino/car3dwall/Weather$Flake;->seed:F

    iget-boolean v2, v13, Lcom/vino/car3dwall/Weather$Flake;->ground:Z

    if-eqz v2, :cond_8

    const/4 v2, 0x2

    goto :goto_6

    :cond_8
    iget-boolean v2, v13, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    if-eqz v2, :cond_9

    const/4 v2, 0x1

    goto :goto_6

    :cond_9
    move v2, v15

    :goto_6
    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    :cond_a
    add-int/lit8 v7, v17, 0x1

    const/4 v13, 0x1

    goto/16 :goto_2

    .line 293
    :cond_b
    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->points:Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    .line 294
    iget-object v0, v8, Lcom/vino/car3dwall/Weather;->vbo:[I

    aget v0, v0, v15

    const v1, 0x8892

    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 295
    iget-boolean v0, v8, Lcom/vino/car3dwall/Weather;->packed:Z

    invoke-static {v14, v0}, Lcom/vino/car3dwall/WeatherPolicy;->bytes(IZ)I

    move-result v0

    iget-object v2, v8, Lcom/vino/car3dwall/Weather;->points:Ljava/nio/FloatBuffer;

    invoke-static {v1, v15, v0, v2}, Landroid/opengl/GLES30;->glBufferSubData(IIILjava/nio/Buffer;)V

    .line 296
    iput-boolean v15, v8, Lcom/vino/car3dwall/Weather;->fullUpload:Z

    .line 297
    invoke-static {v1, v15}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    return-void
.end method

.method private resize(Z)V
    .locals 9

    .line 157
    iget v0, p0, Lcom/vino/car3dwall/Weather;->count:I

    .line 158
    iget-boolean v1, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    invoke-static {v1, p1}, Lcom/vino/car3dwall/WeatherPolicy;->count(ZZ)I

    move-result v1

    iput v1, p0, Lcom/vino/car3dwall/Weather;->count:I

    .line 159
    iget-boolean v2, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    if-nez p1, :cond_0

    move p1, v4

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    iput-boolean p1, p0, Lcom/vino/car3dwall/Weather;->balancedSnow:Z

    if-eq v0, v1, :cond_1

    move p1, v4

    goto :goto_1

    :cond_1
    move p1, v3

    .line 160
    :goto_1
    iput-boolean p1, p0, Lcom/vino/car3dwall/Weather;->fullUpload:Z

    if-nez p1, :cond_2

    return-void

    .line 162
    :cond_2
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    invoke-virtual {p1}, Lcom/vino/car3dwall/WeatherPolicy;->pause()V

    .line 165
    :goto_2
    iget p1, p0, Lcom/vino/car3dwall/Weather;->count:I

    if-ge v0, p1, :cond_b

    .line 166
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->pool:[Lcom/vino/car3dwall/Weather$Flake;

    aget-object p1, p1, v0

    .line 167
    iget-boolean v1, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    if-nez v1, :cond_3

    const/16 v1, 0xe1

    if-lt v0, v1, :cond_3

    move v1, v4

    goto :goto_3

    :cond_3
    move v1, v3

    :goto_3
    iput-boolean v1, p1, Lcom/vino/car3dwall/Weather$Flake;->ground:Z

    .line 168
    iget-boolean v1, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    if-eqz v1, :cond_4

    invoke-direct {p0, p1, v4}, Lcom/vino/car3dwall/Weather;->spawnSnow(Lcom/vino/car3dwall/Weather$Flake;Z)V

    goto/16 :goto_7

    :cond_4
    const/16 v1, 0x2a

    if-ge v0, v1, :cond_5

    move v2, v4

    goto :goto_4

    :cond_5
    move v2, v3

    .line 169
    :goto_4
    invoke-direct {p0, p1, v2}, Lcom/vino/car3dwall/Weather;->spawn(Lcom/vino/car3dwall/Weather$Flake;Z)V

    .line 170
    iget-boolean v2, p1, Lcom/vino/car3dwall/Weather$Flake;->ground:Z

    if-eqz v2, :cond_9

    add-int/lit16 v1, v0, -0xe1

    .line 171
    rem-int/lit8 v1, v1, 0x12

    int-to-float v2, v1

    const v5, 0x4019999a    # 2.4f

    mul-float/2addr v2, v5

    const v5, 0x3e9eb852    # 0.31f

    .line 172
    invoke-direct {p0, v5}, Lcom/vino/car3dwall/Weather;->centered(F)F

    move-result v6

    add-float/2addr v2, v6

    const/16 v6, 0x177

    if-ge v0, v6, :cond_6

    .line 173
    iget-object v1, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const v5, 0x40eccccd    # 7.4f

    mul-float/2addr v1, v5

    const v5, 0x3fb33333    # 1.4f

    goto :goto_5

    :cond_6
    mul-int/lit8 v1, v1, 0x7

    .line 174
    rem-int/lit8 v1, v1, 0x12

    int-to-float v1, v1

    mul-float/2addr v1, v5

    const v5, 0x40266666    # 2.6f

    add-float/2addr v1, v5

    const v5, 0x3eb851ec    # 0.36f

    invoke-direct {p0, v5}, Lcom/vino/car3dwall/Weather;->centered(F)F

    move-result v5

    :goto_5
    add-float/2addr v1, v5

    float-to-double v5, v2

    .line 175
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v2, v7

    mul-float/2addr v2, v1

    iput v2, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v2, v5

    mul-float/2addr v2, v1

    iput v2, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    .line 176
    iget v1, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v2, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-direct {p0, v1, v2}, Lcom/vino/car3dwall/Weather;->surface(FF)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_8

    iget v1, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    iget v2, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-lez v2, :cond_7

    move v2, v4

    goto :goto_6

    :cond_7
    const/4 v2, -0x1

    :goto_6
    int-to-float v2, v2

    const v5, 0x3fa28f5c    # 1.27f

    mul-float/2addr v2, v5

    add-float/2addr v1, v2

    iput v1, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    :cond_8
    const v1, 0x3c449ba6    # 0.012f

    .line 177
    iput v1, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    iget v1, p1, Lcom/vino/car3dwall/Weather$Flake;->size:F

    const v2, 0x3f733333    # 0.95f

    mul-float/2addr v1, v2

    iput v1, p1, Lcom/vino/car3dwall/Weather$Flake;->size:F

    goto :goto_7

    :cond_9
    if-ge v0, v1, :cond_a

    .line 179
    iget v1, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v2, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-direct {p0, v1, v2}, Lcom/vino/car3dwall/Weather;->surface(FF)F

    move-result v1

    const v2, 0x3c1374bc    # 0.009f

    add-float/2addr v1, v2

    iput v1, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    iput-boolean v4, p1, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    .line 180
    iget-object v1, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    iput v1, p1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    goto :goto_7

    .line 182
    :cond_a
    iget v1, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v2, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-direct {p0, v1, v2}, Lcom/vino/car3dwall/Weather;->surface(FF)F

    move-result v1

    .line 183
    iget-object v2, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    iget v5, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    sub-float/2addr v5, v1

    mul-float/2addr v2, v5

    add-float/2addr v1, v2

    iput v1, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    :goto_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    :cond_b
    return-void
.end method

.method private snow(Lcom/vino/car3dwall/Weather$Flake;FFFFZZ)V
    .locals 5

    .line 213
    iget-boolean v0, p1, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 214
    iget p4, p1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const/high16 p5, 0x40200000    # 2.5f

    mul-float/2addr p3, p5

    const/high16 p5, 0x3f800000    # 1.0f

    add-float/2addr p3, p5

    mul-float/2addr p2, p3

    sub-float/2addr p4, p2

    iput p4, p1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    .line 215
    iget p2, p1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    const/4 p3, 0x0

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_0

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Weather;->spawnSnow(Lcom/vino/car3dwall/Weather$Flake;Z)V

    :cond_0
    return-void

    :cond_1
    const v0, 0x3ed70a3d    # 0.42f

    .line 218
    iget v2, p1, Lcom/vino/car3dwall/Weather$Flake;->seed:F

    mul-float/2addr v2, v0

    const v0, 0x3e851eb8    # 0.26f

    add-float/2addr v2, v0

    const/4 v0, 0x1

    if-eqz p7, :cond_2

    .line 219
    iget-boolean p7, p1, Lcom/vino/car3dwall/Weather$Flake;->hasWind:Z

    if-nez p7, :cond_3

    .line 220
    :cond_2
    iget-object p7, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget p7, p7, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    const v3, 0x3fb33333    # 1.4f

    add-float/2addr v3, v2

    mul-float/2addr p7, v3

    iget v3, p1, Lcom/vino/car3dwall/Weather$Flake;->angle:F

    add-float/2addr p7, v3

    float-to-double v3, p7

    .line 221
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3e428f5c    # 0.19f

    mul-float/2addr v3, v4

    iput v3, p1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr p7, v3

    float-to-double v3, p7

    .line 222
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float p7, v3

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr p7, v3

    iput p7, p1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    .line 223
    iput-boolean v0, p1, Lcom/vino/car3dwall/Weather$Flake;->hasWind:Z

    .line 225
    :cond_3
    iget p7, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v3, p1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    add-float/2addr p4, v3

    const v3, 0x3d6147ae    # 0.055f

    mul-float/2addr p3, v3

    add-float/2addr p4, p3

    mul-float/2addr p4, p2

    add-float/2addr p7, p4

    iput p7, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    .line 226
    iget p3, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    iget p4, p1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    add-float/2addr p4, p5

    mul-float/2addr p4, p2

    add-float/2addr p3, p4

    iput p3, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    .line 227
    iget p3, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    mul-float/2addr p2, v2

    sub-float/2addr p3, p2

    iput p3, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    .line 228
    iget p2, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget p3, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-direct {p0, p2, p3}, Lcom/vino/car3dwall/Weather;->surface(FF)F

    move-result p2

    .line 229
    iget p3, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    cmpg-float p3, p3, p2

    if-gtz p3, :cond_7

    if-eqz p6, :cond_5

    .line 230
    iget p3, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    const p4, -0x4099999a    # -0.9f

    cmpg-float p3, p3, p4

    if-ltz p3, :cond_4

    iget p3, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const p4, 0x3f23d70a    # 0.64f

    cmpg-float p3, p3, p4

    if-gez p3, :cond_5

    iget p3, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const/high16 p4, 0x3f000000    # 0.5f

    cmpg-float p3, p3, p4

    if-gez p3, :cond_5

    .line 231
    :cond_4
    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Weather;->spawnSnow(Lcom/vino/car3dwall/Weather$Flake;Z)V

    return-void

    :cond_5
    const p3, 0x3ba3d70a    # 0.005f

    add-float/2addr p3, p2

    .line 234
    iput p3, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    const p3, 0x3dcccccd    # 0.1f

    cmpl-float p2, p2, p3

    if-lez p2, :cond_6

    iget p2, p1, Lcom/vino/car3dwall/Weather$Flake;->seed:F

    const p3, 0x40c8f5c3    # 6.28f

    mul-float/2addr p2, p3

    const/high16 p3, 0x40000000    # 2.0f

    add-float/2addr p2, p3

    goto :goto_0

    :cond_6
    const p2, 0x3ee66666    # 0.45f

    :goto_0
    iput p2, p1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    .line 235
    iput-boolean v0, p1, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    :cond_7
    return-void
.end method

.method private spawn(Lcom/vino/car3dwall/Weather$Flake;Z)V
    .locals 3

    .line 113
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->seed:F

    const v0, 0x4048f5c3    # 3.14f

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Weather;->centered(F)F

    move-result v0

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->angle:F

    const/4 v0, 0x0

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->age:F

    .line 114
    iget-object v1, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    .line 115
    iget-boolean v2, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    if-eqz v2, :cond_0

    const v2, 0x3d1374bc    # 0.036f

    mul-float/2addr v2, v1

    mul-float/2addr v2, v1

    const v1, 0x3c1374bc    # 0.009f

    add-float/2addr v2, v1

    goto :goto_0

    :cond_0
    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v1, v2

    const v2, 0x3cd4fdf4    # 0.026f

    add-float/2addr v2, v1

    :goto_0
    iput v2, p1, Lcom/vino/car3dwall/Weather$Flake;->size:F

    .line 116
    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->strain:F

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->vz:F

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->vy:F

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->vx:F

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/vino/car3dwall/Weather$Flake;->hasWind:Z

    iput-boolean v0, p1, Lcom/vino/car3dwall/Weather$Flake;->resting:Z

    .line 117
    iget-boolean v0, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    if-eqz v0, :cond_2

    .line 118
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    if-eqz p2, :cond_1

    const/high16 p2, 0x40500000    # 3.25f

    goto :goto_1

    :cond_1
    const/high16 p2, 0x41280000    # 10.5f

    :goto_1
    mul-float/2addr v0, p2

    .line 119
    iget p2, p1, Lcom/vino/car3dwall/Weather$Flake;->angle:F

    float-to-double v1, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float p2, v1

    mul-float/2addr p2, v0

    iput p2, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget p2, p1, Lcom/vino/car3dwall/Weather$Flake;->angle:F

    float-to-double v1, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float p2, v1

    mul-float/2addr v0, p2

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    const p2, 0x40c66666    # 6.2f

    .line 120
    iput p2, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    goto :goto_4

    :cond_2
    if-eqz p2, :cond_3

    const/high16 v0, 0x40000000    # 2.0f

    goto :goto_2

    :cond_3
    const/high16 v0, 0x40c00000    # 6.0f

    .line 122
    :goto_2
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Weather;->centered(F)F

    move-result v0

    iput v0, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    if-eqz p2, :cond_4

    const p2, 0x3f28f5c3    # 0.66f

    goto :goto_3

    :cond_4
    const/high16 p2, 0x40a00000    # 5.0f

    :goto_3
    invoke-direct {p0, p2}, Lcom/vino/car3dwall/Weather;->centered(F)F

    move-result p2

    iput p2, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    iget-object p2, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    const v0, 0x40133333    # 2.3f

    mul-float/2addr p2, v0

    const v0, 0x406ccccd    # 3.7f

    add-float/2addr p2, v0

    iput p2, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    :goto_4
    return-void
.end method

.method private spawnSnow(Lcom/vino/car3dwall/Weather$Flake;Z)V
    .locals 10

    const/4 v0, 0x0

    move v1, v0

    .line 129
    :goto_0
    iget-boolean v2, p0, Lcom/vino/car3dwall/Weather;->balancedSnow:Z

    const/16 v3, 0x8

    if-eqz v2, :cond_0

    const/16 v2, 0x10

    goto :goto_1

    :cond_0
    move v2, v3

    :goto_1
    if-ge v1, v2, :cond_6

    .line 130
    iget-object v2, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v4, 0x3e4ccccd    # 0.2f

    cmpg-float v2, v2, v4

    const/4 v5, 0x1

    if-gez v2, :cond_1

    move v2, v5

    goto :goto_2

    :cond_1
    move v2, v0

    :goto_2
    invoke-direct {p0, p1, v2}, Lcom/vino/car3dwall/Weather;->spawn(Lcom/vino/car3dwall/Weather$Flake;Z)V

    if-eqz p2, :cond_2

    .line 132
    iget v2, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    iget v6, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    invoke-direct {p0, v2, v6}, Lcom/vino/car3dwall/Weather;->surface(FF)F

    move-result v2

    .line 133
    iget-object v6, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v6}, Ljava/util/Random;->nextFloat()F

    move-result v6

    iget v7, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    sub-float/2addr v7, v2

    mul-float/2addr v6, v7

    add-float/2addr v2, v6

    iput v2, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    :cond_2
    if-eqz p2, :cond_3

    .line 135
    iget v2, p1, Lcom/vino/car3dwall/Weather$Flake;->y:F

    goto :goto_3

    :cond_3
    const v2, 0x40466666    # 3.1f

    .line 136
    :goto_3
    iget-object v6, p0, Lcom/vino/car3dwall/Weather;->vp:[F

    const/4 v7, 0x3

    aget v6, v6, v7

    iget v7, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    mul-float/2addr v6, v7

    iget-object v7, p0, Lcom/vino/car3dwall/Weather;->vp:[F

    const/4 v8, 0x7

    aget v8, v7, v8

    mul-float/2addr v8, v2

    add-float/2addr v6, v8

    const/16 v8, 0xb

    aget v7, v7, v8

    iget v8, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    iget-object v7, p0, Lcom/vino/car3dwall/Weather;->vp:[F

    const/16 v8, 0xf

    aget v7, v7, v8

    add-float/2addr v6, v7

    .line 137
    iget v7, p0, Lcom/vino/car3dwall/Weather;->sizePx:F

    iget v8, p1, Lcom/vino/car3dwall/Weather$Flake;->size:F

    mul-float/2addr v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v8

    div-float/2addr v7, v8

    .line 138
    iget-boolean v8, p0, Lcom/vino/car3dwall/Weather;->balancedSnow:Z

    xor-int/2addr v5, v8

    invoke-static {v6, v7, v5}, Lcom/vino/car3dwall/WeatherPolicy;->retention(FFZ)F

    move-result v5

    .line 139
    iget-boolean v7, p0, Lcom/vino/car3dwall/Weather;->balancedSnow:Z

    if-eqz v7, :cond_4

    .line 142
    iget-object v7, p0, Lcom/vino/car3dwall/Weather;->vp:[F

    aget v7, v7, v0

    iget v8, p1, Lcom/vino/car3dwall/Weather$Flake;->x:F

    mul-float/2addr v7, v8

    iget-object v8, p0, Lcom/vino/car3dwall/Weather;->vp:[F

    const/4 v9, 0x4

    aget v9, v8, v9

    mul-float/2addr v9, v2

    add-float/2addr v7, v9

    aget v2, v8, v3

    iget v3, p1, Lcom/vino/car3dwall/Weather$Flake;->z:F

    mul-float/2addr v2, v3

    add-float/2addr v7, v2

    iget-object v2, p0, Lcom/vino/car3dwall/Weather;->vp:[F

    const/16 v3, 0xc

    aget v2, v2, v3

    add-float/2addr v7, v2

    .line 143
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3f90a3d7    # 1.13f

    mul-float/2addr v6, v3

    cmpl-float v2, v2, v6

    if-lez v2, :cond_4

    mul-float/2addr v5, v4

    .line 145
    :cond_4
    iget-object v2, p0, Lcom/vino/car3dwall/Weather;->rand:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    cmpg-float v2, v2, v5

    if-gez v2, :cond_5

    return-void

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private surface(FF)F
    .locals 2

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    const v1, 0x437f8000    # 255.5f

    add-float/2addr p1, v1

    .line 107
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 v1, 0x42df0000    # 111.5f

    mul-float/2addr p2, v0

    sub-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p2

    if-ltz p1, :cond_1

    if-ltz p2, :cond_1

    const/16 v0, 0x200

    if-ge p1, v0, :cond_1

    const/16 v1, 0xe0

    if-lt p2, v1, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Weather;->height:Ljava/nio/ShortBuffer;

    mul-int/2addr p2, v0

    add-int/2addr p1, p2

    invoke-virtual {v1, p1}, Ljava/nio/ShortBuffer;->get(I)S

    move-result p1

    const p2, 0xffff

    and-int/2addr p1, p2

    int-to-float p1, p1

    const p2, 0x38010182

    mul-float/2addr p1, p2

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private static vertex(Ljava/nio/FloatBuffer;IIII)V
    .locals 18

    move/from16 v0, p1

    move/from16 v1, p3

    int-to-double v2, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, v2

    int-to-double v6, v1

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    move/from16 v6, p2

    int-to-double v6, v6

    move/from16 v8, p4

    int-to-double v8, v8

    div-double v10, v6, v8

    const-wide v12, 0x3fb70a3d70a3d70aL    # 0.09

    mul-double/2addr v12, v4

    mul-double/2addr v12, v4

    const-wide v14, 0x3fe3d70a3d70a3d7L    # 0.62

    sub-double/2addr v14, v12

    .line 97
    div-int/lit8 v1, v1, 0x2

    if-ne v0, v1, :cond_0

    const-wide v12, 0x3fbeb851eb851eb8L    # 0.12

    goto :goto_0

    :cond_0
    const-wide/16 v12, 0x0

    :goto_0
    sub-double/2addr v14, v12

    mul-int/lit8 v1, v0, 0x5

    int-to-double v12, v1

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide v16, 0x3f90624dd2f1a9fcL    # 0.016

    mul-double v12, v12, v16

    add-double/2addr v14, v12

    mul-double/2addr v10, v14

    const-wide v12, 0x3ff28f5c28f5c28fL    # 1.16

    mul-double/2addr v12, v4

    .line 98
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    mul-double/2addr v14, v10

    double-to-float v1, v14

    move-object/from16 v14, p0

    invoke-virtual {v14, v1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    const-wide v14, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v14

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    const-wide v14, 0x3fa1eb851eb851ecL    # 0.035

    mul-double/2addr v2, v14

    const-wide v14, 0x3fc47ae147ae147bL    # 0.16

    mul-double/2addr v14, v4

    mul-double/2addr v14, v4

    add-double/2addr v2, v14

    mul-double/2addr v2, v10

    double-to-float v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    .line 99
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v2, v10

    const-wide v4, 0x3fd7ae147ae147aeL    # 0.37

    sub-double/2addr v2, v4

    double-to-float v2, v2

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    const-wide v2, 0x3fd1eb851eb851ecL    # 0.28

    mul-double/2addr v6, v2

    div-double/2addr v6, v8

    const-wide v2, 0x3fe851eb851eb852L    # 0.76

    add-double/2addr v6, v2

    mul-int/lit8 v0, v0, 0x3

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide v4, 0x3fb5c28f5c28f5c3L    # 0.085

    mul-double/2addr v2, v4

    add-double/2addr v6, v2

    double-to-float v0, v6

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    return-void
.end method


# virtual methods
.method advance(JZLcom/vino/car3dwall/Orbit;II)V
    .locals 7

    .line 196
    iget-object v0, p4, Lcom/vino/car3dwall/Orbit;->vp:[F

    iput-object v0, p0, Lcom/vino/car3dwall/Weather;->vp:[F

    int-to-float p5, p5

    .line 197
    iget-object v0, p4, Lcom/vino/car3dwall/Orbit;->lens:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    div-float/2addr p5, v0

    iput p5, p0, Lcom/vino/car3dwall/Weather;->sizePx:F

    .line 198
    invoke-direct {p0, p3}, Lcom/vino/car3dwall/Weather;->resize(Z)V

    .line 199
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    invoke-virtual {p4}, Lcom/vino/car3dwall/Orbit;->freezesWeather()Z

    move-result v3

    iget-boolean v4, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    move-wide v1, p1

    move v5, p3

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/vino/car3dwall/WeatherPolicy;->advance(JZZZI)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    .line 200
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget-boolean p1, p1, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    const/4 p2, 0x0

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget p1, p1, Lcom/vino/car3dwall/WeatherPolicy;->dt:F

    cmpl-float p1, p1, p2

    if-nez p1, :cond_0

    goto :goto_1

    .line 204
    :cond_0
    iget p1, p0, Lcom/vino/car3dwall/Weather;->travel:F

    invoke-virtual {p4}, Lcom/vino/car3dwall/Orbit;->rotation()F

    move-result p3

    add-float/2addr p1, p3

    iput p1, p0, Lcom/vino/car3dwall/Weather;->travel:F

    .line 205
    iget-boolean p1, p0, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    if-nez p1, :cond_1

    return-void

    .line 206
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget p1, p1, Lcom/vino/car3dwall/WeatherPolicy;->dt:F

    .line 207
    iget p3, p0, Lcom/vino/car3dwall/Weather;->travel:F

    const p4, 0x3a83126f    # 0.001f

    invoke-static {p4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p4

    div-float/2addr p3, p4

    const/high16 p4, 0x43ac0000    # 344.0f

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/high16 p4, -0x3c540000    # -344.0f

    invoke-static {p4, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 208
    iput p2, p0, Lcom/vino/car3dwall/Weather;->travel:F

    .line 209
    iget p2, p0, Lcom/vino/car3dwall/Weather;->spin:F

    sub-float p4, p3, p2

    neg-float p1, p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    iget p5, p0, Lcom/vino/car3dwall/Weather;->spin:F

    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result p5

    cmpl-float p3, p3, p5

    if-lez p3, :cond_2

    const p3, 0x3d99999a    # 0.075f

    goto :goto_0

    :cond_2
    const p3, 0x3e6b851f    # 0.23f

    :goto_0
    div-float/2addr p1, p3

    float-to-double p5, p1

    invoke-static {p5, p6}, Ljava/lang/Math;->exp(D)D

    move-result-wide p5

    double-to-float p1, p5

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p3, p1

    mul-float/2addr p4, p3

    add-float/2addr p2, p4

    iput p2, p0, Lcom/vino/car3dwall/Weather;->spin:F

    return-void

    .line 201
    :cond_3
    :goto_1
    iput p2, p0, Lcom/vino/car3dwall/Weather;->travel:F

    iput p2, p0, Lcom/vino/car3dwall/Weather;->spin:F

    return-void
.end method

.method close()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->vao:[I

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES30;->glDeleteVertexArrays(I[II)V

    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->vbo:[I

    array-length v1, v0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES30;->glDeleteBuffers(I[II)V

    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->close()V

    return-void
.end method

.method cover()F
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    invoke-virtual {v0}, Lcom/vino/car3dwall/WeatherPolicy;->cover()F

    move-result v0

    return v0
.end method

.method draw(Lcom/vino/car3dwall/Orbit;Lcom/vino/car3dwall/BodyMotion;IIIFF)V
    .locals 5

    .line 301
    iget-boolean v0, p0, Lcom/vino/car3dwall/Weather;->balancedSnow:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    goto :goto_0

    :cond_0
    move-wide v3, v1

    .line 302
    :goto_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/Weather;->fullUpload:Z

    if-eqz v0, :cond_2

    :cond_1
    invoke-direct {p0, p2}, Lcom/vino/car3dwall/Weather;->move(Lcom/vino/car3dwall/BodyMotion;)V

    :cond_2
    cmp-long v0, v3, v1

    if-nez v0, :cond_3

    goto :goto_1

    .line 303
    :cond_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v3

    const-wide/16 v2, 0x3e8

    div-long v1, v0, v2

    :goto_1
    iput-wide v1, p0, Lcom/vino/car3dwall/Weather;->particleUs:J

    .line 304
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 305
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v1, "vp"

    iget-object p1, p1, Lcom/vino/car3dwall/Orbit;->vp:[F

    invoke-virtual {v0, v1, p1}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v0, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    const-string v1, "snow"

    invoke-virtual {p1, v1, v0}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    .line 306
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v0, "sizePx"

    iget v1, p0, Lcom/vino/car3dwall/Weather;->sizePx:F

    invoke-virtual {p1, v0, v1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 307
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p2, Lcom/vino/car3dwall/BodyMotion;->value:[F

    const/16 v0, 0xa

    aget p2, p2, v0

    const-string v0, "light"

    invoke-virtual {p1, v0, p2}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget p2, p2, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    const-string v0, "time"

    invoke-virtual {p1, v0, p2}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 308
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string p2, "lamp"

    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->lamp:[F

    invoke-virtual {p1, p2, v0}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    .line 309
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string p2, "ratio"

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result p1

    int-to-float p2, p4

    const/high16 p4, 0x3f800000    # 1.0f

    div-float p2, p4, p2

    int-to-float p5, p5

    div-float/2addr p4, p5

    invoke-static {p1, p2, p4}, Landroid/opengl/GLES30;->glUniform2f(IFF)V

    .line 310
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string p2, "extent"

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1, p6, p7}, Landroid/opengl/GLES30;->glUniform2f(IFF)V

    const/16 p1, 0xde1

    .line 311
    invoke-static {p1, p3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 p1, 0xbe2

    .line 312
    invoke-static {p1}, Landroid/opengl/GLES30;->glEnable(I)V

    const/16 p2, 0x302

    const/16 p3, 0x303

    invoke-static {p2, p3}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 313
    iget-boolean p2, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    const/4 p3, 0x0

    if-eqz p2, :cond_5

    .line 314
    iget-object p2, p0, Lcom/vino/car3dwall/Weather;->vao:[I

    iget-boolean p4, p0, Lcom/vino/car3dwall/Weather;->packed:Z

    if-eqz p4, :cond_4

    const/4 p4, 0x3

    goto :goto_2

    :cond_4
    move p4, p3

    :goto_2
    aget p2, p2, p4

    invoke-static {p2}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 315
    iget p2, p0, Lcom/vino/car3dwall/Weather;->count:I

    invoke-static {p3, p3, p2}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    goto :goto_3

    .line 317
    :cond_5
    iget-object p2, p0, Lcom/vino/car3dwall/Weather;->vao:[I

    const/4 p4, 0x2

    aget p2, p2, p4

    invoke-static {p2}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 318
    iget p2, p0, Lcom/vino/car3dwall/Weather;->count:I

    const/16 p4, 0xe1

    sub-int/2addr p2, p4

    const/4 p5, 0x4

    const/16 p6, 0x15

    invoke-static {p5, p3, p6, p2}, Landroid/opengl/GLES30;->glDrawArraysInstanced(IIII)V

    .line 319
    iget-object p2, p0, Lcom/vino/car3dwall/Weather;->vao:[I

    const/4 p6, 0x1

    aget p2, p2, p6

    invoke-static {p2}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    const/16 p2, 0x6f

    .line 320
    invoke-static {p5, p3, p2, p4}, Landroid/opengl/GLES30;->glDrawArraysInstanced(IIII)V

    .line 322
    :goto_3
    invoke-static {p3}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    const p2, 0x8892

    invoke-static {p2, p3}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 323
    invoke-static {p1}, Landroid/opengl/GLES30;->glDisable(I)V

    return-void
.end method

.method due(J)Z
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/WeatherPolicy;->due(J)Z

    move-result p1

    return p1
.end method

.method fresh()Z
    .locals 1

    .line 193
    iget-boolean v0, p0, Lcom/vino/car3dwall/Weather;->updatePoints:Z

    return v0
.end method

.method frozen()Z
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    iget-boolean v0, v0, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    return v0
.end method

.method init(I)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    .line 150
    :goto_0
    iput-boolean p1, p0, Lcom/vino/car3dwall/Weather;->winter:Z

    .line 151
    iput v1, p0, Lcom/vino/car3dwall/Weather;->phase:I

    iput v1, p0, Lcom/vino/car3dwall/Weather;->count:I

    const/4 p1, 0x0

    .line 152
    iput p1, p0, Lcom/vino/car3dwall/Weather;->travel:F

    iput p1, p0, Lcom/vino/car3dwall/Weather;->spin:F

    .line 153
    iget-object p1, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    invoke-virtual {p1}, Lcom/vino/car3dwall/WeatherPolicy;->init()V

    return-void
.end method

.method pause()V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    invoke-virtual {v0}, Lcom/vino/car3dwall/WeatherPolicy;->pause()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/vino/car3dwall/Weather;->travel:F

    iput v0, p0, Lcom/vino/car3dwall/Weather;->spin:F

    return-void
.end method

.method spareTime(J)Z
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/vino/car3dwall/Weather;->clock:Lcom/vino/car3dwall/WeatherPolicy;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/WeatherPolicy;->spareTime(J)Z

    move-result p1

    return p1
.end method
