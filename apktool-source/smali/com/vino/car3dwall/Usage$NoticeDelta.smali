.class final Lcom/vino/car3dwall/Usage$NoticeDelta;
.super Ljava/lang/Object;
.source "Usage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Usage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NoticeDelta"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final level:Ljava/lang/String;

.field final values:[J


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    sget-object v0, Lcom/vino/car3dwall/Usage;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    .line 25
    iput-object p1, p0, Lcom/vino/car3dwall/Usage$NoticeDelta;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/vino/car3dwall/Usage$NoticeDelta;->level:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method events()J
    .locals 5

    .line 26
    iget-object v0, p0, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    const/4 v1, 0x5

    aget-wide v1, v0, v1

    const/4 v3, 0x6

    aget-wide v3, v0, v3

    add-long/2addr v1, v3

    const/4 v3, 0x7

    aget-wide v3, v0, v3

    add-long/2addr v1, v3

    return-wide v1
.end method
