.class final Lcom/vino/car3dwall/VehicleProfile$Lights;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/VehicleProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Lights"
.end annotation


# instance fields
.field final beamOrigins:[F

.field final halos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/vino/car3dwall/VehicleProfile$Halo;",
            ">;"
        }
    .end annotation
.end field

.field final weatherLamp:[F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 230
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Lights;->beamOrigins:[F

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Lights;->halos:Ljava/util/List;

    .line 234
    const-string v0, "beamOrigins"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    .line 236
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v3}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v3

    .line 237
    iget-object v4, p0, Lcom/vino/car3dwall/VehicleProfile$Lights;->beamOrigins:[F

    mul-int/lit8 v5, v2, 0x3

    const/4 v6, 0x3

    invoke-static {v3, v1, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 239
    :cond_0
    const-string v0, "weatherLamp"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Lights;->weatherLamp:[F

    .line 240
    const-string v0, "halos"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 241
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Lights;->halos:Ljava/util/List;

    new-instance v2, Lcom/vino/car3dwall/VehicleProfile$Halo;

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/vino/car3dwall/VehicleProfile$Halo;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
