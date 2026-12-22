.class final Lcom/vino/car3dwall/FrameStats;
.super Ljava/lang/Object;
.source "FrameStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/FrameStats$Group;
    }
.end annotation


# static fields
.field private static final HOSTS:[Ljava/lang/String;

.field static final INERTIA:I = 0x6

.field private static final LIMITS:[I

.field private static final MODES:[Ljava/lang/String;

.field static final PANEL:I = 0x5


# instance fields
.field private lastPresent:J

.field private final local:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/vino/car3dwall/FrameStats$Group;",
            ">;"
        }
    .end annotation
.end field

.field private previous:Lcom/vino/car3dwall/FrameStats$Group;

.field private start:J

.field private final windows:[Lcom/vino/car3dwall/FrameStats$Group;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 8
    const-string v5, "panel"

    const-string v6, "inertia"

    const-string v0, "idle"

    const-string v1, "motion"

    const-string v2, "weather"

    const-string v3, "vehicle"

    const-string v4, "loading"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/FrameStats;->MODES:[Ljava/lang/String;

    .line 9
    const-string v0, "viewer"

    const-string v1, "preview"

    const-string v2, "wallpaper"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/FrameStats;->HOSTS:[Ljava/lang/String;

    const/16 v0, 0x17

    .line 10
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/vino/car3dwall/FrameStats;->LIMITS:[I

    return-void

    :array_0
    .array-data 4
        0x8
        0xc
        0x10
        0x14
        0x16
        0x19
        0x1e
        0x22
        0x28
        0x32
        0x3c
        0x43
        0x50
        0x64
        0x78
        0x96
        0xc8
        0xfa
        0x14d
        0x1f4
        0x2ee
        0x3e8
        0x7fffffff
    .end array-data
.end method

.method constructor <init>(Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/vino/car3dwall/FrameStats$Group;",
            ">;)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    sget-object v0, Lcom/vino/car3dwall/FrameStats;->MODES:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Lcom/vino/car3dwall/FrameStats$Group;

    iput-object v0, p0, Lcom/vino/car3dwall/FrameStats;->windows:[Lcom/vino/car3dwall/FrameStats$Group;

    const-wide/16 v0, -0x1

    .line 13
    iput-wide v0, p0, Lcom/vino/car3dwall/FrameStats;->start:J

    .line 16
    iput-object p1, p0, Lcom/vino/car3dwall/FrameStats;->local:Ljava/util/function/Consumer;

    return-void
.end method

.method static synthetic access$000()[I
    .locals 1

    .line 6
    sget-object v0, Lcom/vino/car3dwall/FrameStats;->LIMITS:[I

    return-object v0
.end method

.method static synthetic access$100()[Ljava/lang/String;
    .locals 1

    .line 6
    sget-object v0, Lcom/vino/car3dwall/FrameStats;->MODES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()[Ljava/lang/String;
    .locals 1

    .line 6
    sget-object v0, Lcom/vino/car3dwall/FrameStats;->HOSTS:[Ljava/lang/String;

    return-object v0
.end method

.method private flushWindows()V
    .locals 3

    const/4 v0, 0x0

    .line 91
    :goto_0
    iget-object v1, p0, Lcom/vino/car3dwall/FrameStats;->windows:[Lcom/vino/car3dwall/FrameStats$Group;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 92
    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/vino/car3dwall/FrameStats;->local:Ljava/util/function/Consumer;

    invoke-interface {v2, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 93
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/FrameStats;->windows:[Lcom/vino/car3dwall/FrameStats$Group;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v0, -0x1

    .line 95
    iput-wide v0, p0, Lcom/vino/car3dwall/FrameStats;->start:J

    return-void
.end method


# virtual methods
.method finish()V
    .locals 1

    .line 97
    invoke-direct {p0}, Lcom/vino/car3dwall/FrameStats;->flushWindows()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/vino/car3dwall/FrameStats;->previous:Lcom/vino/car3dwall/FrameStats$Group;

    return-void
.end method

.method frame(JJJIIIZLjava/lang/String;ZIZIIZ)V
    .locals 20

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    const-wide/16 v18, 0x0

    .line 55
    invoke-virtual/range {v0 .. v19}, Lcom/vino/car3dwall/FrameStats;->frame(JJJIIIZLjava/lang/String;ZIZIIZJ)V

    return-void
.end method

.method frame(JJJIIIZLjava/lang/String;ZIZIIZJ)V
    .locals 22

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p5

    move/from16 v13, p7

    move/from16 v14, p8

    move/from16 v15, p9

    .line 59
    iget-wide v5, v0, Lcom/vino/car3dwall/FrameStats;->start:J

    const-wide/16 v11, 0x0

    cmp-long v5, v5, v11

    if-gez v5, :cond_0

    iput-wide v1, v0, Lcom/vino/car3dwall/FrameStats;->start:J

    :cond_0
    const/4 v5, 0x2

    const/16 v16, 0x0

    if-ne v13, v5, :cond_1

    move/from16 v17, p16

    goto :goto_0

    :cond_1
    move/from16 v17, v16

    .line 61
    :goto_0
    iget-object v5, v0, Lcom/vino/car3dwall/FrameStats;->windows:[Lcom/vino/car3dwall/FrameStats$Group;

    aget-object v10, v5, v13

    if-eqz v10, :cond_2

    move-object v5, v10

    move-object/from16 v6, p11

    move/from16 v7, p12

    move/from16 v8, p13

    move/from16 v9, p14

    move-object v15, v10

    move/from16 v10, p15

    move-wide v1, v11

    move/from16 v11, p7

    move/from16 v12, v17

    .line 62
    invoke-virtual/range {v5 .. v12}, Lcom/vino/car3dwall/FrameStats$Group;->matches(Ljava/lang/String;ZIZIII)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_1

    :cond_2
    move-object v15, v10

    move-wide v1, v11

    :goto_1
    if-eqz v15, :cond_3

    .line 63
    iget-object v5, v0, Lcom/vino/car3dwall/FrameStats;->local:Ljava/util/function/Consumer;

    invoke-interface {v5, v15}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 64
    :cond_3
    iget-object v15, v0, Lcom/vino/car3dwall/FrameStats;->windows:[Lcom/vino/car3dwall/FrameStats$Group;

    new-instance v18, Lcom/vino/car3dwall/FrameStats$Group;

    move-object/from16 v5, v18

    move-object/from16 v6, p11

    move/from16 v7, p12

    move/from16 v8, p13

    move/from16 v9, p14

    move/from16 v10, p15

    move/from16 v11, p7

    move/from16 v12, v17

    invoke-direct/range {v5 .. v12}, Lcom/vino/car3dwall/FrameStats$Group;-><init>(Ljava/lang/String;ZIZIII)V

    aput-object v18, v15, v13

    move-object/from16 v15, v18

    :cond_4
    const-wide/16 v18, 0x96

    const-wide/16 v20, 0x1

    if-eqz v13, :cond_7

    const/4 v5, 0x4

    if-eq v13, v5, :cond_7

    .line 66
    iget-object v5, v0, Lcom/vino/car3dwall/FrameStats;->previous:Lcom/vino/car3dwall/FrameStats$Group;

    if-eqz v5, :cond_7

    move-object/from16 v6, p11

    move/from16 v7, p12

    move/from16 v8, p13

    move/from16 v9, p14

    move/from16 v10, p15

    move/from16 v11, p7

    move/from16 v12, v17

    invoke-virtual/range {v5 .. v12}, Lcom/vino/car3dwall/FrameStats$Group;->matches(Ljava/lang/String;ZIZIII)Z

    move-result v5

    if-eqz v5, :cond_7

    iget-wide v5, v0, Lcom/vino/car3dwall/FrameStats;->lastPresent:J

    cmp-long v7, v3, v5

    if-lez v7, :cond_7

    sub-long v5, v3, v5

    .line 68
    iget-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->intervals:J

    add-long v7, v7, v20

    iput-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->intervals:J

    iget-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->active:J

    add-long/2addr v7, v5

    iput-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->active:J

    .line 69
    iget-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->gapMax:J

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->gapMax:J

    cmp-long v7, v5, v18

    if-lez v7, :cond_5

    .line 70
    iget-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->gapOver150:J

    add-long v7, v7, v20

    iput-wide v7, v15, Lcom/vino/car3dwall/FrameStats$Group;->gapOver150:J

    :cond_5
    move/from16 v7, v16

    .line 72
    :goto_2
    sget-object v8, Lcom/vino/car3dwall/FrameStats;->LIMITS:[I

    array-length v9, v8

    add-int/lit8 v9, v9, -0x1

    if-ge v7, v9, :cond_6

    aget v8, v8, v7

    int-to-long v8, v8

    cmp-long v8, v5, v8

    if-lez v8, :cond_6

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 73
    :cond_6
    iget-object v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->gaps:[J

    aget-wide v8, v5, v7

    add-long v8, v8, v20

    aput-wide v8, v5, v7

    .line 75
    :cond_7
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->drawCpuNs:J

    move-wide/from16 v7, p18

    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    add-long/2addr v5, v1

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->drawCpuNs:J

    .line 76
    iput-object v15, v0, Lcom/vino/car3dwall/FrameStats;->previous:Lcom/vino/car3dwall/FrameStats$Group;

    iput-wide v3, v0, Lcom/vino/car3dwall/FrameStats;->lastPresent:J

    sub-long v1, v3, p1

    .line 78
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->n:J

    add-long v5, v5, v20

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->n:J

    iput v14, v15, Lcom/vino/car3dwall/FrameStats$Group;->w:I

    move/from16 v5, p9

    iput v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->h:I

    invoke-virtual {v15, v14, v5}, Lcom/vino/car3dwall/FrameStats$Group;->size(II)V

    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->total:J

    add-long/2addr v5, v1

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->total:J

    .line 79
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->max:J

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->max:J

    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->swap:J

    sub-long v7, v3, p3

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->swap:J

    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->swapTotal:J

    add-long/2addr v5, v7

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->swapTotal:J

    const-wide/16 v5, 0x22

    cmp-long v5, v1, v5

    if-lez v5, :cond_8

    .line 80
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->slow:J

    add-long v5, v5, v20

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->slow:J

    :cond_8
    const-wide/16 v5, 0x43

    cmp-long v5, v1, v5

    if-lez v5, :cond_9

    .line 81
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->severe:J

    add-long v5, v5, v20

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->severe:J

    :cond_9
    cmp-long v5, v1, v18

    if-lez v5, :cond_a

    .line 82
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->freeze:J

    add-long v5, v5, v20

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->freeze:J

    :cond_a
    if-eqz p10, :cond_b

    .line 83
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->compact:J

    add-long v5, v5, v20

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->compact:J

    :cond_b
    if-eqz p17, :cond_c

    .line 84
    iget-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->drops:J

    add-long v5, v5, v20

    iput-wide v5, v15, Lcom/vino/car3dwall/FrameStats$Group;->drops:J

    :cond_c
    move/from16 v5, v16

    .line 86
    :goto_3
    sget-object v6, Lcom/vino/car3dwall/FrameStats;->LIMITS:[I

    array-length v7, v6

    add-int/lit8 v7, v7, -0x1

    if-ge v5, v7, :cond_d

    aget v6, v6, v5

    int-to-long v6, v6

    cmp-long v6, v1, v6

    if-lez v6, :cond_d

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 87
    :cond_d
    iget-object v1, v15, Lcom/vino/car3dwall/FrameStats$Group;->hist:[J

    aget-wide v6, v1, v5

    add-long v6, v6, v20

    aput-wide v6, v1, v5

    .line 88
    iget-wide v1, v0, Lcom/vino/car3dwall/FrameStats;->start:J

    sub-long v1, v3, v1

    const-wide/16 v3, 0x1388

    cmp-long v1, v1, v3

    if-ltz v1, :cond_e

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/FrameStats;->flushWindows()V

    :cond_e
    return-void
.end method
