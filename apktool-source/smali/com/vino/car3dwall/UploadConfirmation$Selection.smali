.class final Lcom/vino/car3dwall/UploadConfirmation$Selection;
.super Ljava/lang/Object;
.source "UploadConfirmation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/UploadConfirmation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Selection"
.end annotation


# instance fields
.field private archive:Lcom/vino/car3dwall/Journal$Archive;

.field final includeVehicleDetails:Z

.field private final prompt:Lcom/vino/car3dwall/UploadConfirmation;

.field private valid:Z


# direct methods
.method constructor <init>(Z)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lcom/vino/car3dwall/UploadConfirmation;

    invoke-direct {v0}, Lcom/vino/car3dwall/UploadConfirmation;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->prompt:Lcom/vino/car3dwall/UploadConfirmation;

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->valid:Z

    .line 26
    iput-boolean p1, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->includeVehicleDetails:Z

    return-void
.end method


# virtual methods
.method archive()Lcom/vino/car3dwall/Journal$Archive;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive:Lcom/vino/car3dwall/Journal$Archive;

    return-object v0
.end method

.method invalidate()V
    .locals 1

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->valid:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive:Lcom/vino/car3dwall/Journal$Archive;

    return-void
.end method

.method prepared(Lcom/vino/car3dwall/Journal$Archive;)Z
    .locals 2

    .line 28
    iget-boolean v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->valid:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive:Lcom/vino/car3dwall/Journal$Archive;

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    iget-boolean v0, p1, Lcom/vino/car3dwall/Journal$Archive;->includeVehicleDetails:Z

    iget-boolean v1, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->includeVehicleDetails:Z

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 29
    :cond_0
    iput-object p1, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive:Lcom/vino/car3dwall/Journal$Archive;

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method prompt()Lcom/vino/car3dwall/UploadConfirmation;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive:Lcom/vino/car3dwall/Journal$Archive;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->prompt:Lcom/vino/car3dwall/UploadConfirmation;

    :goto_0
    return-object v0
.end method

.method take(Lcom/vino/car3dwall/UploadConfirmation;J)Lcom/vino/car3dwall/Journal$Archive;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive:Lcom/vino/car3dwall/Journal$Archive;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->prompt:Lcom/vino/car3dwall/UploadConfirmation;

    if-ne p1, v0, :cond_1

    invoke-virtual {v0, p2, p3}, Lcom/vino/car3dwall/UploadConfirmation;->accepts(J)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 37
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive:Lcom/vino/car3dwall/Journal$Archive;

    .line 38
    invoke-virtual {p0}, Lcom/vino/car3dwall/UploadConfirmation$Selection;->invalidate()V

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
