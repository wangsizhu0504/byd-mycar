.class final Lcom/vino/car3dwall/VehicleFeed$Session;
.super Landroid/os/Binder;
.source "VehicleFeed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/VehicleFeed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Session"
.end annotation


# instance fields
.field private access:Ljava/lang/String;

.field private attempt:I

.field private authorizationId:Ljava/lang/String;

.field private capabilityId:Ljava/lang/String;

.field private final clockBase:J

.field private final delayedSnapshot:Ljava/lang/Runnable;

.field private filledLogged:Z

.field private final grantTimeout:Ljava/lang/Runnable;

.field private final host:Landroid/os/IBinder;

.field private id:Ljava/lang/String;

.field private initialLogged:Z

.field private keys:Lorg/json/JSONArray;

.field private final label:Ljava/lang/String;

.field private lastInitial:Ljava/lang/String;

.field private localRequest:I

.field private pushed:Z

.field private queryId:Ljava/lang/String;

.field private read:Z

.field private final readingTrace:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private readings:Lcom/vino/car3dwall/Readings;

.field private ready:Z

.field private receivedAt:J

.field private requested:Lcom/vino/car3dwall/Readings$Query;

.field private volatile retired:Z

.field private sequence:I

.field private final sid:I

.field private staleAt:J

.field private stream:Ljava/lang/String;

.field private streamId:Ljava/lang/String;

.field private subscribing:Z

.field final synthetic this$0:Lcom/vino/car3dwall/VehicleFeed;

.field private final timeout:Ljava/lang/Runnable;

.field private traceActive:Z

.field private traceSeq:I

.field private final trigger:Ljava/lang/String;

.field private updated:J

.field private final windowFlush:Ljava/lang/Runnable;

