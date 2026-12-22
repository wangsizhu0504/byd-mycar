.class final Lcom/vino/car3dwall/VehicleProfile;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/VehicleProfile$Wheel;,
        Lcom/vino/car3dwall/VehicleProfile$Plate;,
        Lcom/vino/car3dwall/VehicleProfile$Motion;,
        Lcom/vino/car3dwall/VehicleProfile$Lights;,
        Lcom/vino/car3dwall/VehicleProfile$Mesh;,
        Lcom/vino/car3dwall/VehicleProfile$Halo;,
        Lcom/vino/car3dwall/VehicleProfile$Slice;
    }
.end annotation


# instance fields
.field final center:F

.field final distance:F

.field final id:Ljava/lang/String;

.field final length:F

.field final lights:Lcom/vino/car3dwall/VehicleProfile$Lights;

.field final maps:I

.field final meshes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/vino/car3dwall/VehicleProfile$Mesh;",
            ">;"
        }
    .end annotation
.end field

.field final motions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/vino/car3dwall/VehicleProfile$Motion;",
            ">;"
        }
    .end annotation
.end field

.field final origin:[F

.field final paintTail:[F

.field final pitch:F

.field final plates:[Lcom/vino/car3dwall/VehicleProfile$Plate;

.field final scale:F

.field final version:I

.field final wheelList:[Lcom/vino/car3dwall/VehicleProfile$Wheel;

.field final wheels:[F

.field final yaw:F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile;->motions:Ljava/util/List;

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile;->meshes:Ljava/util/List;

    .line 116
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile;->id:Ljava/lang/String;

    .line 117
    const-string v0, "version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->version:I

    .line 118
    const-string v0, "yaw"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->yaw:F

    .line 119
    const-string v0, "pitch"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->pitch:F

    .line 120
    const-string v0, "distance"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->distance:F

    .line 121
    const-string v0, "center"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->center:F

    .line 122
    const-string v0, "scale"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->scale:F

    .line 123
    const-string v0, "length"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->length:F

    .line 124
    const-string v1, "origin"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v1

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleProfile;->origin:[F

    .line 125
    const-string v1, "paintTail"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v2

    goto :goto_0

    :cond_0
    new-array v2, v3, [F

    :goto_0
    iput-object v2, p0, Lcom/vino/car3dwall/VehicleProfile;->paintTail:[F

    .line 126
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    array-length v1, v2

    if-ne v1, v3, :cond_1

    aget v1, v2, v4

    const/4 v6, 0x0

    cmpl-float v6, v1, v6

    if-lez v6, :cond_1

    aget v2, v2, v5

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_1

    goto :goto_1

    .line 127
    :cond_1
    new-instance p1, Lorg/json/JSONException;

    const-string v0, "Invalid rear paint falloff"

    invoke-direct {p1, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 128
    :cond_2
    :goto_1
    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile;->maps:I

    .line 130
    const-string v0, "wheels"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 131
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v1, v1, [Lcom/vino/car3dwall/VehicleProfile$Wheel;

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleProfile;->wheelList:[Lcom/vino/car3dwall/VehicleProfile$Wheel;

    .line 132
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    mul-int/2addr v1, v3

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleProfile;->wheels:[F

    move v1, v4

    .line 133
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 134
    new-instance v2, Lcom/vino/car3dwall/VehicleProfile$Wheel;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/vino/car3dwall/VehicleProfile$Wheel;-><init>(Lorg/json/JSONObject;)V

    .line 135
    iget-object v3, p0, Lcom/vino/car3dwall/VehicleProfile;->wheelList:[Lcom/vino/car3dwall/VehicleProfile$Wheel;

    aput-object v2, v3, v1

    .line 136
    iget-object v3, p0, Lcom/vino/car3dwall/VehicleProfile;->wheels:[F

    mul-int/lit8 v6, v1, 0x2

    iget v7, v2, Lcom/vino/car3dwall/VehicleProfile$Wheel;->x:F

    aput v7, v3, v6

    .line 137
    iget-object v3, p0, Lcom/vino/car3dwall/VehicleProfile;->wheels:[F

    add-int/2addr v6, v5

    iget v2, v2, Lcom/vino/car3dwall/VehicleProfile$Wheel;->z:F

    aput v2, v3, v6

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 140
    :cond_3
    const-string v0, "plates"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v1, v1, [Lcom/vino/car3dwall/VehicleProfile$Plate;

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleProfile;->plates:[Lcom/vino/car3dwall/VehicleProfile$Plate;

    move v1, v4

    .line 142
    :goto_3
    iget-object v2, p0, Lcom/vino/car3dwall/VehicleProfile;->plates:[Lcom/vino/car3dwall/VehicleProfile$Plate;

    array-length v3, v2

    if-ge v1, v3, :cond_4

    new-instance v3, Lcom/vino/car3dwall/VehicleProfile$Plate;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/vino/car3dwall/VehicleProfile$Plate;-><init>(Lorg/json/JSONObject;)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 144
    :cond_4
    const-string v0, "motions"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v1, v4

    .line 145
    :goto_4
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleProfile;->motions:Ljava/util/List;

    new-instance v3, Lcom/vino/car3dwall/VehicleProfile$Motion;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/vino/car3dwall/VehicleProfile$Motion;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 147
    :cond_5
    new-instance v0, Lcom/vino/car3dwall/VehicleProfile$Lights;

    const-string v1, "lights"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/VehicleProfile$Lights;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile;->lights:Lcom/vino/car3dwall/VehicleProfile$Lights;

    .line 149
    const-string v0, "meshes"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 150
    :goto_5
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v4, v0, :cond_6

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleProfile;->meshes:Ljava/util/List;

    new-instance v1, Lcom/vino/car3dwall/VehicleProfile$Mesh;

    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/vino/car3dwall/VehicleProfile$Mesh;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_6
    return-void
.end method

.method static floats(Lorg/json/JSONArray;)[F
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 155
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    double-to-float v3, v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
