.class final Lcom/vino/car3dwall/UsageReporter;
.super Ljava/lang/Object;
.source "UsageReporter.java"


# instance fields
.field private final checkpoint:Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private final desk:Lcom/vino/car3dwall/Desk;

.field private final device:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private dirty:Z

.field private everRead:Z

.field private final ledger:Lcom/vino/car3dwall/Usage;

.field private final main:Landroid/os/Handler;

.field private final prefs:Landroid/content/SharedPreferences;

.field private final preserveTime:Ljava/lang/Runnable;

.field private readSuccess:Ljava/lang/Boolean;

.field private final reports:Lcom/vino/car3dwall/Reports;

.field private started:Z

.field private final tick:Ljava/lang/Runnable;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$OZjfjkWSowtzr_xP80-pDH7zmkc(Lcom/vino/car3dwall/UsageReporter;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->pump()V

    return-void
.end method

.method public static synthetic $r8$lambda$kH9a5_r62LHOFkKjEe0IHnNE2gU(Lcom/vino/car3dwall/UsageReporter;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->save()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;Lcom/vino/car3dwall/Reports;Lcom/vino/car3dwall/Desk;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    .line 20
    new-instance v0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->worker:Ljava/util/concurrent/ExecutorService;

    .line 24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->device:Ljava/util/Map;

    .line 26
    new-instance v0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/UsageReporter;)V

    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->tick:Ljava/lang/Runnable;

    new-instance v0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda3;-><init>(Lcom/vino/car3dwall/UsageReporter;)V

    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->checkpoint:Ljava/lang/Runnable;

    .line 30
    new-instance v0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda4;-><init>(Lcom/vino/car3dwall/UsageReporter;)V

    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->preserveTime:Ljava/lang/Runnable;

    .line 33
    iput-object p4, p0, Lcom/vino/car3dwall/UsageReporter;->desk:Lcom/vino/car3dwall/Desk;

    .line 34
    new-instance v0, Lcom/vino/car3dwall/Usage;

    new-instance v1, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p4}, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda5;-><init>(Lcom/vino/car3dwall/UsageReporter;Lcom/vino/car3dwall/Desk;)V

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/Usage;-><init>(Ljava/util/function/Supplier;)V

    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    .line 35
    iput-object p1, p0, Lcom/vino/car3dwall/UsageReporter;->context:Landroid/content/Context;

    .line 36
    iput-object p2, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    .line 37
    iput-object p3, p0, Lcom/vino/car3dwall/UsageReporter;->reports:Lcom/vino/car3dwall/Reports;

    return-void
.end method

.method private changed(I)V
    .locals 3

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    .line 126
    iget-object p1, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/vino/car3dwall/Usage;->interaction(J)Z

    .line 127
    :cond_0
    iget-boolean p1, p0, Lcom/vino/car3dwall/UsageReporter;->dirty:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 128
    iput-boolean p1, p0, Lcom/vino/car3dwall/UsageReporter;->dirty:Z

    .line 129
    iget-object p1, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->checkpoint:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 131
    :cond_1
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->pump()V

    return-void
.end method

