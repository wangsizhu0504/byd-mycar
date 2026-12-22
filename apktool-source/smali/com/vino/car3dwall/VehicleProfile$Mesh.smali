.class final Lcom/vino/car3dwall/VehicleProfile$Mesh;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/VehicleProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mesh"
.end annotation


# instance fields
.field final blend:Z

.field final bodyPaint:Z

.field final color:[F

.field final compact:I

.field final count:I

.field final emitRole:Ljava/lang/String;

.field final first:I

.field final frostRole:I

.field final glass:Z

.field final kind:Ljava/lang/String;

.field final metal:F

.field final name:Ljava/lang/String;

.field final norm:I

.field final offset:[F

.field final pos:I

.field final rough:F

.field final stride:I

.field final strip:Z

.field final stripX:F

.field final tex:I

.field final turnSide:I

.field final twoSided:Z

.field final type:I

.field final uv:I

.field final uvType:I

.field final windowBottom:F

.field final windowIndex:I

.field final windowTop:F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->name:Ljava/lang/String;

    .line 254
    const-string v1, "kind"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->kind:Ljava/lang/String;

    .line 255
    const-string v2, "emitRole"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->emitRole:Ljava/lang/String;

    .line 256
    const-string v3, "turnSide"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->turnSide:I

    .line 257
    const-string v3, "stripX"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v3, v3

    iput v3, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->stripX:F

    .line 258
    const-string v3, "windowIndex"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowIndex:I

    .line 259
    const-string v4, "windowTop"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowTop:F

    .line 260
    const-string v4, "windowBottom"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowBottom:F

    .line 261
    const-string v4, "first"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->first:I

    const-string v4, "type"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->type:I

    .line 262
    const-string v4, "count"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->count:I

    const-string v4, "compact"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->compact:I

    .line 263
    const-string v4, "pos"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->pos:I

    const-string v4, "norm"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->norm:I

    const-string v4, "uv"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->uv:I

    .line 264
    const-string v4, "uvType"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->uvType:I

    const-string v5, "stride"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->stride:I

    const-string v5, "tex"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->tex:I

    .line 265
    const-string v5, "blend"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    iput-boolean v5, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->blend:Z

    const-string v5, "double"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    iput-boolean v5, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->twoSided:Z

    .line 266
    const-string v5, "glass"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    iput-boolean v5, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->glass:Z

    const-string v6, "strip"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->strip:Z

    .line 267
    const-string v2, "frostRole"

    const/4 v6, 0x0

    invoke-virtual {p1, v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->frostRole:I

    if-ltz v2, :cond_1

    const/4 v6, 0x3

    if-gt v2, v6, :cond_1

    if-eqz v2, :cond_0

    if-eqz v5, :cond_1

    if-eqz v4, :cond_1

    if-gez v3, :cond_1

    .line 270
    :cond_0
    const-string v0, "metal"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v0, v2

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->metal:F

    const-string v0, "rough"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v0, v2

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->rough:F

    .line 271
    const-string v0, "paint"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->bodyPaint:Z

    .line 272
    const-string v0, "color"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->color:[F

    .line 273
    const-string v0, "offset"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleProfile$Mesh;->offset:[F

    return-void

    .line 269
    :cond_1
    new-instance p1, Lorg/json/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid glass mask: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