.field private final windows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$6W8TQSZ_5ECJrHoLfFHy6CElJHg(Lcom/vino/car3dwall/VehicleFeed$Session;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->retry()V

    return-void
.end method

.method public static synthetic $r8$lambda$NRp1Eu4Jp2yi5WhqabpiSN2_4fw(Lcom/vino/car3dwall/VehicleFeed$Session;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->expireGrant()V

    return-void
.end method

.method public static synthetic $r8$lambda$UcWT6F2whJ_ktYFBf-bB3_PedGg(Lcom/vino/car3dwall/VehicleFeed$Session;)V
    .locals 0

    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->snapshot()V

    return-void
.end method

.method public static synthetic $r8$lambda$zavwzwmZiNiR6WSen78CYrl8RPY(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/VehicleFeed$Session;->readingEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method constructor <init>(Lcom/vino/car3dwall/VehicleFeed;Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 238
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 214
    new-instance p1, Lcom/vino/car3dwall/Readings;

    invoke-direct {p1}, Lcom/vino/car3dwall/Readings;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    .line 217
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$900()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->sid:I

    .line 218
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->clockBase:J

    const-wide/16 v0, -0x1

    .line 220
    iput-wide v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->staleAt:J

    .line 223
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    .line 224
    new-instance p1, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda6;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windowFlush:Ljava/lang/Runnable;

    .line 225
    new-instance p1, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda7;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readingTrace:Ljava/util/function/BiConsumer;

    .line 226
    new-instance p1, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda8;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->timeout:Ljava/lang/Runnable;

    .line 227
    new-instance p1, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda9;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    .line 228
    new-instance p1, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda10;

    invoke-direct {p1, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda10;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->grantTimeout:Ljava/lang/Runnable;

    .line 235
    const-string p1, "\u672a\u8ba2\u9605"

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->stream:Ljava/lang/String;

    const-string p1, "\u672a\u77e5"

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->access:Ljava/lang/String;

    .line 238
    iput-object p2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->host:Landroid/os/IBinder;

    iput-object p3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->label:Ljava/lang/String;

    iput-object p4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->trigger:Ljava/lang/String;

    return-void
.end method

.method private accept(Lorg/json/JSONObject;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 507
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->current()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    .line 508
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    if-eqz p2, :cond_0

    invoke-virtual {v1, p1}, Lcom/vino/car3dwall/Readings;->merge(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    invoke-virtual {v1, p1, v2}, Lcom/vino/car3dwall/Readings;->snapshot(Lorg/json/JSONObject;Lcom/vino/car3dwall/Readings$Query;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_0
    const-wide/16 v1, 0x384

    if-nez p2, :cond_1

    .line 509
    iget-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v3}, Lcom/vino/car3dwall/Readings;->repeatDoor()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 511
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 512
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 514
    :cond_1
    iget-boolean v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-lez v3, :cond_4

    iget-boolean v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->initialLogged:Z

    if-eqz v3, :cond_2

    if-nez p2, :cond_4

    iget-boolean v5, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->filledLogged:Z

    if-nez v5, :cond_4

    .line 515
    :cond_2
    iget-object v5, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    if-eqz v3, :cond_3

    const-string v3, "filled"

    goto :goto_1

    :cond_3
    const-string v3, "initial"

    :goto_1
    invoke-virtual {v5, v3}, Lcom/vino/car3dwall/Readings;->summary(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 516
    const-string v5, "values"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 517
    iget-object v6, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->lastInitial:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 518
    const-string v6, "snapshot"

    invoke-direct {p0, v6, v3}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 519
    iput-object v5, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->lastInitial:Ljava/lang/String;

    .line 520
    iget-boolean v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->initialLogged:Z

    iput-boolean v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->filledLogged:Z

    .line 521
    iput-boolean v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->initialLogged:Z

    :cond_4
    const/16 v3, 0x7530

    if-eqz p2, :cond_6

    .line 524
    iget-boolean v5, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v5}, Lcom/vino/car3dwall/Readings;->lost()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 526
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v5

    iget-object v6, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 527
    iget-object v5, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->queryId:Ljava/lang/String;

    if-nez v5, :cond_5

    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v5

    iget-object v6, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v5, v6, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 528
    :cond_5
    invoke-direct {p0, v3}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    :cond_6
    :goto_2
    if-eqz p2, :cond_7

    .line 531
    iget-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Readings;->probeLost()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-direct {p0, v3}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    .line 532
    :cond_7
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Readings;->accepted()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-ne v0, v1, :cond_9

    .line 533
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Readings;->probeChanged()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->stream:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    :cond_8
    return-void

    .line 536
    :cond_9
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result p1

    if-nez p1, :cond_a

    const-wide/16 p1, 0x0

    .line 537
    iput-wide p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->updated:J

    .line 538
    const-string p1, "\u672a\u6536\u5230\u6709\u6548\u6570\u636e"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    return-void

    .line 541
    :cond_a
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Readings;->accepted()Z

    move-result p1

    if-eqz p1, :cond_b

    .line 542
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->updated:J

    if-eqz p2, :cond_b

    .line 543
    iget-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    if-nez p1, :cond_b

    .line 544
    iput-boolean v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    .line 545
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 546
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Readings;->missing()Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_b

    invoke-direct {p0, v3}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    .line 549
    :cond_b
    iget-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    if-eqz p1, :cond_c

    const-string p1, "\u63a8\u9001\u6b63\u5e38"

    goto :goto_3

    :cond_c
    const-string p1, "\u4ec5\u5feb\u7167"

    :goto_3
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/String;)V
    .locals 0

    .line 209
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->flushWindows(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/vino/car3dwall/VehicleFeed$Session;)V
    .locals 0

    .line 209
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->updateTrace()V

    return-void
.end method

.method static synthetic access$802(Lcom/vino/car3dwall/VehicleFeed$Session;Z)Z
    .locals 0

    .line 209
    iput-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->retired:Z

    return p1
.end method

.method private beginStream()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 455
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 456
    const-string v0, "resubscribe"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->flushWindows(Ljava/lang/String;)V

    .line 457
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    const-string v2, "replaced"

    const-string v3, "discarded"

    invoke-direct {p0, v3, v1, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;->queryEvent(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;)V

    .line 458
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "han"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->sequence:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->sequence:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    .line 459
    iget-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->attempt:I

    if-nez v1, :cond_0

    const-string v2, "ready"

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    if-nez v1, :cond_1

    .line 460
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->trigger:Ljava/lang/String;

    :cond_1
    const-string v1, "phase"

    const-string v4, "trigger"

    filled-new-array {v1, v2, v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 459
    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "session"

    invoke-direct {p0, v1, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_2
    const/4 v0, 0x0

    .line 461
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->filledLogged:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->initialLogged:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->lastInitial:Ljava/lang/String;

    .line 462
    iget v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->attempt:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->attempt:I

    const-wide/16 v4, 0x0

    .line 463
    iput-wide v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->updated:J

    .line 464
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->queryId:Ljava/lang/String;

    .line 465
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    .line 466
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    .line 467
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->beginStream()V

    .line 468
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "subscriptionId"

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "fields"

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->keys:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 469
    const-string v1, "\u7b49\u5f85\u9996\u4efd\u6570\u636e"

    invoke-direct {p0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    .line 470
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->keys:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_3

    const-string v1, "vehicle.subscribe"

    invoke-direct {p0, v1, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->send(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 471
    :cond_3
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    const-wide/16 v4, 0x384

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 472
    iget v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->attempt:I

    if-ne v0, v3, :cond_4

    const/16 v0, 0xbb8

    goto :goto_1

    :cond_4
    const/16 v0, 0x1f40

    :goto_1
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    return-void
.end method

.method private completeRequest()V
    .locals 2

    .line 553
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->grantTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 554
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1300(Lcom/vino/car3dwall/VehicleFeed;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private deliver(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    .line 267
    iget v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->sid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "sid"

    invoke-static {p2, v1, v0}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 268
    iget v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceSeq:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceSeq:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "seq"

    invoke-static {p2, v1, v0}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 269
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->elapsed()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "ms"

    invoke-static {p2, v1, v0}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 270
    const-string v0, "BydModule"

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "bydmodule"

    goto :goto_0

    :cond_0
    const-string v0, "uisetting"

    :goto_0
    const-string v1, "host"

    invoke-static {p2, v1, v0}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 272
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1000(Lcom/vino/car3dwall/VehicleFeed;)Ljava/util/function/BiConsumer;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private elapsed()J
    .locals 6

    .line 240
    iget-wide v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->receivedAt:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    :goto_0
    iget-wide v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->clockBase:J

    sub-long/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private emit(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 275
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/VehicleFeed$Session;->deliver(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method private expireGrant()V
    .locals 1

    .line 407
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->authorizationId:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 408
    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->authorizationId:Ljava/lang/String;

    .line 409
    const-string v0, "\u672a\u6388\u6743"

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->access:Ljava/lang/String;

    .line 410
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->completeRequest()V

    .line 411
    const-string v0, "\u6388\u6743\u8d85\u65f6"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    return-void
.end method

.method private flushWindows(Ljava/lang/String;)V
    .locals 3

    .line 308
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windowFlush:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 309
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONArray;

    invoke-direct {p0, v2, v1, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->windowRecord(Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;)V

    goto :goto_0

    .line 310
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private permissions(Lorg/json/JSONObject;)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 415
    const-string v1, "readData"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iput-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-eqz p1, :cond_1

    .line 416
    const-string v1, "\u5df2\u6388\u6743"

    goto :goto_1

    :cond_1
    const-string v1, "\u672a\u6388\u6743"

    :goto_1
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->access:Ljava/lang/String;

    if-nez p1, :cond_3

    .line 418
    iget-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 419
    const-string p1, "revoked"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->flushWindows(Ljava/lang/String;)V

    .line 420
    const-string v2, "trigger"

    const-string v3, "authorization"

    const-string v4, "phase"

    filled-new-array {v4, p1, v2, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "session"

    invoke-direct {p0, v2, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 421
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    .line 422
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->lastInitial:Ljava/lang/String;

    .line 424
    :cond_2
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object p1

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 425
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object p1

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 426
    new-instance p1, Lcom/vino/car3dwall/Readings;

    invoke-direct {p1}, Lcom/vino/car3dwall/Readings;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    const-wide/16 v2, 0x0

    .line 427
    iput-wide v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->updated:J

    .line 428
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->authorizationId:Ljava/lang/String;

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->queryId:Ljava/lang/String;

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->capabilityId:Ljava/lang/String;

    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    .line 429
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    .line 430
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    .line 431
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->subscribing:Z

    .line 432
    iput v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->attempt:I

    .line 433
    const-string p1, "\u7b49\u5f85\u6388\u6743"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    goto :goto_2

    .line 435
    :cond_3
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->updateTrace()V

    .line 436
    iget-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->ready:Z

    if-nez p1, :cond_4

    const-string p1, "\u7b49\u5f85\u540e\u7aef\u5c31\u7eea"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    goto :goto_2

    .line 437
    :cond_4
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->subscribe()V

    :goto_2
    return-void
.end method

.method private queryEvent(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;)V
    .locals 5

    .line 323
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eqz v0, :cond_4

    if-eqz p2, :cond_4

    iget v0, p2, Lcom/vino/car3dwall/Readings$Query;->diagnosticId:I

    if-nez v0, :cond_0

    goto :goto_2

    .line 324
    :cond_0
    iget v0, p2, Lcom/vino/car3dwall/Readings$Query;->diagnosticId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "phase"

    const-string v2, "request"

    filled-new-array {v1, p1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 325
    const-string v1, "sent"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 326
    const-string p1, "keys"

    invoke-virtual {p2}, Lcom/vino/car3dwall/Readings$Query;->keys()Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 327
    const-string p1, "doors"

    invoke-virtual {p2}, Lcom/vino/car3dwall/Readings$Query;->doors()Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {v0, p1, p2}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 328
    :cond_1
    iget-wide v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->receivedAt:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    :goto_0
    iget-wide p1, p2, Lcom/vino/car3dwall/Readings$Query;->sentMs:J

    sub-long/2addr v1, p1

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "rtt_ms"

    invoke-static {v0, p2, p1}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_1
    if-eqz p3, :cond_3

    .line 329
    const-string p1, "reason"

    invoke-static {v0, p1, p3}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 330
    :cond_3
    const-string p1, "query"

    invoke-direct {p0, p1, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private readingEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 11

    .line 278
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-nez v0, :cond_0

    return-void

    .line 279
    :cond_0
    const-string v0, "field"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "reason"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 280
    const-string v2, "decision"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "body.windows."

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "source"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "push"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "first"

    .line 281
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "changed"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 282
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONArray;

    if-nez p1, :cond_3

    .line 284
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object p1

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windowFlush:Ljava/lang/Runnable;

    const-wide/16 v2, 0x15e

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 285
    :cond_2
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 286
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    :cond_3
    const-string v1, "after"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 289
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->elapsed()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    iget p2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceSeq:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceSeq:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v9, "value"

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    const-string v5, "ms"

    const-string v7, "seq"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-wide/16 v3, 0x0

    cmpl-double p2, v1, v3

    if-eqz p2, :cond_6

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    cmpl-double p2, v1, v3

    if-nez p2, :cond_4

    goto :goto_0

    .line 290
    :cond_4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    const/16 v1, 0x18

    if-lt p2, v1, :cond_5

    const-string p2, "limit"

    goto :goto_1

    :cond_5
    const/4 p2, 0x0

    goto :goto_1

    :cond_6
    :goto_0
    const-string p2, "endpoint"

    :goto_1
    if-eqz p2, :cond_9

    .line 292
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windows:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->windowFlush:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 294
    :cond_7
    invoke-direct {p0, v0, p1, p2}, Lcom/vino/car3dwall/VehicleFeed$Session;->windowRecord(Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;)V

    goto :goto_2

    .line 296
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_9
    :goto_2
    return-void
.end method

.method private receive(Lorg/json/JSONObject;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 563
    const-string v0, "result"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 564
    const-string v1, "requestId"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 565
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->authorizationId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "permissions"

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 566
    iput-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->authorizationId:Ljava/lang/String;

    .line 567
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->completeRequest()V

    if-eqz v0, :cond_1

    .line 568
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->permissions(Lorg/json/JSONObject;)V

    goto/16 :goto_7

    .line 569
    :cond_1
    iget-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-nez p1, :cond_15

    const-string p1, "\u672a\u6388\u6743"

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->access:Ljava/lang/String;

    const-string p1, "\u7b49\u5f85\u6388\u6743"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 570
    :cond_2
    const-string v2, "type"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "session"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_7

    .line 571
    const-string v0, "event"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    :goto_1
    move v6, v2

    goto :goto_2

    :sswitch_0
    const-string v1, "backendReady"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v6, 0x2

    goto :goto_2

    :sswitch_1
    const-string v1, "closing"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    move v6, v7

    goto :goto_2

    :sswitch_2
    const-string v1, "authorizationChanged"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    :goto_2
    packed-switch v6, :pswitch_data_0

    goto/16 :goto_7

    .line 577
    :pswitch_0
    iput-boolean v7, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->ready:Z

    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->subscribe()V

    goto/16 :goto_7

    .line 579
    :pswitch_1
    const-string p1, "disconnect"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->flushWindows(Ljava/lang/String;)V

    .line 580
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eqz v0, :cond_6

    const-string v0, "host_closing"

    const-string v1, "trigger"

    const-string v2, "phase"

    filled-new-array {v2, v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, v5, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 581
    :cond_6
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {p1}, Lcom/vino/car3dwall/VehicleFeed;->access$1300(Lcom/vino/car3dwall/VehicleFeed;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda5;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_7

    .line 573
    :pswitch_2
    iput-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->authorizationId:Ljava/lang/String;

    .line 574
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->completeRequest()V

    .line 575
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->permissions(Lorg/json/JSONObject;)V

    goto/16 :goto_7

    .line 584
    :cond_7
    iget-boolean v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    const-string v3, "data"

    const-string v5, "error"

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->capabilityId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 585
    iput-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->capabilityId:Ljava/lang/String;

    if-nez v0, :cond_8

    .line 586
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :cond_8
    if-eqz v0, :cond_b

    .line 587
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_3

    .line 588
    :cond_9
    const-string p1, "BydModule"

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->label:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 589
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    const-string v2, "fields"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v2, p1}, Lcom/vino/car3dwall/VehicleFeed;->access$1400(Lcom/vino/car3dwall/VehicleFeed;Z)Z

    move-result v2

    iget-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v3}, Lcom/vino/car3dwall/VehicleFeed;->access$1500(Lcom/vino/car3dwall/VehicleFeed;)Z

    move-result v3

    invoke-virtual {v1, v0, p1, v2, v3}, Lcom/vino/car3dwall/Readings;->select(Lorg/json/JSONArray;ZZZ)Lorg/json/JSONArray;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->keys:Lorg/json/JSONArray;

    .line 590
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 591
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->keys:Lorg/json/JSONArray;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Readings;->hasQueries()Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "\u6ca1\u6709\u53ef\u8bfb\u5b57\u6bb5"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    return-void

    .line 592
    :cond_a
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->beginStream()V

    goto/16 :goto_7

    .line 587
    :cond_b
    :goto_3
    const-string p1, "\u5b57\u6bb5\u67e5\u8be2\u5931\u8d25"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    return-void

    .line 593
    :cond_c
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    if-eqz v0, :cond_15

    .line 594
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->queryId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 595
    iput-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->queryId:Ljava/lang/String;

    .line 597
    :try_start_0
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "failed"

    if-eqz v0, :cond_d

    :try_start_1
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    const-string v0, "host_error"

    invoke-direct {p0, v1, p1, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->queryEvent(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;)V

    goto :goto_6

    .line 599
    :cond_d
    invoke-static {p1}, Lcom/vino/car3dwall/Readings;->snapshotData(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_e

    goto :goto_4

    .line 600
    :cond_e
    const-string v1, "returned"

    :goto_4
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    if-nez p1, :cond_f

    const-string v2, "bad_data"

    goto :goto_5

    :cond_f
    move-object v2, v4

    :goto_5
    invoke-direct {p0, v1, v0, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;->queryEvent(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;)V

    if-eqz p1, :cond_10

    .line 601
    invoke-direct {p0, p1, v6}, Lcom/vino/car3dwall/VehicleFeed$Session;->accept(Lorg/json/JSONObject;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 603
    :cond_10
    :goto_6
    iput-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    goto/16 :goto_7

    :catchall_0
    move-exception p1

    iput-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    throw p1

    .line 604
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "vehicle.subscribe"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 605
    const-string p1, "\u8ba2\u9605\u88ab\u62d2\u7edd"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    goto :goto_7

    .line 606
    :cond_12
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v4, "subscriptionId"

    if-eqz v0, :cond_13

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 607
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 608
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1, v7}, Lcom/vino/car3dwall/VehicleFeed$Session;->accept(Lorg/json/JSONObject;Z)V

    goto :goto_7

    .line 609
    :cond_13
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 610
    const-string p1, "stale_request"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->stale(Ljava/lang/String;)V

    goto :goto_7

    .line 611
    :cond_14
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    .line 612
    const-string p1, "stale_stream"

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->stale(Ljava/lang/String;)V

    :cond_15
    :goto_7
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3593b005 -> :sswitch_2
        0x33a65cb5 -> :sswitch_1
        0x33c5df6f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private report(Ljava/lang/String;)V
    .locals 2

    .line 391
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->stream:Ljava/lang/String;

    .line 392
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "{fields:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->current()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ",host:\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->label:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\',access:\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->access:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\',stream:\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->stream:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\',canRequest:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",updated:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->updated:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",fogProbe:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    .line 394
    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->fogProbe()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ",rearFogHanOnly:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->rearFogHanOnly()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 395
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1300(Lcom/vino/car3dwall/VehicleFeed;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda4;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private retry()V
    .locals 3

    .line 489
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->ready:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 490
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    const/16 v1, 0x7530

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 491
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->subscribing:Z

    .line 492
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->subscribe()V

    .line 493
    invoke-direct {p0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    goto :goto_1

    .line 494
    :cond_1
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    if-eqz v0, :cond_2

    .line 495
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->snapshot()V

    goto :goto_1

    .line 496
    :cond_2
    iget v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->attempt:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->keys:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 497
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"subscriptionId\":\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "vehicle.unsubscribe"

    invoke-direct {p0, v1, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->send(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 498
    :try_start_0
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->beginStream()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v0, "\u8ba2\u9605\u53c2\u6570\u5f02\u5e38"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    goto :goto_1

    .line 500
    :cond_3
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->snapshot()V

    .line 501
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->current()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "\u672a\u6536\u5230\u6709\u6548\u6570\u636e"

    goto :goto_0

    :cond_4
    const-string v0, "\u4ec5\u5feb\u7167"

    :goto_0
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    .line 502
    invoke-direct {p0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    :cond_5
    :goto_1
    return-void
.end method

.method private send(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 618
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->retired:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 619
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "vehicle."

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    const-string v2, "vehicle.get"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "-"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->sequence:I

    add-int/2addr v4, v3

    iput v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->sequence:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 620
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 622
    :try_start_0
    const-string v4, "com.wzw.bydmodule.uiplus.IUiplusApi"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 623
    iget-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 624
    invoke-virtual {v2, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 625
    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 626
    invoke-virtual {v2, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 627
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->host:Landroid/os/IBinder;

    const/4 p2, 0x4

    invoke-interface {p1, p2, v2, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 631
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 629
    :catch_0
    :try_start_1
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {p1}, Lcom/vino/car3dwall/VehicleFeed;->access$1300(Lcom/vino/car3dwall/VehicleFeed;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda3;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 631
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-object v1

    :goto_1
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method private snapshot()V
    .locals 4

    .line 476
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->ready:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->streamId:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 477
    :cond_0
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 478
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->missing()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 479
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    const-string v1, "replaced"

    const-string v2, "discarded"

    invoke-direct {p0, v2, v0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->queryEvent(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;)V

    .line 480
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/Readings;->beginQuery(J)Lcom/vino/car3dwall/Readings$Query;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    .line 481
    iget-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->localRequest:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->localRequest:I

    iput v1, v0, Lcom/vino/car3dwall/Readings$Query;->diagnosticId:I

    .line 482
    :cond_2
    const-string v0, "sent"

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;->queryEvent(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;)V

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"keys\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Readings$Query;->keys()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "vehicle.get"

    invoke-direct {p0, v1, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->send(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->queryId:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 484
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    const-string v1, "send_failed"

    const-string v3, "failed"

    invoke-direct {p0, v3, v0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->queryEvent(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->requested:Lcom/vino/car3dwall/Readings$Query;

    .line 485
    :cond_3
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->pushed:Z

    if-eqz v0, :cond_4

    const/16 v0, 0x7530

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method private stale(Ljava/lang/String;)V
    .locals 7

    .line 315
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->elapsed()J

    move-result-wide v0

    .line 316
    iget-boolean v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eqz v2, :cond_1

    iget-wide v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->staleAt:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_0

    sub-long v2, v0, v2

    const-wide/16 v4, 0x15e

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    .line 317
    :cond_0
    iput-wide v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->staleAt:J

    const/4 v0, 0x0

    .line 318
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "reason"

    const-string v1, "phase"

    const-string v2, "discarded"

    const-string v3, "request"

    move-object v6, p1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "query"

    invoke-direct {p0, v0, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method private subscribe()V
    .locals 2

    .line 442
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->ready:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->subscribing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 443
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->subscribing:Z

    .line 444
    const-string v0, "\u67e5\u8be2\u53ef\u8bfb\u5b57\u6bb5"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    .line 445
    const-string v0, "capabilities"

    const-string v1, "{}"

    invoke-direct {p0, v0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->send(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->capabilityId:Ljava/lang/String;

    const/16 v0, 0x1f40

    .line 446
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->watch(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private updateTrace()V
    .locals 6

    .line 243
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1000(Lcom/vino/car3dwall/VehicleFeed;)Ljava/util/function/BiConsumer;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1100(Lcom/vino/car3dwall/VehicleFeed;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->retired:Z

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 244
    :goto_0
    iget-boolean v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eq v0, v3, :cond_5

    if-nez v0, :cond_1

    .line 245
    const-string v3, "hidden"

    invoke-direct {p0, v3}, Lcom/vino/car3dwall/VehicleFeed$Session;->flushWindows(Ljava/lang/String;)V

    :cond_1
    const/4 v3, 0x0

    .line 246
    iput-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->lastInitial:Ljava/lang/String;

    .line 247
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    .line 248
    iget-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readingTrace:Ljava/util/function/BiConsumer;

    :cond_2
    invoke-virtual {v4, v3}, Lcom/vino/car3dwall/Readings;->trace(Ljava/util/function/BiConsumer;)V

    if-eqz v0, :cond_6

    .line 250
    iget v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceSeq:I

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->trigger:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string v0, "authorization"

    :goto_1
    const-string v3, "phase"

    const-string v4, "authorized"

    const-string v5, "trigger"

    filled-new-array {v3, v4, v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "session"

    invoke-direct {p0, v3, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 251
    iput-boolean v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->filledLogged:Z

    iput-boolean v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->initialLogged:Z

    .line 252
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->capabilities()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 253
    const-string v2, "capabilities"

    invoke-direct {p0, v2, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 254
    :cond_4
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Readings;->current()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_6

    .line 255
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    const-string v2, "initial"

    invoke-virtual {v0, v2}, Lcom/vino/car3dwall/Readings;->summary(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 256
    const-string v2, "snapshot"

    invoke-direct {p0, v2, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 257
    const-string v2, "values"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->lastInitial:Ljava/lang/String;

    .line 258
    iput-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->initialLogged:Z

    goto :goto_2

    :cond_5
    if-eqz v0, :cond_6

    .line 262
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readingTrace:Ljava/util/function/BiConsumer;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Readings;->trace(Ljava/util/function/BiConsumer;)V

    :cond_6
    :goto_2
    return-void
.end method

.method private watch(I)V
    .locals 4

    .line 450
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 451
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->timeout:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private windowRecord(Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 6

    .line 300
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1000(Lcom/vino/car3dwall/VehicleFeed;)Ljava/util/function/BiConsumer;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 301
    :cond_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 303
    const-string v1, "timer"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->elapsed()J

    move-result-wide v1

    const-string v3, "ms"

    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->elapsed()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xfa

    cmp-long v0, v1, v3

    if-ltz v0, :cond_1

    const-string p3, "quiet"

    :cond_1
    move-object v5, p3

    .line 304
    const-string v2, "samples"

    const-string v4, "end"

    const-string v0, "field"

    move-object v1, p1

    move-object v3, p2

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "window_batch"

    invoke-direct {p0, p2, p1}, Lcom/vino/car3dwall/VehicleFeed$Session;->deliver(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method


# virtual methods
.method askRead()V
    .locals 4

    .line 399
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->read:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 400
    :cond_0
    const-string v0, "\u7533\u8bf7\u4e2d"

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->access:Ljava/lang/String;

    .line 401
    const-string v0, "\u7b49\u5f85\u6388\u6743"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    .line 402
    const-string v0, "authorization.request"

    const-string v1, "{\"permissions\":{\"readData\":true}}"

    invoke-direct {p0, v0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->send(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->authorizationId:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 403
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->grantTimeout:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void

    .line 399
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed$Session;->completeRequest()V

    return-void
.end method

.method close()V
    .locals 6

    .line 636
    const-string v0, "disconnect"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->flushWindows(Ljava/lang/String;)V

    .line 637
    iget-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v1}, Lcom/vino/car3dwall/VehicleFeed;->access$1100(Lcom/vino/car3dwall/VehicleFeed;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "phase"

    const-string v2, "trigger"

    filled-new-array {v1, v0, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "session"

    invoke-direct {p0, v1, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->emit(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    const/4 v0, 0x0

    .line 638
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->traceActive:Z

    .line 639
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->readings:Lcom/vino/car3dwall/Readings;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/vino/car3dwall/Readings;->trace(Ljava/util/function/BiConsumer;)V

    .line 640
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v1

    iget-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->grantTimeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 641
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v1

    iget-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 642
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object v1

    iget-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->delayedSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 643
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    if-nez v1, :cond_1

    return-void

    .line 644
    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 646
    :try_start_0
    const-string v4, "com.wzw.bydmodule.uiplus.IUiplusApi"

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 647
    iget-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 648
    iget-object v4, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->host:Landroid/os/IBinder;

    const/4 v5, 0x6

    invoke-interface {v4, v5, v1, v3, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 652
    iput-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    .line 653
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 654
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 655
    throw v0

    .line 652
    :catch_0
    :goto_0
    iput-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    .line 653
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 654
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-void
.end method

.method synthetic lambda$completeRequest$4$com-vino-car3dwall-VehicleFeed$Session()V
    .locals 2

    .line 555
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$400(Lcom/vino/car3dwall/VehicleFeed;)Lcom/vino/car3dwall/VehicleFeed$Session;

    move-result-object v0

    if-eq v0, p0, :cond_0

    return-void

    .line 556
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/vino/car3dwall/VehicleFeed;->access$1602(Lcom/vino/car3dwall/VehicleFeed;Z)Z

    .line 557
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1700(Lcom/vino/car3dwall/VehicleFeed;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-virtual {v0}, Lcom/vino/car3dwall/VehicleFeed;->disconnect()V

    goto :goto_0

    .line 558
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1800(Lcom/vino/car3dwall/VehicleFeed;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$1900(Lcom/vino/car3dwall/VehicleFeed;)V

    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$new$0$com-vino-car3dwall-VehicleFeed$Session()V
    .locals 1

    .line 224
    const-string v0, "timer"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->flushWindows(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onTransact$1$com-vino-car3dwall-VehicleFeed$Session(JLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 344
    const-string v0, "bad_data"

    iget-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->retired:Z

    const-string v2, "stale_session"

    if-eqz v1, :cond_1

    .line 345
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {p1}, Lcom/vino/car3dwall/VehicleFeed;->access$400(Lcom/vino/car3dwall/VehicleFeed;)Lcom/vino/car3dwall/VehicleFeed$Session;

    move-result-object p1

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 346
    invoke-direct {p1, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;->stale(Ljava/lang/String;)V

    :cond_0
    return-void

    .line 349
    :cond_1
    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    if-nez v1, :cond_2

    return-void

    .line 350
    :cond_2
    iput-wide p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->receivedAt:J

    const-wide/16 p1, 0x0

    .line 352
    :try_start_0
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_3

    invoke-direct {p0, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;->stale(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    if-nez p4, :cond_4

    .line 353
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->stale(Ljava/lang/String;)V

    goto :goto_0

    .line 354
    :cond_4
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p3}, Lcom/vino/car3dwall/VehicleFeed$Session;->receive(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p3

    goto :goto_1

    .line 356
    :catch_0
    :try_start_1
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->stale(Ljava/lang/String;)V

    .line 357
    const-string p3, "\u6570\u636e\u683c\u5f0f\u5f02\u5e38"

    invoke-direct {p0, p3}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 358
    :goto_0
    iput-wide p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->receivedAt:J

    return-void

    :goto_1
    iput-wide p1, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->receivedAt:J

    throw p3
.end method

.method synthetic lambda$open$2$com-vino-car3dwall-VehicleFeed$Session()V
    .locals 3

    .line 383
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$400(Lcom/vino/car3dwall/VehicleFeed;)Lcom/vino/car3dwall/VehicleFeed$Session;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    const-string v1, "BydModule"

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/vino/car3dwall/VehicleFeed;->access$700(Lcom/vino/car3dwall/VehicleFeed;Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$receive$5$com-vino-car3dwall-VehicleFeed$Session()V
    .locals 1

    .line 581
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$400(Lcom/vino/car3dwall/VehicleFeed;)Lcom/vino/car3dwall/VehicleFeed$Session;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$600(Lcom/vino/car3dwall/VehicleFeed;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$report$3$com-vino-car3dwall-VehicleFeed$Session(Ljava/lang/String;)V
    .locals 1

    .line 395
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$400(Lcom/vino/car3dwall/VehicleFeed;)Lcom/vino/car3dwall/VehicleFeed$Session;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$2000(Lcom/vino/car3dwall/VehicleFeed;)Ljava/util/function/Consumer;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$send$6$com-vino-car3dwall-VehicleFeed$Session()V
    .locals 1

    .line 629
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$400(Lcom/vino/car3dwall/VehicleFeed;)Lcom/vino/car3dwall/VehicleFeed$Session;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v0}, Lcom/vino/car3dwall/VehicleFeed;->access$600(Lcom/vino/car3dwall/VehicleFeed;)V

    :cond_0
    return-void
.end method

.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x5f4e5446

    .line 335
    const-string v1, "com.wzw.bydmodule.uiplus.IUiplusCallback"

    const/4 v2, 0x1

    if-ne p1, v0, :cond_0

    .line 336
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_0
    if-eq p1, v2, :cond_1

    .line 339
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 340
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 341
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 342
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 343
    invoke-static {}, Lcom/vino/car3dwall/VehicleFeed;->access$500()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda2;

    move-object v3, p2

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v2
.end method

.method open()V
    .locals 5

    .line 364
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->retired:Z

    if-eqz v0, :cond_0

    return-void

    .line 365
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 367
    :try_start_0
    const-string v2, "com.wzw.bydmodule.uiplus.IUiplusApi"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 368
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 369
    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v2}, Lcom/vino/car3dwall/VehicleFeed;->access$1200(Lcom/vino/car3dwall/VehicleFeed;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 370
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 371
    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->host:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 372
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 373
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 374
    const-string v3, "error"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v2, "\u4f1a\u8bdd\u88ab\u62d2\u7edd"

    invoke-direct {p0, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 386
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 375
    :cond_1
    :try_start_1
    const-string v3, "result"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 376
    const-string v3, "sessionId"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->id:Ljava/lang/String;

    .line 377
    iget-boolean v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->retired:Z

    if-eqz v3, :cond_2

    goto :goto_0

    .line 378
    :cond_2
    const-string v3, "backendReady"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->ready:Z

    .line 379
    const-string v3, "permissions"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/vino/car3dwall/VehicleFeed$Session;->permissions(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v2

    goto :goto_3

    :catch_0
    move-exception v2

    goto :goto_1

    :catch_1
    move-exception v2

    goto :goto_1

    :catch_2
    move-exception v2

    .line 381
    :goto_1
    :try_start_2
    const-string v3, "\u4f1a\u8bdd\u5efa\u7acb\u5931\u8d25"

    invoke-direct {p0, v3}, Lcom/vino/car3dwall/VehicleFeed$Session;->report(Ljava/lang/String;)V

    .line 382
    instance-of v2, v2, Ljava/lang/SecurityException;

    if-nez v2, :cond_3

    .line 383
    iget-object v2, p0, Lcom/vino/car3dwall/VehicleFeed$Session;->this$0:Lcom/vino/car3dwall/VehicleFeed;

    invoke-static {v2}, Lcom/vino/car3dwall/VehicleFeed;->access$1300(Lcom/vino/car3dwall/VehicleFeed;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/vino/car3dwall/VehicleFeed$Session$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 385
    :cond_3
    :goto_2
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 386
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 385
    :goto_3
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 386
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 387
    throw v2
.end method
