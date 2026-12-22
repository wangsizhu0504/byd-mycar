.class final Lcom/vino/car3dwall/VehicleFeed;
.super Ljava/lang/Object;
.source "VehicleFeed.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/VehicleFeed$Session;
    }
.end annotation


# static fields
.field private static final API:Ljava/lang/String; = "com.wzw.bydmodule.uiplus.IUiplusApi"

.field private static final BYD_MODULE_PACKAGE:Ljava/lang/String; = "com.wzw.bydmodule"

.field private static final CALLBACK:Ljava/lang/String; = "com.wzw.bydmodule.uiplus.IUiplusCallback"

.field private static final EMPTY:Ljava/lang/String; = "{fields:{},canRequest:false,host:\'\u672a\u8fde\u63a5\'}"

.field private static final HAN_DMI:Ljava/lang/String; = "han-dmi-2023"

.field private static final LOCAL_SESSION:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final STARTUP_SNAPSHOT_MS:I = 0x384

.field private static final WINDOW_FLUSH_MS:I = 0x15e

.field private static final WINDOW_LIMIT:I = 0x18

.field private static final worker:Landroid/os/Handler;


# instance fields
.field private final app:Landroid/content/Context;

.field private authorizing:Z

.field private connection:Landroid/content/ServiceConnection;

.field private final diagnostic:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private diagnosticVisible:Z

.field private final display:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile hanDmiSelected:Z

.field private hostLabel:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private modelRefreshAfterAuthorization:Z

.field private reason:Ljava/lang/String;

.field private final reconnect:Ljava/lang/Runnable;

.field private volatile session:Lcom/vino/car3dwall/VehicleFeed$Session;

.field private started:Z

.field private visible:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/vino/car3dwall/VehicleFeed;->LOCAL_SESSION:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 39
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Han-read"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 41
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/vino/car3dwall/VehicleFeed;->worker:Landroid/os/Handler;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, p2, v0}, Lcom/vino/car3dwall/VehicleFeed;-><init>(Landroid/content/Context;Ljava/util/function/Consumer;Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/util/function/Consumer;Ljava/util/function/BiConsumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->main:Landroid/os/Handler;

    .line 49
    const-string v0, "cold_start"

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->reason:Ljava/lang/String;

    .line 55
    new-instance v0, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/VehicleFeed;)V

    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->reconnect:Ljava/lang/Runnable;

    .line 60
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->app:Landroid/content/Context;

    .line 61
    iput-object p2, p0, Lcom/vino/car3dwall/VehicleFeed;->display:Ljava/util/function/Consumer;

    .line 62
    iput-object p3, p0, Lcom/vino/car3dwall/VehicleFeed;->diagnostic:Ljava/util/function/BiConsumer;

    return-void
.end method

