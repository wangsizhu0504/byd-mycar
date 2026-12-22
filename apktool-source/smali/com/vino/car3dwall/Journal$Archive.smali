.class final Lcom/vino/car3dwall/Journal$Archive;
.super Ljava/lang/Object;
.source "Journal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Journal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Archive"
.end annotation


# instance fields
.field final firstActiveMs:J

.field final gzip:[B

.field final hash:Ljava/lang/String;

.field final includeVehicleDetails:Z

.field final lastActiveMs:J

.field final seconds:I


# direct methods
.method constructor <init>([BJJLjava/lang/String;Z)V
    .locals 0

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    iput-object p1, p0, Lcom/vino/car3dwall/Journal$Archive;->gzip:[B

    iput-wide p2, p0, Lcom/vino/car3dwall/Journal$Archive;->firstActiveMs:J

    iput-wide p4, p0, Lcom/vino/car3dwall/Journal$Archive;->lastActiveMs:J

    sub-long/2addr p4, p2

    const-wide/16 p1, 0x3e8

    .line 127
    div-long/2addr p4, p1

    long-to-int p1, p4

    iput p1, p0, Lcom/vino/car3dwall/Journal$Archive;->seconds:I

    iput-object p6, p0, Lcom/vino/car3dwall/Journal$Archive;->hash:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/vino/car3dwall/Journal$Archive;->includeVehicleDetails:Z

    return-void
.end method
