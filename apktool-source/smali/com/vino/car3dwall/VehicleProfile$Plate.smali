.class final Lcom/vino/car3dwall/VehicleProfile$Plate;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/VehicleProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plate"
.end annotation


# instance fields
.field final height:F

.field final parent:Ljava/lang/String;

.field final pitch:F

.field final pos:[F

.field final width:F

.field final yaw:F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    const-string v0, "pos"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Plate;->pos:[F

    .line 175
    const-string v0, "yaw"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Plate;->yaw:F

    .line 176
    const-string v0, "pitch"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Plate;->pitch:F

    .line 177
    const-string v0, "width"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Plate;->width:F

    .line 178
    const-string v0, "height"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Plate;->height:F

    .line 179
    const-string v0, "parent"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleProfile$Plate;->parent:Ljava/lang/String;

    return-void
.end method
