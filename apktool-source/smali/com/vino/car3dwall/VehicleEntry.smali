.class final Lcom/vino/car3dwall/VehicleEntry;
.super Ljava/lang/Object;
.source "VehicleSource.java"


# instance fields
.field final id:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final prefix:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/vino/car3dwall/VehicleEntry;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/vino/car3dwall/VehicleEntry;->prefix:Ljava/lang/String;

    return-void
.end method
