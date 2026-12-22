.class final Lcom/vino/car3dwall/Readings$Datum;
.super Ljava/lang/Object;
.source "Readings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Readings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Datum"
.end annotation


# instance fields
.field final hasRaw:Z

.field final hasUnit:Z

.field final parentFault:Z

.field final raw:Ljava/lang/Object;

.field final unit:Ljava/lang/Object;


# direct methods
.method constructor <init>(ZLjava/lang/Object;ZLjava/lang/Object;Z)V
    .locals 0

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 359
    iput-boolean p1, p0, Lcom/vino/car3dwall/Readings$Datum;->hasRaw:Z

    iput-object p2, p0, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    iput-boolean p3, p0, Lcom/vino/car3dwall/Readings$Datum;->hasUnit:Z

    iput-object p4, p0, Lcom/vino/car3dwall/Readings$Datum;->unit:Ljava/lang/Object;

    iput-boolean p5, p0, Lcom/vino/car3dwall/Readings$Datum;->parentFault:Z

    return-void
.end method
