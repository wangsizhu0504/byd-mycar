.class final Lcom/vino/car3dwall/AssetVehicleSource;
.super Ljava/lang/Object;
.source "VehicleSource.java"

# interfaces
.implements Lcom/vino/car3dwall/VehicleSource;


# instance fields
.field private final assets:Landroid/content/res/AssetManager;

.field final model:Lcom/vino/car3dwall/VehicleEntry;


# direct methods
.method constructor <init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/VehicleEntry;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/AssetVehicleSource;->assets:Landroid/content/res/AssetManager;

    iput-object p2, p0, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    return-void
.end method


# virtual methods
.method public open(Lcom/vino/car3dwall/VehicleAsset;I)Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    sget-object v0, Lcom/vino/car3dwall/AssetVehicleSource$1;->$SwitchMap$com$vino$car3dwall$VehicleAsset:[I

    invoke-virtual {p1}, Lcom/vino/car3dwall/VehicleAsset;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 p2, 0x2

    if-eq v0, p2, :cond_2

    const/4 p2, 0x3

    if-eq v0, p2, :cond_1

    const/4 p2, 0x4

    if-ne v0, p2, :cond_0

    .line 96
    iget-object p1, p0, Lcom/vino/car3dwall/AssetVehicleSource;->assets:Landroid/content/res/AssetManager;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v0, v0, Lcom/vino/car3dwall/VehicleEntry;->prefix:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "height.bin"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 97
    :cond_0
    new-instance p2, Ljava/lang/AssertionError;

    invoke-direct {p2, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p2

    .line 95
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/AssetVehicleSource;->assets:Landroid/content/res/AssetManager;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v0, v0, Lcom/vino/car3dwall/VehicleEntry;->prefix:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "shadow.bin"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 94
    :cond_2
    iget-object p1, p0, Lcom/vino/car3dwall/AssetVehicleSource;->assets:Landroid/content/res/AssetManager;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v0, v0, Lcom/vino/car3dwall/VehicleEntry;->prefix:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "geometry.bin"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 93
    :cond_3
    iget-object p1, p0, Lcom/vino/car3dwall/AssetVehicleSource;->assets:Landroid/content/res/AssetManager;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleEntry;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "map"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ".png"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public profile()Lcom/vino/car3dwall/VehicleProfile;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 86
    new-instance v0, Lcom/vino/car3dwall/VehicleProfile;

    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/vino/car3dwall/AssetVehicleSource;->assets:Landroid/content/res/AssetManager;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v4, v4, Lcom/vino/car3dwall/VehicleEntry;->prefix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "profile.json"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/VehicleProfile;-><init>(Lorg/json/JSONObject;)V

    .line 87
    iget-object v1, p0, Lcom/vino/car3dwall/AssetVehicleSource;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    iget-object v2, v0, Lcom/vino/car3dwall/VehicleProfile;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/vino/car3dwall/VehicleProfile;->version:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Mismatched vehicle profile"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
