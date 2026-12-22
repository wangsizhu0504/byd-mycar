.class final Lcom/vino/car3dwall/VehicleCatalog;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# instance fields
.field final defaultModel:Lcom/vino/car3dwall/VehicleEntry;

.field final edition:Ljava/lang/String;

.field final fallbackModel:Lcom/vino/car3dwall/VehicleEntry;

.field final models:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/vino/car3dwall/VehicleEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/res/AssetManager;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "catalog.json"

    invoke-static {p1, v1}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 44
    const-string p1, "edition"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleCatalog;->edition:Ljava/lang/String;

    .line 45
    const-string p1, "models"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 46
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    const/4 v1, 0x0

    .line 47
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 48
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 49
    iget-object v3, p0, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    new-instance v4, Lcom/vino/car3dwall/VehicleEntry;

    const-string v5, "id"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "name"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "prefix"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v5, v6, v2}, Lcom/vino/car3dwall/VehicleEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 51
    :cond_0
    const-string p1, "defaultModel"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->require(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleCatalog;->defaultModel:Lcom/vino/car3dwall/VehicleEntry;

    .line 52
    const-string p1, "fallbackModel"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object p1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    if-nez p1, :cond_2

    goto :goto_2

    .line 53
    :cond_2
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->byId(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object v2

    :goto_2
    iput-object v2, p0, Lcom/vino/car3dwall/VehicleCatalog;->fallbackModel:Lcom/vino/car3dwall/VehicleEntry;

    return-void
.end method

.method private require(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;
    .locals 3

    .line 64
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->byId(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 65
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing catalog model: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method byId(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/vino/car3dwall/VehicleEntry;

    iget-object v2, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method fallback(Lcom/vino/car3dwall/VehicleEntry;)Lcom/vino/car3dwall/VehicleEntry;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleCatalog;->fallbackModel:Lcom/vino/car3dwall/VehicleEntry;

    if-eqz v0, :cond_1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method restore(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;
    .locals 0

    .line 70
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->byId(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleCatalog;->defaultModel:Lcom/vino/car3dwall/VehicleEntry;

    :goto_0
    return-object p1
.end method

.method selectable()Z
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