.method static synthetic access$000(Lcom/vino/car3dwall/VehicleFeed;)Landroid/content/ServiceConnection;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->connection:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static synthetic access$100(Lcom/vino/car3dwall/VehicleFeed;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed;->clearSession()V

    return-void
.end method

.method static synthetic access$1000(Lcom/vino/car3dwall/VehicleFeed;)Ljava/util/function/BiConsumer;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->diagnostic:Ljava/util/function/BiConsumer;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/vino/car3dwall/VehicleFeed;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/vino/car3dwall/VehicleFeed;->diagnosticVisible:Z

    return p0
.end method

.method static synthetic access$1200(Lcom/vino/car3dwall/VehicleFeed;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->app:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/vino/car3dwall/VehicleFeed;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/vino/car3dwall/VehicleFeed;Z)Z
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed;->verifiedRearFogHost(Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lcom/vino/car3dwall/VehicleFeed;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/vino/car3dwall/VehicleFeed;->hanDmiSelected:Z

    return p0
.end method

.method static synthetic access$1602(Lcom/vino/car3dwall/VehicleFeed;Z)Z
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed;->authorizing:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/vino/car3dwall/VehicleFeed;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/vino/car3dwall/VehicleFeed;->visible:Z

    return p0
.end method

.method static synthetic access$1800(Lcom/vino/car3dwall/VehicleFeed;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/vino/car3dwall/VehicleFeed;->modelRefreshAfterAuthorization:Z

    return p0
.end method

.method static synthetic access$1900(Lcom/vino/car3dwall/VehicleFeed;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed;->refreshModelStream()V

    return-void
.end method

.method static synthetic access$200(Lcom/vino/car3dwall/VehicleFeed;)Ljava/lang/String;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->hostLabel:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/vino/car3dwall/VehicleFeed;)Ljava/util/function/Consumer;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->display:Ljava/util/function/Consumer;

    return-object p0
.end method

.method static synthetic access$202(Lcom/vino/car3dwall/VehicleFeed;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->hostLabel:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/vino/car3dwall/VehicleFeed;)Ljava/lang/String;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->reason:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/vino/car3dwall/VehicleFeed;)Lcom/vino/car3dwall/VehicleFeed$Session;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/vino/car3dwall/VehicleFeed;->session:Lcom/vino/car3dwall/VehicleFeed$Session;

    return-object p0
.end method

.method static synthetic access$402(Lcom/vino/car3dwall/VehicleFeed;Lcom/vino/car3dwall/VehicleFeed$Session;)Lcom/vino/car3dwall/VehicleFeed$Session;
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->session:Lcom/vino/car3dwall/VehicleFeed$Session;

    return-object p1
.end method

.method static synthetic access$500()Landroid/os/Handler;
    .locals 1

    .line 28
    sget-object v0, Lcom/vino/car3dwall/VehicleFeed;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600(Lcom/vino/car3dwall/VehicleFeed;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed;->rebind()V

    return-void
.end method

.method static synthetic access$700(Lcom/vino/car3dwall/VehicleFeed;Z)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/VehicleFeed;->unavailable(Z)V

    return-void
.end method

.method static synthetic access$900()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    .line 28
    sget-object v0, Lcom/vino/car3dwall/VehicleFeed;->LOCAL_SESSION:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method private bind(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 104
    new-instance v0, Lcom/vino/car3dwall/VehicleFeed$1;

    invoke-direct {v0, p0, p1}, Lcom/vino/car3dwall/VehicleFeed$1;-><init>(Lcom/vino/car3dwall/VehicleFeed;Ljava/lang/String;)V

    .line 123
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 124
    iget-object p2, p0, Lcom/vino/car3dwall/VehicleFeed;->app:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-virtual {p2, p1, v0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 125
    iput-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->connection:Landroid/content/ServiceConnection;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 129
    :catch_0
    const-string p1, "\u670d\u52a1\u62d2\u7edd\u8bbf\u95ee"

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->hostLabel:Ljava/lang/String;

    .line 131
    :cond_0
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed;->unbind(Landroid/content/ServiceConnection;)V

    const/4 p1, 0x0

    return p1
.end method

.method private clearSession()V
    .locals 3

    .line 169
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->session:Lcom/vino/car3dwall/VehicleFeed$Session;

    const/4 v1, 0x0

    .line 170
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed;->session:Lcom/vino/car3dwall/VehicleFeed$Session;

    const/4 v1, 0x0

    .line 171
    iput-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed;->authorizing:Z

    .line 172
    iput-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed;->modelRefreshAfterAuthorization:Z

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 173
    invoke-static {v0, v1}, Lcom/vino/car3dwall/VehicleFeed$Session;->access$802(Lcom/vino/car3dwall/VehicleFeed$Session;Z)Z

    sget-object v1, Lcom/vino/car3dwall/VehicleFeed;->worker:Landroid/os/Handler;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->display:Ljava/util/function/Consumer;

    const-string v1, "{fields:{},canRequest:false,host:\'\u672a\u8fde\u63a5\'}"

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$flushDiagnostic$2(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/Runnable;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 78
    :try_start_0
    const-string v0, "export"

    invoke-static {p0, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->access$2100(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_0

    .line 79
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    throw p0

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method

.method private rebind()V
    .locals 4

    .line 157
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleFeed;->disconnect()V

    .line 158
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed;->visible:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed;->reconnect:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private refreshModelStream()V
    .locals 1

    .line 189
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleFeed;->disconnect()V

    .line 190
    const-string v0, "refresh"

    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/VehicleFeed;->start(Ljava/lang/String;)V

    return-void
.end method

.method private start(Ljava/lang/String;Z)V
    .locals 6

    if-nez p1, :cond_0

    .line 88
    const-string v0, ""

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    const-string v3, "visibility_resume"

    const/4 v4, 0x1

    const/4 v5, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v1, "acc_wake"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v5, 0x3

    goto :goto_1

    :sswitch_1
    const-string v1, "refresh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v5, 0x2

    goto :goto_1

    :sswitch_2
    const-string v1, "cold_start"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    move v5, v4

    goto :goto_1

    :sswitch_3
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    move v5, v2

    :goto_1
    packed-switch v5, :pswitch_data_0

    if-eqz p2, :cond_5

    .line 90
    const-string v3, "reconnect"

    :cond_5
    iput-object v3, p0, Lcom/vino/car3dwall/VehicleFeed;->reason:Ljava/lang/String;

    goto :goto_2

    .line 89
    :pswitch_0
    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->reason:Ljava/lang/String;

    .line 92
    :goto_2
    iput-boolean v4, p0, Lcom/vino/car3dwall/VehicleFeed;->started:Z

    .line 93
    iput-boolean v4, p0, Lcom/vino/car3dwall/VehicleFeed;->visible:Z

    .line 94
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/vino/car3dwall/VehicleFeed;->reconnect:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 95
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->connection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_6

    return-void

    .line 96
    :cond_6
    const-string p1, "\u672a\u627e\u5230\u670d\u52a1"

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->hostLabel:Ljava/lang/String;

    .line 97
    const-string p1, "com.wzw.bydmodule"

    const-string p2, ".uiplus.UiplusExternalService"

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/VehicleFeed;->bind(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    const-string p1, "com.wzw.uisetting"

    const-string p2, ".uiplus.external.UiplusExternalService"

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/VehicleFeed;->bind(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_7
    move v2, v4

    .line 99
    :cond_8
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->display:Ljava/util/function/Consumer;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "{fields:{},host:\'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v2, :cond_9

    const-string v0, "\u8fde\u63a5\u4e2d"

    goto :goto_3

    :cond_9
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->hostLabel:Ljava/lang/String;

    :goto_3
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'}"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    if-nez v2, :cond_a

    .line 100
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/vino/car3dwall/VehicleFeed;->reconnect:Ljava/lang/Runnable;

    const-wide/16 v0, 0x3a98

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_a
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x2088d606 -> :sswitch_3
        -0x1857e4b9 -> :sswitch_2
        0x40b292db -> :sswitch_1
        0x7fbcfaa2 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private unavailable(Z)V
    .locals 3

    .line 149
    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleFeed;->disconnect()V

    .line 150
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed;->visible:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 151
    const-string p1, "com.wzw.uisetting"

    const-string v0, ".uiplus.external.UiplusExternalService"

    invoke-direct {p0, p1, v0}, Lcom/vino/car3dwall/VehicleFeed;->bind(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 152
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->display:Ljava/util/function/Consumer;

    const-string v0, "{fields:{},host:\'\u670d\u52a1\u6682\u4e0d\u53ef\u7528\'}"

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 153
    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->reconnect:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3a98

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private unbind(Landroid/content/ServiceConnection;)V
    .locals 1

    .line 143
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->app:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private verifiedRearFogHost(Z)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 194
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 196
    :cond_0
    :try_start_0
    const-string p1, "2.2.1.51"

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.wzw.bydmodule"

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method authorize()V
    .locals 3

    .line 203
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->session:Lcom/vino/car3dwall/VehicleFeed$Session;

    if-eqz v0, :cond_1

    .line 204
    iget-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed;->authorizing:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 205
    iput-boolean v1, p0, Lcom/vino/car3dwall/VehicleFeed;->authorizing:Z

    .line 206
    sget-object v1, Lcom/vino/car3dwall/VehicleFeed;->worker:Landroid/os/Handler;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda3;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method disconnect()V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->connection:Landroid/content/ServiceConnection;

    const/4 v1, 0x0

    .line 163
    iput-object v1, p0, Lcom/vino/car3dwall/VehicleFeed;->connection:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_0

    .line 164
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/VehicleFeed;->unbind(Landroid/content/ServiceConnection;)V

    .line 165
    :cond_0
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed;->clearSession()V

    return-void
.end method

.method flushDiagnostic(Ljava/lang/Runnable;)V
    .locals 3

    .line 76
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->session:Lcom/vino/car3dwall/VehicleFeed$Session;

    .line 77
    sget-object v1, Lcom/vino/car3dwall/VehicleFeed;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, p1}, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$new$0$com-vino-car3dwall-VehicleFeed()V
    .locals 2

    .line 55
    const-string v0, "reconnect"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/vino/car3dwall/VehicleFeed;->start(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$setDiagnosticVisible$1$com-vino-car3dwall-VehicleFeed(ZLcom/vino/car3dwall/VehicleFeed$Session;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    .line 69
    const-string v0, "hidden"

    invoke-static {p2, v0}, Lcom/vino/car3dwall/VehicleFeed$Session;->access$2100(Lcom/vino/car3dwall/VehicleFeed$Session;Ljava/lang/String;)V

    .line 70
    :cond_0
    iput-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed;->diagnosticVisible:Z

    if-eqz p2, :cond_1

    .line 71
    invoke-static {p2}, Lcom/vino/car3dwall/VehicleFeed$Session;->access$2200(Lcom/vino/car3dwall/VehicleFeed$Session;)V

    :cond_1
    return-void
.end method

.method modelChanged(Ljava/lang/String;)V
    .locals 1

    .line 180
    const-string v0, "han-dmi-2023"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 181
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed;->hanDmiSelected:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 182
    :cond_0
    iput-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed;->hanDmiSelected:Z

    .line 183
    iget-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed;->visible:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/vino/car3dwall/VehicleFeed;->connection:Landroid/content/ServiceConnection;

    if-nez p1, :cond_1

    goto :goto_0

    .line 184
    :cond_1
    iget-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed;->authorizing:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/vino/car3dwall/VehicleFeed;->modelRefreshAfterAuthorization:Z

    goto :goto_0

    .line 185
    :cond_2
    invoke-direct {p0}, Lcom/vino/car3dwall/VehicleFeed;->refreshModelStream()V

    :cond_3
    :goto_0
    return-void
.end method

.method setDiagnosticVisible(Z)V
    .locals 3

    .line 66
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->diagnostic:Ljava/util/function/BiConsumer;

    if-nez v0, :cond_0

    return-void

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->session:Lcom/vino/car3dwall/VehicleFeed$Session;

    .line 68
    sget-object v1, Lcom/vino/car3dwall/VehicleFeed;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1, v0}, Lcom/vino/car3dwall/VehicleFeed$$ExternalSyntheticLambda4;-><init>(Lcom/vino/car3dwall/VehicleFeed;ZLcom/vino/car3dwall/VehicleFeed$Session;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method start()V
    .locals 1

    .line 83
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed;->started:Z

    if-eqz v0, :cond_0

    const-string v0, "visibility_resume"

    goto :goto_0

    :cond_0
    const-string v0, "cold_start"

    :goto_0
    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/VehicleFeed;->start(Ljava/lang/String;)V

    return-void
.end method

.method start(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, v0}, Lcom/vino/car3dwall/VehicleFeed;->start(Ljava/lang/String;Z)V

    return-void
.end method

.method stop()V
    .locals 2

    const/4 v0, 0x0

    .line 136
    iput-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed;->visible:Z

    .line 137
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleFeed;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleFeed;->reconnect:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 139
    iget-boolean v0, p0, Lcom/vino/car3dwall/VehicleFeed;->authorizing:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/vino/car3dwall/VehicleFeed;->disconnect()V

    :cond_0
    return-void
.end method
