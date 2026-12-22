.class final Lcom/vino/car3dwall/VehicleProfile$Motion;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/VehicleProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Motion"
.end annotation


# instance fields
.field final angle:F

.field final axis:[F

.field final key:Ljava/lang/String;

.field final lift:F

.field final pivot:[F

.field final slices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/vino/car3dwall/VehicleProfile$Slice;",
            ">;"
        }
    .end annotation
.end field

.field final slide:F

.field final stateIndex:I

.field final tilt:F

.field final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->slices:Ljava/util/List;

    .line 199
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->key:Ljava/lang/String;

    .line 200
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->type:Ljava/lang/String;

    .line 201
    const-string v0, "stateIndex"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->stateIndex:I

    .line 202
    const-string v0, "pivot"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->pivot:[F

    .line 203
    const-string v0, "axis"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->axis:[F

    .line 204
    const-string v0, "angle"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->angle:F

    .line 205
    const-string v0, "slide"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v0, v3

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->slide:F

    .line 206
    const-string v0, "lift"

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->lift:F

    .line 207
    const-string v0, "tilt"

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->tilt:F

    .line 208
    const-string v0, "slices"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    .line 209
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleProfile$Motion;->slices:Ljava/util/List;

    new-instance v2, Lcom/vino/car3dwall/VehicleProfile$Slice;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/vino/car3dwall/VehicleProfile$Slice;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
