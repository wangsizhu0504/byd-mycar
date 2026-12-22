.class final Lcom/vino/car3dwall/VehicleProfile$Halo;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/VehicleProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Halo"
.end annotation


# instance fields
.field final kind:I

.field final parent:Ljava/lang/String;

.field final pos:[F

.field final side:I

.field final size:F

.field final turnMask:I

.field final turnPos:[F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    const-string v0, "pos"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Halo;->pos:[F

    .line 220
    const-string v0, "turnPos"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleProfile;->floats(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Halo;->turnPos:[F

    .line 221
    const-string v0, "kind"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Halo;->kind:I

    .line 222
    const-string v0, "side"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Halo;->side:I

    .line 223
    const-string v0, "size"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/vino/car3dwall/VehicleProfile$Halo;->size:F

    .line 224
    const-string v0, "parent"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleProfile$Halo;->parent:Ljava/lang/String;

    .line 225
    const-string v0, "turnMask"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/VehicleProfile$Halo;->turnMask:I

    return-void
.end method
