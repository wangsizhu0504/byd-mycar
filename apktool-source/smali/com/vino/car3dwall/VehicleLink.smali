.class final Lcom/vino/car3dwall/VehicleLink;
.super Ljava/lang/Object;
.source "VehicleLink.java"


# instance fields
.field private bridge:Lorg/json/JSONObject;

.field private final detailConsent:Ljava/util/function/BooleanSupplier;

.field private final display:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/vino/car3dwall/CarState;",
            ">;"
        }
    .end annotation
.end field

.field private final feed:Lcom/vino/car3dwall/VehicleFeed;

.field private final log:Lcom/vino/car3dwall/DriveLog;

.field private final model:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final prefs:Landroid/content/SharedPreferences;

.field private started:J

.field private visible:Z

.field private wallpaper:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/function/Consumer;Lcom/vino/car3dwall/DriveLog;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Lcom/vino/car3dwall/CarState;",
            ">;",
            "Lcom/vino/car3dwall/DriveLog;",
            ")V"
        }
    .end annotation

    .line 25
    new-instance v4, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda0;-><init>()V

    new-instance v5, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda1;-><init>()V

    new-instance v6, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda2;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/VehicleLink;-><init>(Landroid/content/Context;Ljava/util/function/Consumer;Lcom/vino/car3dwall/DriveLog;Ljava/util/function/Supplier;Ljava/util/function/IntSupplier;Ljava/util/function/BooleanSupplier;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/util/function/Consumer;Lcom/vino/car3dwall/DriveLog;Ljava/util/function/Supplier;Ljava/util/function/IntSupplier;Ljava/util/function/BooleanSupplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Lcom/vino/car3dwall/CarState;",
            ">;",
            "Lcom/vino/car3dwall/DriveLog;",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/function/IntSupplier;",
            "Ljava/util/function/BooleanSupplier;",
            ")V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->bridge:Lorg/json/JSONObject;

    .line 30
    iput-object p3, p0, Lcom/vino/car3dwall/VehicleLink;->log:Lcom/vino/car3dwall/DriveLog;

    .line 31
    iput-object p6, p0, Lcom/vino/car3dwall/VehicleLink;->detailConsent:Ljava/util/function/BooleanSupplier;

    .line 32
    iput-object p4, p0, Lcom/vino/car3dwall/VehicleLink;->model:Ljava/util/function/Supplier;

    .line 33
    const-string p6, "drive"

    const/4 v0, 0x0

    invoke-virtual {p1, p6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p6

    iput-object p6, p0, Lcom/vino/car3dwall/VehicleLink;->prefs:Landroid/content/SharedPreferences;

    .line 34
    iput-object p2, p0, Lcom/vino/car3dwall/VehicleLink;->display:Ljava/util/function/Consumer;

    .line 35
    new-instance p2, Lcom/vino/car3dwall/VehicleFeed;

    new-instance p6, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda3;

    invoke-direct {p6, p0}, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda3;-><init>(Lcom/vino/car3dwall/VehicleLink;)V

    new-instance v0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;

    invoke-direct {v0, p4, p5, p1, p3}, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Supplier;Ljava/util/function/IntSupplier;Landroid/content/Context;Lcom/vino/car3dwall/DriveLog;)V

    invoke-direct {p2, p1, p6, v0}, Lcom/vino/car3dwall/VehicleFeed;-><init>(Landroid/content/Context;Ljava/util/function/Consumer;Ljava/util/function/BiConsumer;)V

    iput-object p2, p0, Lcom/vino/car3dwall/VehicleLink;->feed:Lcom/vino/car3dwall/VehicleFeed;

    return-void
.end method

.method static synthetic lambda$new$0()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic lambda$new$1()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$new$2()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$new$3(Ljava/util/function/Supplier;Ljava/util/function/IntSupplier;Landroid/content/Context;Lcom/vino/car3dwall/DriveLog;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 7

    .line 36
    const-string v0, "session"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 37
    const-string v1, "decision"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    const-string v1, "field"

    invoke-virtual {p5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "display.dayNightMode"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 38
    :goto_0
    invoke-virtual {p5}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-nez v0, :cond_2

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v2

    :cond_2
    :goto_1
    add-int/2addr v4, v3

    const/4 v3, 0x2

    mul-int/2addr v3, v4

    new-array v3, v3, [Ljava/lang/Object;

    .line 40
    invoke-virtual {p5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 41
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    add-int/lit8 v6, v2, 0x1

    .line 42
    aput-object v5, v3, v2

    add-int/lit8 v2, v2, 0x2

    .line 43
    invoke-virtual {p5, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v3, v6

    goto :goto_2

    :cond_3
    if-eqz v0, :cond_4

    add-int/lit8 p1, v2, 0x1

    .line 46
    const-string p2, "model"

    aput-object p2, v3, v2

    .line 47
    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    aput-object p0, v3, p1

    goto :goto_3

    :cond_4
    if-eqz v1, :cond_5

    add-int/lit8 p0, v2, 0x1

    .line 49
    const-string v0, "theme_source"

    aput-object v0, v3, v2

    .line 50
    invoke-interface {p1}, Ljava/util/function/IntSupplier;->getAsInt()I

    move-result p1

    const-string v0, "after"

    const/4 v1, -0x1

    invoke-virtual {p5, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p5

    .line 51
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p2, p2, 0x30

    .line 50
    invoke-static {p1, p5, p2}, Lcom/vino/car3dwall/VehicleLink;->themeSource(III)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, p0

    .line 53
    :cond_5
    :goto_3
    const-string p0, "vehicle_detail"

    invoke-virtual {p3, p0, p4, v3}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private requestIfNeeded()V
    .locals 3

    .line 97
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleLink;->wallpaper:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->bridge:Lorg/json/JSONObject;

    const-string v1, "canRequest"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "requested"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleLink;->authorize()V

    :cond_1
    :goto_0
    return-void
.end method

.method static themeSource(III)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 58
    const-string p0, "manual"

    return-object p0

    :cond_0
    const/16 p0, 0x10

    if-eq p1, p0, :cond_4

    const/16 v0, 0x20

    if-ne p1, v0, :cond_1

    goto :goto_2

    :cond_1
    if-eq p2, p0, :cond_3

    if-ne p2, v0, :cond_2

    goto :goto_0

    .line 60
    :cond_2
    const-string p0, "time"

    goto :goto_1

    :cond_3
    :goto_0
    const-string p0, "system"

    :goto_1
    return-object p0

    .line 59
    :cond_4
    :goto_2
    const-string p0, "vehicle"

    return-object p0
.end method


# virtual methods
.method authorize()V
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "requested"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 103
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->feed:Lcom/vino/car3dwall/VehicleFeed;

    invoke-virtual {v0}, Lcom/vino/car3dwall/VehicleFeed;->authorize()V

    return-void
.end method

.method diagnosticConsentChanged()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->feed:Lcom/vino/car3dwall/VehicleFeed;

    iget-boolean v1, p0, Lcom/vino/car3dwall/VehicleLink;->visible:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleLink;->detailConsent:Ljava/util/function/BooleanSupplier;

    invoke-interface {v1}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/VehicleFeed;->setDiagnosticVisible(Z)V

    return-void
.end method

.method flushDiagnostic(Ljava/lang/Runnable;)V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->feed:Lcom/vino/car3dwall/VehicleFeed;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleFeed;->flushDiagnostic(Ljava/lang/Runnable;)V

    return-void
.end method

.method modelChanged()V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->feed:Lcom/vino/car3dwall/VehicleFeed;

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleLink;->model:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/VehicleFeed;->modelChanged(Ljava/lang/String;)V

    return-void
.end method

.method receive(Ljava/lang/String;)V
    .locals 6

    .line 107
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->bridge:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 108
    :catch_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleLink;->bridge:Lorg/json/JSONObject;

    .line 109
    :goto_0
    iget-wide v0, p0, Lcom/vino/car3dwall/VehicleLink;->started:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/vino/car3dwall/VehicleLink;->bridge:Lorg/json/JSONObject;

    const-string v0, "updated"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    .line 110
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleLink;->log:Lcom/vino/car3dwall/DriveLog;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/vino/car3dwall/VehicleLink;->started:J

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "ms"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "vehicle"

    const-string v4, "first_snapshot"

    invoke-virtual {p1, v1, v4, v0}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 111
    iput-wide v2, p0, Lcom/vino/car3dwall/VehicleLink;->started:J

    .line 113
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleLink;->display:Ljava/util/function/Consumer;

    new-instance v0, Lcom/vino/car3dwall/CarState;

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleLink;->bridge:Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lcom/vino/car3dwall/CarState;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 114
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleLink;->requestIfNeeded()V

    return-void
.end method

.method refresh()V
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleLink;->stop()V

    .line 82
    const-string v0, "refresh"

    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/VehicleLink;->start(Ljava/lang/String;)V

    return-void
.end method

.method start()V
    .locals 1

    .line 64
    const-string v0, "cold_start"

    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/VehicleLink;->start(Ljava/lang/String;)V

    return-void
.end method

.method start(Ljava/lang/String;)V
    .locals 2

    .line 67
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/VehicleLink;->started:J

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleLink;->visible:Z

    .line 69
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleLink;->diagnosticConsentChanged()V

    .line 70
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleLink;->modelChanged()V

    .line 71
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->feed:Lcom/vino/car3dwall/VehicleFeed;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleFeed;->start(Ljava/lang/String;)V

    return-void
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x0

    .line 75
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleLink;->visible:Z

    .line 76
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleLink;->diagnosticConsentChanged()V

    .line 77
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink;->feed:Lcom/vino/car3dwall/VehicleFeed;

    invoke-virtual {v0}, Lcom/vino/car3dwall/VehicleFeed;->stop()V

    return-void
.end method

.method wallpaper(Z)V
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/vino/car3dwall/VehicleLink;->wallpaper:Z

    .line 93
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleLink;->requestIfNeeded()V

    return-void
.end method