.method private consented()Z
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "DriveSpm"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method private pump()V
    .locals 6

    .line 154
    iget-boolean v0, p0, Lcom/vino/car3dwall/UsageReporter;->started:Z

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->consented()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 156
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->preserveTime:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 157
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-virtual {v2, v0, v1}, Lcom/vino/car3dwall/Usage;->due(J)J

    move-result-wide v2

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v4, v2, v4

    if-nez v4, :cond_1

    return-void

    :cond_1
    cmp-long v4, v2, v0

    if-lez v4, :cond_3

    const-wide/16 v4, 0x7530

    add-long/2addr v0, v4

    cmp-long v0, v2, v0

    if-lez v0, :cond_2

    .line 160
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Usage;->visible()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->preserveTime:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 161
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void

    .line 164
    :cond_3
    iget-object v2, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-virtual {v2, v0, v1}, Lcom/vino/car3dwall/Usage;->take(J)Lcom/vino/car3dwall/Usage$Batch;

    move-result-object v0

    .line 165
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->save()V

    .line 166
    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda6;-><init>(Lcom/vino/car3dwall/UsageReporter;Lcom/vino/car3dwall/Usage$Batch;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private restoreDeltas()V
    .locals 10

    .line 75
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "duration"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    const-string v4, "millis"

    invoke-interface {v1, v4, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/vino/car3dwall/Usage;->millis:J

    const/4 v0, 0x0

    move v1, v0

    .line 76
    :goto_0
    sget-object v2, Lcom/vino/car3dwall/Usage;->KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v2, v2, Lcom/vino/car3dwall/Usage;->counts:[J

    iget-object v3, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    sget-object v4, Lcom/vino/car3dwall/Usage;->KEYS:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-long v3, v3

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 77
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "notice_deltas"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 80
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v1, v0

    .line 81
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 82
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    .line 83
    new-instance v4, Lcom/vino/car3dwall/Usage$NoticeDelta;

    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/vino/car3dwall/Usage$NoticeDelta;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move v5, v0

    .line 84
    :goto_2
    sget-object v6, Lcom/vino/car3dwall/Usage;->NOTICE_KEYS:[I

    array-length v6, v6

    if-ge v5, v6, :cond_1

    iget-object v6, v4, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    sget-object v7, Lcom/vino/car3dwall/Usage;->NOTICE_KEYS:[I

    aget v7, v7, v5

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v8

    aput-wide v8, v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 85
    :cond_1
    iget-object v3, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v3, v3, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catch_0
    :cond_2
    return-void
.end method

.method private save()V
    .locals 12

    .line 134
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->checkpoint:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 135
    iput-boolean v0, p0, Lcom/vino/car3dwall/UsageReporter;->dirty:Z

    .line 136
    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/vino/car3dwall/Usage;->accrue(J)V

    .line 137
    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-wide v2, v2, Lcom/vino/car3dwall/Usage;->millis:J

    const-string v4, "millis"

    invoke-interface {v1, v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "duration"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    move v2, v0

    .line 138
    :goto_0
    sget-object v3, Lcom/vino/car3dwall/Usage;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_0

    sget-object v3, Lcom/vino/car3dwall/Usage;->KEYS:[Ljava/lang/String;

    aget-object v3, v3, v2

    iget-object v4, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v4, v4, Lcom/vino/car3dwall/Usage;->counts:[J

    aget-wide v5, v4, v2

    long-to-int v4, v5

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 139
    :cond_0
    iget-object v2, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v2, v2, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    const-string v3, "notice_deltas"

    if-eqz v2, :cond_1

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 141
    :cond_1
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 142
    iget-object v4, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v4, v4, Lcom/vino/car3dwall/Usage;->notices:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/vino/car3dwall/Usage$NoticeDelta;

    .line 143
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    iget-object v7, v5, Lcom/vino/car3dwall/Usage$NoticeDelta;->id:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    iget-object v7, v5, Lcom/vino/car3dwall/Usage$NoticeDelta;->level:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    .line 144
    sget-object v7, Lcom/vino/car3dwall/Usage;->NOTICE_KEYS:[I

    array-length v8, v7

    move v9, v0

    :goto_2
    if-ge v9, v8, :cond_2

    aget v10, v7, v9

    iget-object v11, v5, Lcom/vino/car3dwall/Usage$NoticeDelta;->values:[J

    aget-wide v10, v11, v10

    invoke-virtual {v6, v10, v11}, Lorg/json/JSONArray;->put(J)Lorg/json/JSONArray;

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 145
    :cond_2
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 147
    :cond_3
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 149
    :goto_3
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Usage;->frozen()Ljava/lang/String;

    move-result-object v0

    const-string v2, "frozen_batch"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 150
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private snapshot(Lcom/vino/car3dwall/Desk;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/vino/car3dwall/Desk;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->device:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 44
    iget-object v1, p1, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    const-string v2, "vehicle_model"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    iget v2, p1, Lcom/vino/car3dwall/Desk;->theme:I

    aget-object v1, v1, v2

    const-string v2, "theme"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    const-string v1, "body_color"

    invoke-virtual {p1}, Lcom/vino/car3dwall/Desk;->paintName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v1, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    iget v2, p1, Lcom/vino/car3dwall/Desk;->mode:I

    aget-object v1, v1, v2

    const-string v2, "day_night_mode"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz p1, :cond_0

    const-string p1, "\u9ed1\u591c"

    goto :goto_0

    :cond_0
    const-string p1, "\u767d\u5929"

    :goto_0
    const-string v1, "effective_mode"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    iget-object p1, p0, Lcom/vino/car3dwall/UsageReporter;->readSuccess:Ljava/lang/Boolean;

    if-nez p1, :cond_1

    sget-object p1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_1
    const-string v1, "vehicle_read_success"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    iget-boolean p1, p0, Lcom/vino/car3dwall/UsageReporter;->everRead:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v1, "vehicle_read_ever_success"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private start()V
    .locals 6

    .line 55
    iget-boolean v0, p0, Lcom/vino/car3dwall/UsageReporter;->started:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Lcom/vino/car3dwall/UsageReporter;->started:Z

    .line 57
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "install_id"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 59
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 60
    iget-object v3, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 62
    :cond_1
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 63
    iget-object v4, p0, Lcom/vino/car3dwall/UsageReporter;->context:Landroid/content/Context;

    const-class v5, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/display/DisplayManager;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 64
    iget-object v4, p0, Lcom/vino/car3dwall/UsageReporter;->device:Ljava/util/Map;

    invoke-interface {v4, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->device:Ljava/util/Map;

    const-string v1, "device_model"

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->device:Ljava/util/Map;

    const-string v1, "system_version"

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->device:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "resolution"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "vehicle_read_ever_success"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/UsageReporter;->everRead:Z

    .line 69
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->restoreDeltas()V

    .line 70
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "frozen_batch"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Usage;->restoreFrozen(Ljava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/Usage;->start(J)V

    return-void
.end method


# virtual methods
.method event(I)V
    .locals 1

    .line 120
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->consented()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 121
    :cond_0
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->start()V

    .line 122
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/Usage;->event(I)V

    .line 123
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/UsageReporter;->changed(I)V

    return-void
.end method

.method interaction()V
    .locals 3

    .line 110
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->consented()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/Usage;->interaction(J)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->pump()V

    :cond_1
    return-void
.end method

.method synthetic lambda$new$1$com-vino-car3dwall-UsageReporter()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->save()V

    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->pump()V

    return-void
.end method

.method synthetic lambda$new$2$com-vino-car3dwall-UsageReporter(Lcom/vino/car3dwall/Desk;)Ljava/util/Map;
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/UsageReporter;->snapshot(Lcom/vino/car3dwall/Desk;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$pump$3$com-vino-car3dwall-UsageReporter(Z)V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p1}, Lcom/vino/car3dwall/Usage;->complete(JZ)V

    .line 173
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->save()V

    .line 174
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->pump()V

    return-void
.end method

.method synthetic lambda$pump$4$com-vino-car3dwall-UsageReporter(Lcom/vino/car3dwall/Usage$Batch;)V
    .locals 2

    .line 168
    :try_start_0
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->consented()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->api:Lcom/vino/car3dwall/DriveApi;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/DriveApi;->usage(Lcom/vino/car3dwall/Usage$Batch;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 171
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->main:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/UsageReporter;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method notice(Lcom/vino/car3dwall/Notice;I)V
    .locals 2

    .line 114
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->consented()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->start()V

    .line 116
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    iget-object v1, p1, Lcom/vino/car3dwall/Notice;->id:Ljava/lang/String;

    iget-object p1, p1, Lcom/vino/car3dwall/Notice;->level:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/vino/car3dwall/Usage;->notice(Ljava/lang/String;Ljava/lang/String;I)V

    .line 117
    invoke-direct {p0, p2}, Lcom/vino/car3dwall/UsageReporter;->changed(I)V

    return-void
.end method

.method vehicle(Lcom/vino/car3dwall/CarState;)V
    .locals 2

    .line 101
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->consented()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Usage;->visible()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 103
    :cond_1
    iget-boolean v0, p1, Lcom/vino/car3dwall/CarState;->online:Z

    if-eqz v0, :cond_2

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_2
    iget-boolean v0, p1, Lcom/vino/car3dwall/CarState;->canRequest:Z

    if-eqz v0, :cond_3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->readSuccess:Ljava/lang/Boolean;

    .line 104
    iget-boolean p1, p1, Lcom/vino/car3dwall/CarState;->online:Z

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/vino/car3dwall/UsageReporter;->everRead:Z

    if-nez p1, :cond_4

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lcom/vino/car3dwall/UsageReporter;->everRead:Z

    .line 106
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "vehicle_read_ever_success"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    return-void
.end method

.method visible(ZI)V
    .locals 3

    .line 92
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->consented()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 93
    :cond_0
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->start()V

    .line 94
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter;->ledger:Lcom/vino/car3dwall/Usage;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p1}, Lcom/vino/car3dwall/Usage;->visible(JZ)V

    if-nez p1, :cond_1

    .line 95
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->save()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    if-nez p2, :cond_2

    .line 96
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    return-void

    :cond_2
    if-ne p2, p1, :cond_3

    const/4 p1, 0x0

    .line 97
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    return-void

    .line 98
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/vino/car3dwall/UsageReporter;->pump()V

    return-void
.end method
