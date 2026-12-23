.class final Lcom/vino/car3dwall/DashboardData;
.super Ljava/lang/Object;
.source "DashboardData.java"


# static fields
.field static final CURRENT:Lcom/vino/car3dwall/DashboardData;


# instance fields
.field final fps:I

.field final gear:Ljava/lang/String;

.field final latencyMs:I

.field final outsideTemp:I

.field final rangeKm:I

.field final rangePercent:I

.field final ready:Z

.field final secondaryRangeKm:I

.field final secondaryRangePercent:I

.field final socPercent:I

.field final speedKmh:F

.field final totalRangeKm:I

.field final weather:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 12
    new-instance v0, Lcom/vino/car3dwall/DashboardData;

    const/4 v12, 0x6

    const-string v13, "\u6674"

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "P"

    const/16 v4, 0x84

    const/16 v5, 0x60

    const/16 v6, 0x1f8

    const/16 v7, 0x24

    const/16 v8, 0x27c

    const/4 v9, 0x7

    const/16 v10, 0x3c

    const/16 v11, 0x60

    invoke-direct/range {v0 .. v13}, Lcom/vino/car3dwall/DashboardData;-><init>(FZLjava/lang/String;IIIIIIIIILjava/lang/String;)V

    sput-object v0, Lcom/vino/car3dwall/DashboardData;->CURRENT:Lcom/vino/car3dwall/DashboardData;

    return-void
.end method

.method private constructor <init>(FZLjava/lang/String;IIIIIIIIILjava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/vino/car3dwall/DashboardData;->speedKmh:F

    .line 40
    iput-boolean p2, p0, Lcom/vino/car3dwall/DashboardData;->ready:Z

    .line 41
    iput-object p3, p0, Lcom/vino/car3dwall/DashboardData;->gear:Ljava/lang/String;

    .line 42
    iput p4, p0, Lcom/vino/car3dwall/DashboardData;->rangeKm:I

    .line 43
    iput p5, p0, Lcom/vino/car3dwall/DashboardData;->rangePercent:I

    .line 44
    iput p6, p0, Lcom/vino/car3dwall/DashboardData;->secondaryRangeKm:I

    .line 45
    iput p7, p0, Lcom/vino/car3dwall/DashboardData;->secondaryRangePercent:I

    .line 46
    iput p8, p0, Lcom/vino/car3dwall/DashboardData;->totalRangeKm:I

    .line 47
    iput p9, p0, Lcom/vino/car3dwall/DashboardData;->latencyMs:I

    .line 48
    iput p10, p0, Lcom/vino/car3dwall/DashboardData;->fps:I

    .line 49
    iput p11, p0, Lcom/vino/car3dwall/DashboardData;->socPercent:I

    .line 50
    iput p12, p0, Lcom/vino/car3dwall/DashboardData;->outsideTemp:I

    .line 51
    iput-object p13, p0, Lcom/vino/car3dwall/DashboardData;->weather:Ljava/lang/String;

    return-void
.end method
