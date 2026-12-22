.class final Lcom/vino/car3dwall/Usage;
.super Ljava/lang/Object;
.source "Usage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Usage$Batch;,
        Lcom/vino/car3dwall/Usage$NoticeDelta;
    }
.end annotation


# static fields
.field private static final ACTIVE_MS:J = 0x7530L

.field static final BUTTON_CLICKS:I = 0xb

.field static final DOWNLOAD_CLICKS:I = 0x9

.field private static final IDLE_AFTER_MS:J = 0xea60L

.field private static final IDLE_MS:J = 0x493e0L

.field static final IMAGE_CLICKS:I = 0xa

.field static final KEYS:[Ljava/lang/String;

.field static final NOTICE_CLICKS:I = 0x6

.field static final NOTICE_CLOSES:I = 0x7

.field static final NOTICE_IMPRESSIONS:I = 0x5

.field static final NOTICE_KEYS:[I

.field static final OPENS:I = 0x0

.field static final ROTATIONS:I = 0x2

.field static final SETTINGS:I = 0x3

.field static final TYRES:I = 0x4

.field static final UPDATE_CHECKS:I = 0x8

.field static final WALLPAPERS:I = 0x1


# instance fields
.field private final attributes:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field final counts:[J

.field private earliest:J

.field private failures:I

.field private force:Z

.field private inFlight:Z

.field private lastInteractionAt:J

.field private lastSuccessAt:J

.field private launched:Z

.field millis:J

.field final notices:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/vino/car3dwall/Usage$NoticeDelta;",
            ">;"
        }
    .end annotation
.end field

.field private pending:Lcom/vino/car3dwall/Usage$Batch;

.field private pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

.field private retryAt:J

.field private seq:I

.field private final session:Ljava/lang/String;

.field private since:J


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 19
    const-string v10, "image_clicks"

    const-string v11, "button_clicks"

    const-string v0, "opens"

    const-string v1, "wallpapers"

    const-string v2, "rotations"

    const-string v3, "settings"

    const-string v4, "tyres"

    const-string v5, "notice_impressions"

    const-string v6, "notice_clicks"

    const-string v7, "notice_closes"

    const-string v8, "update_checks"

    const-string v9, "download_clicks"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Usage;->KEYS:[Ljava/lang/String;

    const/16 v0, 0xa

    const/16 v1, 0xb

    const/4 v2, 0x5

    const/4 v3, 0x6

    const/4 v4, 0x7

    .line 21
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Usage;->NOTICE_KEYS:[I

    return-void
.end method

.method constructor <init>(Ljava/util/function/Supplier;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    .line 87
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Usage;->session:Ljava/lang/String;

    .line 88
    sget-object v0, Lcom/vino/car3dwall/Usage;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/vino/car3dwall/Usage;->counts:[J

    const-wide/16 v0, -0x1

    .line 90
    iput-wide v0, p0, Lcom/vino/car3dwall/Usage;->since:J

    .line 85
    iput-object p1, p0, Lcom/vino/car3dwall/Usage;->attributes:Ljava/util/function/Supplier;

    return-void
.end method

.method private events()J
    .locals 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    .line 132
    iget-object v3, p0, Lcom/vino/car3dwall/Usage;->counts:[J

    aget-wide v4, v3, v2

    add-long/2addr v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 133
    :cond_0
    iget-object v2, p0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/vino/car3dwall/Usage$NoticeDelta;

    invoke-virtual {v3}, Lcom/vino/car3dwall/Usage$NoticeDelta;->events()J

    move-result-wide v3

    add-long/2addr v0, v3

    goto :goto_1

    :cond_1
    return-wide v0
.end method

.method private nonempty()Z
    .locals 4

    .line 136
    iget-wide v0, p0, Lcom/vino/car3dwall/Usage;->millis:J

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/Usage;->events()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private snapshot()Lcom/vino/car3dwall/Usage$Batch;
    .locals 10

    .line 139
    iget-object v0, p0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vino/car3dwall/Usage$NoticeDelta;

    iput-object v0, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    .line 140
    iget-object v0, p0, Lcom/vino/car3dwall/Usage;->attributes:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 141
    iget-object v1, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    if-eqz v1, :cond_0

    .line 142
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 143
    iget-object v0, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    iget-object v0, v0, Lcom/vino/car3dwall/Usage$NoticeDelta;->id:Ljava/lang/String;

    const-string v2, "notice_id"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    iget-object v0, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    iget-object v0, v0, Lcom/vino/car3dwall/Usage$NoticeDelta;->level:Ljava/lang/String;

    const-string v2, "notice_level"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v9, v1

    goto :goto_0

    :cond_0
    move-object v9, v0

    .line 146
    :goto_0
    new-instance v0, Lcom/vino/car3dwall/Usage$Batch;

    iget-object v4, p0, Lcom/vino/car3dwall/Usage;->session:Ljava/lang/String;

    iget v1, p0, Lcom/vino/car3dwall/Usage;->seq:I

    add-int/lit8 v5, v1, 0x1

    iput v5, p0, Lcom/vino/car3dwall/Usage;->seq:I

    iget-wide v1, p0, Lcom/vino/car3dwall/Usage;->millis:J

    const-wide/16 v6, 0x3e8

    div-long v6, v1, v6

    iget-object v8, p0, Lcom/vino/car3dwall/Usage;->counts:[J

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, Lcom/vino/car3dwall/Usage$Batch;-><init>(Ljava/lang/String;IJ[JLjava/util/Map;)V

    .line 147
    iget-object v1, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    if-eqz v1, :cond_1

    .line 148
    sget-object v1, Lcom/vino/car3dwall/Usage;->NOTICE_KEYS:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget v4, v1, v3

    iget-object v5, v0, Lcom/vino/car3dwall/Usage$Batch;->counts:[J

    iget-object v6, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    iget-object v6, v6, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    aget-wide v7, v6, v4

    aput-wide v7, v5, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-object v0
.end method


# virtual methods
.method accrue(J)V
    .locals 4

    .line 100
    iget-wide v0, p0, Lcom/vino/car3dwall/Usage;->since:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    iget-wide v2, p0, Lcom/vino/car3dwall/Usage;->millis:J

    sub-long v0, p1, v0

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/vino/car3dwall/Usage;->millis:J

    iput-wide p1, p0, Lcom/vino/car3dwall/Usage;->since:J

    :cond_0
    return-void
.end method

.method complete(JZ)V
    .locals 8

    const/4 v0, 0x0

    .line 178
    iput-boolean v0, p0, Lcom/vino/car3dwall/Usage;->inFlight:Z

    const/4 v1, 0x1

    if-nez p3, :cond_1

    .line 180
    iget p3, p0, Lcom/vino/car3dwall/Usage;->failures:I

    const/4 v0, 0x3

    if-lt p3, v0, :cond_0

    const-wide/32 v2, 0x48828

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x7530

    shl-long/2addr v2, p3

    :goto_0
    add-int/2addr p3, v1

    .line 181
    iput p3, p0, Lcom/vino/car3dwall/Usage;->failures:I

    .line 182
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object p3

    const-wide/16 v0, 0xbb9

    invoke-virtual {p3, v0, v1}, Ljava/util/concurrent/ThreadLocalRandom;->nextLong(J)J

    move-result-wide v0

    add-long/2addr v2, v0

    const-wide/32 v0, 0x493e0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/vino/car3dwall/Usage;->retryAt:J

    return-void

    .line 185
    :cond_1
    iget-wide v2, p0, Lcom/vino/car3dwall/Usage;->millis:J

    iget-object p3, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    iget-wide v4, p3, Lcom/vino/car3dwall/Usage$Batch;->seconds:J

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/vino/car3dwall/Usage;->millis:J

    move p3, v0

    .line 186
    :goto_1
    iget-object v2, p0, Lcom/vino/car3dwall/Usage;->counts:[J

    array-length v3, v2

    if-ge p3, v3, :cond_6

    const/4 v3, 0x5

    if-lt p3, v3, :cond_2

    const/4 v3, 0x7

    if-le p3, v3, :cond_3

    :cond_2
    const/16 v3, 0xa

    if-lt p3, v3, :cond_4

    :cond_3
    move v3, v1

    goto :goto_2

    :cond_4
    move v3, v0

    .line 188
    :goto_2
    iget-object v4, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    if-eqz v4, :cond_5

    if-eqz v3, :cond_5

    iget-object v2, v4, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    aget-wide v3, v2, p3

    iget-object v5, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    iget-object v5, v5, Lcom/vino/car3dwall/Usage$Batch;->counts:[J

    aget-wide v6, v5, p3

    sub-long/2addr v3, v6

    aput-wide v3, v2, p3

    goto :goto_3

    .line 189
    :cond_5
    aget-wide v3, v2, p3

    iget-object v5, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    iget-object v5, v5, Lcom/vino/car3dwall/Usage$Batch;->counts:[J

    aget-wide v6, v5, p3

    sub-long/2addr v3, v6

    aput-wide v3, v2, p3

    :goto_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 191
    :cond_6
    iget-object p3, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-eqz p3, :cond_8

    .line 192
    invoke-virtual {p3}, Lcom/vino/car3dwall/Usage$NoticeDelta;->events()J

    move-result-wide v5

    cmp-long p3, v5, v2

    if-nez p3, :cond_7

    iget-object p3, p0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {p3}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 193
    :cond_7
    iput-object v4, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;

    .line 195
    :cond_8
    iput-object v4, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    .line 196
    iput v0, p0, Lcom/vino/car3dwall/Usage;->failures:I

    const-wide/16 v4, 0x1388

    add-long/2addr v4, p1

    .line 197
    iput-wide v4, p0, Lcom/vino/car3dwall/Usage;->earliest:J

    .line 198
    iput-wide p1, p0, Lcom/vino/car3dwall/Usage;->lastSuccessAt:J

    .line 199
    iget-wide p1, p0, Lcom/vino/car3dwall/Usage;->since:J

    cmp-long p1, p1, v2

    if-gez p1, :cond_9

    iput-boolean v1, p0, Lcom/vino/car3dwall/Usage;->force:Z

    :cond_9
    return-void
.end method

.method due(J)J
    .locals 16

    move-object/from16 v0, p0

    .line 153
    invoke-virtual/range {p0 .. p2}, Lcom/vino/car3dwall/Usage;->accrue(J)V

    .line 154
    iget-boolean v1, v0, Lcom/vino/car3dwall/Usage;->inFlight:Z

    const-wide v2, 0x7fffffffffffffffL

    if-eqz v1, :cond_0

    return-wide v2

    .line 155
    :cond_0
    iget-object v1, v0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    if-eqz v1, :cond_1

    iget-wide v1, v0, Lcom/vino/car3dwall/Usage;->retryAt:J

    return-wide v1

    .line 156
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Usage;->events()J

    move-result-wide v4

    .line 157
    iget-wide v6, v0, Lcom/vino/car3dwall/Usage;->lastInteractionAt:J

    sub-long v6, p1, v6

    const-wide/32 v8, 0xea60

    cmp-long v1, v6, v8

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ltz v1, :cond_2

    move v1, v6

    goto :goto_0

    :cond_2
    move v1, v7

    .line 158
    :goto_0
    iget-object v8, v0, Lcom/vino/car3dwall/Usage;->counts:[J

    const/4 v9, 0x5

    aget-wide v10, v8, v9

    .line 159
    iget-object v8, v0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/vino/car3dwall/Usage$NoticeDelta;

    iget-object v12, v12, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    aget-wide v13, v12, v9

    add-long/2addr v10, v13

    goto :goto_1

    .line 160
    :cond_3
    iget-wide v8, v0, Lcom/vino/car3dwall/Usage;->lastSuccessAt:J

    if-eqz v1, :cond_4

    cmp-long v1, v4, v10

    if-nez v1, :cond_4

    const-wide/32 v10, 0x493e0

    goto :goto_2

    :cond_4
    const-wide/16 v10, 0x7530

    :goto_2
    add-long/2addr v8, v10

    .line 161
    iget-wide v10, v0, Lcom/vino/car3dwall/Usage;->millis:J

    const-wide/16 v12, 0x3e8

    cmp-long v1, v10, v12

    const-wide/16 v14, 0x0

    if-gez v1, :cond_6

    cmp-long v1, v4, v14

    if-nez v1, :cond_6

    .line 162
    iput-boolean v7, v0, Lcom/vino/car3dwall/Usage;->force:Z

    .line 163
    iget-wide v4, v0, Lcom/vino/car3dwall/Usage;->since:J

    cmp-long v1, v4, v14

    if-gez v1, :cond_5

    return-wide v2

    :cond_5
    add-long v1, p1, v12

    sub-long/2addr v1, v10

    .line 164
    invoke-static {v8, v9, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    return-wide v1

    .line 166
    :cond_6
    iget-boolean v1, v0, Lcom/vino/car3dwall/Usage;->force:Z

    if-eqz v1, :cond_7

    return-wide p1

    .line 167
    :cond_7
    iget-object v1, v0, Lcom/vino/car3dwall/Usage;->counts:[J

    aget-wide v2, v1, v7

    cmp-long v1, v2, v14

    if-gtz v1, :cond_9

    const-wide/16 v1, 0x14

    cmp-long v1, v4, v1

    if-gez v1, :cond_9

    iget-object v1, v0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    if-le v1, v6, :cond_8

    goto :goto_3

    .line 168
    :cond_8
    iget-wide v1, v0, Lcom/vino/car3dwall/Usage;->earliest:J

    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    return-wide v1

    .line 167
    :cond_9
    :goto_3
    iget-wide v1, v0, Lcom/vino/car3dwall/Usage;->earliest:J

    return-wide v1
.end method

.method event(I)V
    .locals 5

    if-nez p1, :cond_1

    .line 125
    iget-boolean v0, p0, Lcom/vino/car3dwall/Usage;->launched:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 126
    iput-boolean v0, p0, Lcom/vino/car3dwall/Usage;->launched:Z

    .line 128
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Usage;->counts:[J

    aget-wide v1, v0, p1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    aput-wide v1, v0, p1

    return-void
.end method

.method frozen()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/vino/car3dwall/Usage$Batch;->checkpoint()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method interaction(J)Z
    .locals 4

    .line 110
    iget-wide v0, p0, Lcom/vino/car3dwall/Usage;->lastInteractionAt:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 111
    :goto_0
    iput-wide p1, p0, Lcom/vino/car3dwall/Usage;->lastInteractionAt:J

    return v0
.end method

.method notice(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5

    .line 115
    iget-object v0, p0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vino/car3dwall/Usage$NoticeDelta;

    if-eqz v0, :cond_0

    .line 116
    iget-object v1, v0, Lcom/vino/car3dwall/Usage$NoticeDelta;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/vino/car3dwall/Usage$NoticeDelta;->level:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 117
    :cond_0
    new-instance v0, Lcom/vino/car3dwall/Usage$NoticeDelta;

    invoke-direct {v0, p1, p2}, Lcom/vino/car3dwall/Usage$NoticeDelta;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iget-object p1, p0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 120
    :cond_1
    iget-object p1, v0, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    aget-wide v1, p1, p3

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    aput-wide v1, p1, p3

    const/16 p1, 0xa

    if-eq p3, p1, :cond_2

    const/16 p1, 0xb

    if-ne p3, p1, :cond_3

    .line 121
    :cond_2
    iget-object p1, v0, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    const/4 p2, 0x6

    aget-wide v0, p1, p2

    add-long/2addr v0, v3

    aput-wide v0, p1, p2

    :cond_3
    return-void
.end method

.method restoreFrozen(Ljava/lang/String;)V
    .locals 10

    .line 69
    const-string v0, "notice_id"

    if-nez p1, :cond_0

    return-void

    .line 71
    :cond_0
    :try_start_0
    new-instance v1, Lcom/vino/car3dwall/Usage$Batch;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {v1, v2, p1}, Lcom/vino/car3dwall/Usage$Batch;-><init>(Lorg/json/JSONObject;Lcom/vino/car3dwall/Usage$1;)V

    .line 72
    iget-wide v2, v1, Lcom/vino/car3dwall/Usage$Batch;->seconds:J

    iget-wide v4, p0, Lcom/vino/car3dwall/Usage;->millis:J

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-gtz v2, :cond_c

    iget-wide v2, v1, Lcom/vino/car3dwall/Usage$Batch;->seconds:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    goto :goto_4

    .line 73
    :cond_1
    iget-object v2, v1, Lcom/vino/car3dwall/Usage$Batch;->attributes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p1, p0, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/vino/car3dwall/Usage$NoticeDelta;

    .line 74
    :cond_2
    iget-object v2, v1, Lcom/vino/car3dwall/Usage$Batch;->attributes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz p1, :cond_3

    iget-object v2, p1, Lcom/vino/car3dwall/Usage$NoticeDelta;->id:Ljava/lang/String;

    iget-object v3, v1, Lcom/vino/car3dwall/Usage$Batch;->attributes:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    return-void

    :cond_4
    const/4 v0, 0x0

    move v2, v0

    .line 75
    :goto_0
    iget-object v3, p0, Lcom/vino/car3dwall/Usage;->counts:[J

    array-length v6, v3

    if-ge v2, v6, :cond_b

    const/4 v6, 0x5

    if-lt v2, v6, :cond_5

    const/4 v6, 0x7

    if-le v2, v6, :cond_6

    :cond_5
    const/16 v6, 0xa

    if-lt v2, v6, :cond_7

    :cond_6
    const/4 v6, 0x1

    goto :goto_1

    :cond_7
    move v6, v0

    :goto_1
    if-eqz p1, :cond_8

    if-eqz v6, :cond_8

    .line 77
    iget-object v3, p1, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    aget-wide v6, v3, v2

    goto :goto_2

    :cond_8
    aget-wide v6, v3, v2

    .line 78
    :goto_2
    iget-object v3, v1, Lcom/vino/car3dwall/Usage$Batch;->counts:[J

    aget-wide v8, v3, v2

    cmp-long v3, v8, v4

    if-ltz v3, :cond_a

    iget-object v3, v1, Lcom/vino/car3dwall/Usage$Batch;->counts:[J

    aget-wide v8, v3, v2

    cmp-long v3, v8, v6

    if-lez v3, :cond_9

    goto :goto_3

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_a
    :goto_3
    return-void

    .line 80
    :cond_b
    iput-object v1, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    iput-object p1, p0, Lcom/vino/car3dwall/Usage;->pendingNotice:Lcom/vino/car3dwall/Usage$NoticeDelta;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    nop

    :catch_0
    :cond_c
    :goto_4
    return-void
.end method

.method start(J)V
    .locals 0

    .line 96
    iput-wide p1, p0, Lcom/vino/car3dwall/Usage;->lastInteractionAt:J

    iput-wide p1, p0, Lcom/vino/car3dwall/Usage;->lastSuccessAt:J

    .line 97
    iget-object p1, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/vino/car3dwall/Usage;->nonempty()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/vino/car3dwall/Usage;->snapshot()Lcom/vino/car3dwall/Usage$Batch;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    :cond_0
    return-void
.end method

.method take(J)Lcom/vino/car3dwall/Usage$Batch;
    .locals 2

    .line 171
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/Usage;->due(J)J

    move-result-wide v0

    cmp-long p1, v0, p1

    if-lez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 172
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/Usage;->snapshot()Lcom/vino/car3dwall/Usage$Batch;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    :cond_1
    const/4 p1, 0x1

    .line 173
    iput-boolean p1, p0, Lcom/vino/car3dwall/Usage;->inFlight:Z

    const/4 p1, 0x0

    .line 174
    iput-boolean p1, p0, Lcom/vino/car3dwall/Usage;->force:Z

    .line 175
    iget-object p1, p0, Lcom/vino/car3dwall/Usage;->pending:Lcom/vino/car3dwall/Usage$Batch;

    return-object p1
.end method

.method visible(JZ)V
    .locals 2

    .line 104
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/Usage;->accrue(J)V

    if-eqz p3, :cond_0

    move-wide v0, p1

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    .line 105
    :goto_0
    iput-wide v0, p0, Lcom/vino/car3dwall/Usage;->since:J

    if-eqz p3, :cond_1

    .line 106
    iput-wide p1, p0, Lcom/vino/car3dwall/Usage;->lastInteractionAt:J

    goto :goto_1

    :cond_1
    const/4 p1, 0x1

    .line 107
    iput-boolean p1, p0, Lcom/vino/car3dwall/Usage;->force:Z

    :goto_1
    return-void
.end method

.method visible()Z
    .locals 4

    .line 102
    iget-wide v0, p0, Lcom/vino/car3dwall/Usage;->since:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
