.class final Lcom/vino/car3dwall/DriveApi$Update;
.super Ljava/lang/Object;
.source "DriveApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/DriveApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Update"
.end annotation


# instance fields
.field final url:Ljava/lang/String;

.field final version:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/DriveApi$Update;->version:Ljava/lang/String;

    iput-object p2, p0, Lcom/vino/car3dwall/DriveApi$Update;->url:Ljava/lang/String;

    return-void
.end method
