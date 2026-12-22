.class interface abstract Lcom/vino/car3dwall/VehicleSource;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# virtual methods
.method public abstract open(Lcom/vino/car3dwall/VehicleAsset;I)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract profile()Lcom/vino/car3dwall/VehicleProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation
.end method
