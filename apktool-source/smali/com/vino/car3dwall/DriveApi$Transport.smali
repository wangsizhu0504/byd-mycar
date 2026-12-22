.class interface abstract Lcom/vino/car3dwall/DriveApi$Transport;
.super Ljava/lang/Object;
.source "DriveApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Transport"
.end annotation


# virtual methods
.method public abstract post(Ljava/lang/String;Ljava/lang/String;[B)Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation
.end method
