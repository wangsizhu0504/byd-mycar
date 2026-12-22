.class final Lcom/vino/car3dwall/CarState;
.super Ljava/lang/Object;
.source "CarState.java"


# static fields
.field static final OFFLINE:Lcom/vino/car3dwall/CarState;

.field static final SIDES:[Ljava/lang/String;


# instance fields
.field final access:Ljava/lang/String;

.field final brake:I

.field final canRequest:Z

.field final count:I

.field final dayNightMode:I

.field final daylight:I

.field final fogProbe:Z

.field final frontFog:Z

.field final host:Ljava/lang/String;

.field final lamps:I

.field final left:Z

.field final online:Z

.field final position:[F

.field final pressure:[F

.field final probeFrontFog:I

.field final probeRearFog:I

.field final rearFog:Z

.field private final rearFogHanOnly:Z

.field final reverse:Z

.field final right:Z

.field final side:I

.field final stream:Ljava/lang/String;

.field final temperature:[F

.field final tyres:Z

.field final updated:J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 7
    const-string v0, "rearLeft"

    const-string v1, "rearRight"

    const-string v2, "frontLeft"

    const-string v3, "frontRight"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/CarState;->SIDES:[Ljava/lang/String;

    .line 8
    new-instance v0, Lcom/vino/car3dwall/CarState;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/CarState;-><init>(Lorg/json/JSONObject;)V

    sput-object v0, Lcom/vino/car3dwall/CarState;->OFFLINE:Lcom/vino/car3dwall/CarState;

    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 45
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/16 v2, 0xa

    .line 9
    new-array v2, v2, [F

    iput-object v2, v0, Lcom/vino/car3dwall/CarState;->position:[F

    const/4 v2, 0x4

    new-array v3, v2, [F

    iput-object v3, v0, Lcom/vino/car3dwall/CarState;->pressure:[F

    new-array v3, v2, [F

    iput-object v3, v0, Lcom/vino/car3dwall/CarState;->temperature:[F

    .line 46
    const-string v3, "host"

    const-string v4, "\u672a\u8fde\u63a5"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/vino/car3dwall/CarState;->host:Ljava/lang/String;

    .line 47
    const-string v3, "access"

    const-string v4, "\u2014"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/vino/car3dwall/CarState;->access:Ljava/lang/String;

    .line 48
    const-string v3, "stream"

    const-string v4, "\u672a\u8ba2\u9605"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/vino/car3dwall/CarState;->stream:Ljava/lang/String;

    .line 49
    const-string v3, "updated"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/vino/car3dwall/CarState;->updated:J

    .line 50
    const-string v3, "fields"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_0

    .line 51
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 52
    :cond_0
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v4

    iput v4, v0, Lcom/vino/car3dwall/CarState;->count:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-lez v4, :cond_1

    move v4, v6

    goto :goto_0

    :cond_1
    move v4, v5

    .line 53
    :goto_0
    iput-boolean v4, v0, Lcom/vino/car3dwall/CarState;->online:Z

    .line 54
    const-string v4, "canRequest"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v0, Lcom/vino/car3dwall/CarState;->canRequest:Z

    .line 55
    const-string v4, "fogProbe"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 56
    invoke-virtual {v4}, Lorg/json/JSONObject;->length()I

    move-result v7

    if-lez v7, :cond_2

    move v7, v6

    goto :goto_1

    :cond_2
    move v7, v5

    :goto_1
    iput-boolean v7, v0, Lcom/vino/car3dwall/CarState;->fogProbe:Z

    .line 57
    const-string v7, "light.frontFog"

    const/4 v8, -0x1

    if-nez v4, :cond_3

    move v9, v8

    goto :goto_2

    :cond_3
    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    :goto_2
    iput v9, v0, Lcom/vino/car3dwall/CarState;->probeFrontFog:I

    .line 58
    const-string v9, "light.rearFog"

    if-nez v4, :cond_4

    move v4, v8

    goto :goto_3

    :cond_4
    invoke-virtual {v4, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    :goto_3
    iput v4, v0, Lcom/vino/car3dwall/CarState;->probeRearFog:I

    move v4, v5

    move v10, v4

    :goto_4
    const v11, 0x3c23d70a    # 0.01f

    if-ge v4, v2, :cond_7

    .line 61
    sget-object v12, Lcom/vino/car3dwall/CarState;->SIDES:[Ljava/lang/String;

    aget-object v12, v12, v4

    .line 62
    iget-object v13, v0, Lcom/vino/car3dwall/CarState;->position:[F

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "body.doors."

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ".state"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    int-to-float v14, v14

    aput v14, v13, v4

    .line 63
    iget-object v13, v0, Lcom/vino/car3dwall/CarState;->position:[F

    add-int/lit8 v14, v4, 0x4

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v2, "body.windows."

    invoke-direct {v15, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".position"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v16, v9

    const-wide/16 v8, 0x0

    invoke-virtual {v3, v2, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    double-to-float v2, v8

    mul-float/2addr v2, v11

    aput v2, v13, v14

    .line 64
    iget-object v2, v0, Lcom/vino/car3dwall/CarState;->pressure:[F

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "tyre."

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ".pressure"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v8, v13

    aput v8, v2, v4

    .line 65
    iget-object v2, v0, Lcom/vino/car3dwall/CarState;->temperature:[F

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".temperature"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v8

    double-to-float v8, v8

    aput v8, v2, v4

    .line 66
    invoke-virtual {v0, v4}, Lcom/vino/car3dwall/CarState;->hasPressure(I)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v0, v4}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_5

    :cond_5
    move v2, v5

    goto :goto_6

    :cond_6
    :goto_5
    move v2, v6

    :goto_6
    or-int/2addr v10, v2

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v9, v16

    const/4 v2, 0x4

    const/4 v8, -0x1

    goto/16 :goto_4

    :cond_7
    move-object/from16 v16, v9

    .line 68
    iput-boolean v10, v0, Lcom/vino/car3dwall/CarState;->tyres:Z

    .line 69
    iget-object v2, v0, Lcom/vino/car3dwall/CarState;->position:[F

    const-string v4, "body.tailgate.state"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    const/16 v8, 0x8

    aput v4, v2, v8

    .line 70
    iget-object v2, v0, Lcom/vino/car3dwall/CarState;->position:[F

    const-string v4, "body.sunroof.position"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v11

    const/16 v8, 0x9

    aput v4, v2, v8

    .line 71
    const-string v2, "light.hazard"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v6, :cond_8

    move v2, v6

    goto :goto_7

    :cond_8
    move v2, v5

    :goto_7
    if-nez v2, :cond_a

    .line 72
    const-string v4, "light.turnSignal.left"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v6, :cond_9

    goto :goto_8

    :cond_9
    move v4, v5

    goto :goto_9

    :cond_a
    :goto_8
    move v4, v6

    :goto_9
    iput-boolean v4, v0, Lcom/vino/car3dwall/CarState;->left:Z

    if-nez v2, :cond_c

    .line 73
    const-string v2, "light.turnSignal.right"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v6, :cond_b

    goto :goto_a

    :cond_b
    move v2, v5

    goto :goto_b

    :cond_c
    :goto_a
    move v2, v6

    :goto_b
    iput-boolean v2, v0, Lcom/vino/car3dwall/CarState;->right:Z

    .line 74
    const-string v2, "light.daytimeRunning"

    const/4 v4, -0x1

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/vino/car3dwall/CarState;->daylight:I

    .line 75
    const-string v2, "light.side"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/vino/car3dwall/CarState;->side:I

    .line 76
    const-string v2, "light.brake"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/vino/car3dwall/CarState;->brake:I

    .line 77
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v6, :cond_d

    move v2, v6

    goto :goto_c

    :cond_d
    move v2, v5

    :goto_c
    iput-boolean v2, v0, Lcom/vino/car3dwall/CarState;->frontFog:Z

    move-object/from16 v2, v16

    .line 78
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v6, :cond_e

    move v2, v6

    goto :goto_d

    :cond_e
    move v2, v5

    :goto_d
    iput-boolean v2, v0, Lcom/vino/car3dwall/CarState;->rearFog:Z

    .line 79
    const-string v2, "rearFogHanOnly"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/vino/car3dwall/CarState;->rearFogHanOnly:Z

    .line 80
    const-string v1, "driving.gear"

    const/4 v2, -0x1

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v6, :cond_f

    move v1, v6

    goto :goto_e

    :cond_f
    move v1, v5

    :goto_e
    iput-boolean v1, v0, Lcom/vino/car3dwall/CarState;->reverse:Z

    .line 81
    const-string v1, "display.dayNightMode"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/vino/car3dwall/CarState;->dayNightMode:I

    .line 82
    const-string v1, "light.highBeam"

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v4, "light.lowBeam"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v1, v6, :cond_10

    const/4 v5, 0x2

    goto :goto_f

    :cond_10
    if-ne v3, v6, :cond_11

    move v5, v6

    goto :goto_f

    :cond_11
    if-eqz v1, :cond_13

    if-nez v3, :cond_12

    goto :goto_f

    :cond_12
    move v5, v2

    .line 83
    :cond_13
    :goto_f
    iput v5, v0, Lcom/vino/car3dwall/CarState;->lamps:I

    return-void
.end method


# virtual methods
.method hasPressure(I)Z
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->pressure:[F

    aget p1, v0, p1

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    return p1
.end method

.method hasTemperature(I)Z
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->temperature:[F

    aget p1, v0, p1

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    return p1
.end method

.method rearFogFor(Ljava/lang/String;)Z
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->rearFog:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->rearFogHanOnly:Z

    if-eqz v0, :cond_0

    const-string v0, "han-dmi-2023"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method sameFogProbe(Lcom/vino/car3dwall/CarState;)Z
    .locals 2

    .line 24
    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->fogProbe:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->fogProbe:Z

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->probeFrontFog:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->probeFrontFog:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->probeRearFog:I

    iget p1, p1, Lcom/vino/car3dwall/CarState;->probeRearFog:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method sameReadings(Lcom/vino/car3dwall/CarState;)Z
    .locals 2

    .line 37
    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->left:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->left:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->right:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->right:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->online:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->online:Z

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->lamps:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->lamps:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->daylight:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->daylight:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->side:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->side:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->brake:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->brake:I

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->frontFog:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->frontFog:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->rearFog:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->rearFog:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->rearFogHanOnly:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->rearFogHanOnly:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->reverse:Z

    iget-boolean v1, p1, Lcom/vino/car3dwall/CarState;->reverse:Z

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->dayNightMode:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->dayNightMode:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->position:[F

    iget-object v1, p1, Lcom/vino/car3dwall/CarState;->position:[F

    .line 41
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->pressure:[F

    iget-object v1, p1, Lcom/vino/car3dwall/CarState;->pressure:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->temperature:[F

    iget-object p1, p1, Lcom/vino/car3dwall/CarState;->temperature:[F

    .line 42
    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([F[F)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method sameStatus(Lcom/vino/car3dwall/CarState;)Z
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->host:Ljava/lang/String;

    iget-object v1, p1, Lcom/vino/car3dwall/CarState;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->access:Ljava/lang/String;

    iget-object v1, p1, Lcom/vino/car3dwall/CarState;->access:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/CarState;->stream:Ljava/lang/String;

    iget-object v1, p1, Lcom/vino/car3dwall/CarState;->stream:Ljava/lang/String;

    .line 29
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/CarState;->count:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->count:I

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/CarState;->canRequest:Z

    iget-boolean p1, p1, Lcom/vino/car3dwall/CarState;->canRequest:Z

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
