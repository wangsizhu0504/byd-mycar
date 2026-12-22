.class final Lcom/vino/car3dwall/Readings$Query;
.super Ljava/lang/Object;
.source "Readings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Readings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Query"
.end annotation


# instance fields
.field private final atSend:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field diagnosticId:I

.field private final doors:Lorg/json/JSONObject;

.field private final firstPushed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final generation:J

.field final sentMs:J


# direct methods
.method private constructor <init>(JJ)V
    .locals 1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings$Query;->atSend:Ljava/util/Map;

    .line 108
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings$Query;->firstPushed:Ljava/util/Set;

    .line 109
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings$Query;->doors:Lorg/json/JSONObject;

    .line 111
    iput-wide p1, p0, Lcom/vino/car3dwall/Readings$Query;->generation:J

    iput-wide p3, p0, Lcom/vino/car3dwall/Readings$Query;->sentMs:J

    return-void
.end method

.method synthetic constructor <init>(JJLcom/vino/car3dwall/Readings$1;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/vino/car3dwall/Readings$Query;-><init>(JJ)V

    return-void
.end method

.method static synthetic access$100(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Map;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/vino/car3dwall/Readings$Query;->atSend:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$200(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Set;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/vino/car3dwall/Readings$Query;->firstPushed:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$300(Lcom/vino/car3dwall/Readings$Query;)Lorg/json/JSONObject;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/vino/car3dwall/Readings$Query;->doors:Lorg/json/JSONObject;

    return-object p0
.end method


# virtual methods
.method doors()Lorg/json/JSONObject;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/vino/car3dwall/Readings$Query;->doors:Lorg/json/JSONObject;

    return-object v0
.end method

.method keys()Lorg/json/JSONArray;
    .locals 2

    .line 113
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/vino/car3dwall/Readings$Query;->atSend:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method size()I
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/vino/car3dwall/Readings$Query;->atSend:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method
