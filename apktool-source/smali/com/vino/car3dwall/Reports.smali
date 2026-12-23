.class final Lcom/vino/car3dwall/Reports;
.super Ljava/lang/Object;
.source "Reports.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Reports$Page;
    }
.end annotation


# static fields
.field static final WEBSITE:Ljava/lang/String; = "https://github.com/wangsizhu0504/byd-mycar"


# instance fields
.field api:Lcom/vino/car3dwall/DriveApi;

.field private beforeArchive:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final desk:Lcom/vino/car3dwall/Desk;

.field detail:Ljava/lang/String;

.field private final log:Lcom/vino/car3dwall/DriveLog;

.field private final main:Landroid/os/Handler;

.field private final network:Ljava/util/concurrent/ExecutorService;

.field final notices:Lcom/vino/car3dwall/Announcements;

.field volatile page:Lcom/vino/car3dwall/Reports$Page;

.field private final redraw:Ljava/lang/Runnable;

.field private selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

.field private serial:I

.field private update:Lcom/vino/car3dwall/DriveApi$Update;

.field final usage:Lcom/vino/car3dwall/UsageReporter;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/vino/car3dwall/Desk;Lcom/vino/car3dwall/DriveLog;Ljava/lang/Runnable;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/vino/car3dwall/Reports;->main:Landroid/os/Handler;

    .line 15
    new-instance v0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Reports;->network:Ljava/util/concurrent/ExecutorService;

    .line 22
    new-instance v0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda4;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Reports;->beforeArchive:Ljava/util/function/Consumer;

    .line 25
    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    iput-object v0, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    .line 32
    iput-object p1, p0, Lcom/vino/car3dwall/Reports;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iput-object p3, p0, Lcom/vino/car3dwall/Reports;->log:Lcom/vino/car3dwall/DriveLog;

    iput-object p4, p0, Lcom/vino/car3dwall/Reports;->redraw:Ljava/lang/Runnable;

    .line 33
    new-instance p3, Lcom/vino/car3dwall/DriveApi;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/vino/car3dwall/DriveApi;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Lcom/vino/car3dwall/Reports;->api:Lcom/vino/car3dwall/DriveApi;

    .line 34
    new-instance p3, Lcom/vino/car3dwall/UsageReporter;

    const-string v0, "usageV1"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-direct {p3, p1, v0, p0, p2}, Lcom/vino/car3dwall/UsageReporter;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;Lcom/vino/car3dwall/Reports;Lcom/vino/car3dwall/Desk;)V

    iput-object p3, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    .line 35
    new-instance p3, Lcom/vino/car3dwall/Announcements;

    invoke-direct {p3, p1, p0, p2, p4}, Lcom/vino/car3dwall/Announcements;-><init>(Landroid/content/Context;Lcom/vino/car3dwall/Reports;Lcom/vino/car3dwall/Desk;Ljava/lang/Runnable;)V

    iput-object p3, p0, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    return-void
.end method

.method static awaitingUpload(Lcom/vino/car3dwall/Reports$Page;)Z
    .locals 1

    .line 75
    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->PACKING:Lcom/vino/car3dwall/Reports$Page;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->CONFIRM:Lcom/vino/car3dwall/Reports$Page;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private invalidateSelection()V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/vino/car3dwall/UploadConfirmation$Selection;->invalidate()V

    :cond_0
    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "DriveNetwork"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$upload$5(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 123
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "archive"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private prepareSelection()V
    .locals 4

    .line 89
    iget v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    .line 90
    invoke-direct {p0}, Lcom/vino/car3dwall/Reports;->invalidateSelection()V

    .line 91
    new-instance v1, Lcom/vino/car3dwall/UploadConfirmation$Selection;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/vino/car3dwall/UploadConfirmation$Selection;-><init>(Z)V

    .line 92
    iput-object v1, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    .line 93
    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->PACKING:Lcom/vino/car3dwall/Reports$Page;

    const-string v3, ""

    invoke-direct {p0, v2, v3}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    .line 94
    iget-object v2, p0, Lcom/vino/car3dwall/Reports;->beforeArchive:Ljava/util/function/Consumer;

    new-instance v3, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0, v1}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/Reports;ILcom/vino/car3dwall/UploadConfirmation$Selection;)V

    invoke-interface {v2, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 54
    :try_start_0
    iput-object p2, p0, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    iput-object p1, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget p2, p1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lcom/vino/car3dwall/Desk;->revision:I

    .line 55
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->redraw:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :catchall_0
    move-exception p1

    .line 55
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private upload(Lcom/vino/car3dwall/Journal$Archive;)V
    .locals 3

    .line 117
    iget v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    .line 118
    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->UPLOADING:Lcom/vino/car3dwall/Reports$Page;

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    .line 119
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->network:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, p1, v0}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda9;-><init>(Lcom/vino/car3dwall/Reports;Lcom/vino/car3dwall/Journal$Archive;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method action()V
    .locals 3

    .line 164
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports$Page;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/16 v1, 0x8

    const/16 v2, 0x9

    if-eq v0, v1, :cond_1

    if-eq v0, v2, :cond_0

    .line 177
    invoke-virtual {p0}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {p0}, Lcom/vino/car3dwall/Reports;->check()V

    goto :goto_0

    .line 167
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    invoke-virtual {v0, v2}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    .line 168
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->update:Lcom/vino/car3dwall/DriveApi$Update;

    iget-object v0, v0, Lcom/vino/car3dwall/DriveApi$Update;->url:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/Reports;->openLink(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_0

    .line 169
    :cond_2
    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->OPEN_FAILED:Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u4e0b\u8f7d\u9875\u9762"

    invoke-direct {p0, v0, v1}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    goto :goto_0

    .line 173
    :cond_3
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 174
    :try_start_0
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->FAILED:Lcom/vino/car3dwall/Reports$Page;

    if-ne v1, v2, :cond_4

    invoke-direct {p0}, Lcom/vino/car3dwall/Reports;->prepareSelection()V

    .line 175
    :cond_4
    monitor-exit v0

    :goto_0
    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_5
    return-void
.end method

.method beforeArchive(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Runnable;",
            ">;)V"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lcom/vino/car3dwall/Reports;->beforeArchive:Ljava/util/function/Consumer;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method check()V
    .locals 3

    .line 137
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    .line 138
    iget v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    .line 139
    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->CHECKING:Lcom/vino/car3dwall/Reports$Page;

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    .line 140
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->network:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/Reports;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method confirmUpload(Lcom/vino/car3dwall/UploadConfirmation;J)V
    .locals 3

    .line 109
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 110
    :try_start_0
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->CONFIRM:Lcom/vino/car3dwall/Reports$Page;

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    if-nez v1, :cond_0

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {v1, p1, p2, p3}, Lcom/vino/car3dwall/UploadConfirmation$Selection;->take(Lcom/vino/car3dwall/UploadConfirmation;J)Lcom/vino/car3dwall/Journal$Archive;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 112
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Reports;->upload(Lcom/vino/car3dwall/Journal$Archive;)V

    .line 113
    :cond_1
    monitor-exit v0

    return-void

    .line 110
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    .line 113
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method dismiss()V
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 60
    :try_start_0
    iget v1, p0, Lcom/vino/car3dwall/Reports;->serial:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/vino/car3dwall/Reports;->serial:I

    .line 61
    invoke-direct {p0}, Lcom/vino/car3dwall/Reports;->invalidateSelection()V

    .line 62
    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    iput-object v1, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, Lcom/vino/car3dwall/Reports;->update:Lcom/vino/car3dwall/DriveApi$Update;

    .line 64
    const-string v1, ""

    iput-object v1, p0, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    .line 65
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget v2, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/vino/car3dwall/Desk;->revision:I

    .line 66
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method interaction()V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    invoke-virtual {v0}, Lcom/vino/car3dwall/UsageReporter;->interaction()V

    return-void
.end method

.method synthetic lambda$check$10$com-vino-car3dwall-Reports(I)V
    .locals 1

    .line 151
    iget v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    if-ne v0, p1, :cond_0

    sget-object p1, Lcom/vino/car3dwall/Reports$Page;->CHECK_FAILED:Lcom/vino/car3dwall/Reports$Page;

    const-string v0, "\u6682\u65f6\u65e0\u6cd5\u68c0\u67e5\u66f4\u65b0"

    invoke-direct {p0, p1, v0}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$check$11$com-vino-car3dwall-Reports(I)V
    .locals 4

    .line 142
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->api:Lcom/vino/car3dwall/DriveApi;

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->edition:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/DriveApi;->check(Ljava/lang/String;)Lcom/vino/car3dwall/DriveApi$Update;

    move-result-object v0

    .line 143
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->main:Landroid/os/Handler;

    new-instance v2, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, p1, v0}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda11;-><init>(Lcom/vino/car3dwall/Reports;ILcom/vino/car3dwall/DriveApi$Update;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 150
    :goto_0
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v2, "network"

    const-string v3, "update_failed"

    invoke-virtual {v1, v2, v3, v0}, Lcom/vino/car3dwall/DriveLog;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 151
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->main:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda12;-><init>(Lcom/vino/car3dwall/Reports;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method synthetic lambda$check$9$com-vino-car3dwall-Reports(ILcom/vino/car3dwall/DriveApi$Update;)V
    .locals 1

    .line 144
    iget v0, p0, Lcom/vino/car3dwall/Reports;->serial:I

    if-eq v0, p1, :cond_0

    return-void

    .line 145
    :cond_0
    iput-object p2, p0, Lcom/vino/car3dwall/Reports;->update:Lcom/vino/car3dwall/DriveApi$Update;

    if-nez p2, :cond_1

    .line 146
    sget-object p1, Lcom/vino/car3dwall/Reports$Page;->LATEST:Lcom/vino/car3dwall/Reports$Page;

    const-string p2, "0.3.0"

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    goto :goto_0

    .line 147
    :cond_1
    sget-object p1, Lcom/vino/car3dwall/Reports$Page;->UPDATE:Lcom/vino/car3dwall/Reports$Page;

    iget-object p2, p2, Lcom/vino/car3dwall/DriveApi$Update;->version:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$prepareSelection$1$com-vino-car3dwall-Reports(ILcom/vino/car3dwall/UploadConfirmation$Selection;Lcom/vino/car3dwall/Journal$Archive;)V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 99
    :try_start_0
    iget v1, p0, Lcom/vino/car3dwall/Reports;->serial:I

    if-ne v1, p1, :cond_2

    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->PACKING:Lcom/vino/car3dwall/Reports$Page;

    if-eq p1, v1, :cond_0

    goto :goto_1

    .line 100
    :cond_0
    invoke-virtual {p2, p3}, Lcom/vino/car3dwall/UploadConfirmation$Selection;->prepared(Lcom/vino/car3dwall/Journal$Archive;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lcom/vino/car3dwall/Reports$Page;->CONFIRM:Lcom/vino/car3dwall/Reports$Page;

    const-string p2, ""

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    goto :goto_0

    .line 101
    :cond_1
    sget-object p1, Lcom/vino/car3dwall/Reports$Page;->FAILED:Lcom/vino/car3dwall/Reports$Page;

    const-string p2, "\u672a\u80fd\u751f\u6210\u65e5\u5fd7"

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    .line 102
    :goto_0
    monitor-exit v0

    return-void

    .line 99
    :cond_2
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    .line 102
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$prepareSelection$2$com-vino-car3dwall-Reports(ILcom/vino/car3dwall/UploadConfirmation$Selection;Lcom/vino/car3dwall/Journal$Archive;)V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->main:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/Reports;ILcom/vino/car3dwall/UploadConfirmation$Selection;Lcom/vino/car3dwall/Journal$Archive;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$prepareSelection$3$com-vino-car3dwall-Reports(ILcom/vino/car3dwall/UploadConfirmation$Selection;)V
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 96
    :try_start_0
    iget v1, p0, Lcom/vino/car3dwall/Reports;->serial:I

    if-ne v1, p1, :cond_1

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    if-ne v1, p2, :cond_1

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->PACKING:Lcom/vino/car3dwall/Reports$Page;

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->log:Lcom/vino/car3dwall/DriveLog;

    new-instance v2, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p1, p2}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;-><init>(Lcom/vino/car3dwall/Reports;ILcom/vino/car3dwall/UploadConfirmation$Selection;)V

    invoke-virtual {v1, v2}, Lcom/vino/car3dwall/DriveLog;->prepare(Ljava/util/function/Consumer;)V

    .line 104
    monitor-exit v0

    return-void

    .line 96
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    .line 104
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$prepareSelection$4$com-vino-car3dwall-Reports(ILcom/vino/car3dwall/UploadConfirmation$Selection;)V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->main:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda10;-><init>(Lcom/vino/car3dwall/Reports;ILcom/vino/car3dwall/UploadConfirmation$Selection;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$upload$6$com-vino-car3dwall-Reports(ILjava/lang/String;)V
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/vino/car3dwall/Reports;->serial:I

    if-ne v1, p1, :cond_0

    sget-object p1, Lcom/vino/car3dwall/Reports$Page;->SENT:Lcom/vino/car3dwall/Reports$Page;

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$upload$7$com-vino-car3dwall-Reports(I)V
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/vino/car3dwall/Reports;->serial:I

    if-ne v1, p1, :cond_0

    sget-object p1, Lcom/vino/car3dwall/Reports$Page;->FAILED:Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "\u4e0a\u4f20\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Reports;->show(Lcom/vino/car3dwall/Reports$Page;Ljava/lang/String;)V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$upload$8$com-vino-car3dwall-Reports(Lcom/vino/car3dwall/Journal$Archive;I)V
    .locals 4

    .line 121
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->context:Landroid/content/Context;

    const-string v1, "driveReceiptsV1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 122
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->api:Lcom/vino/car3dwall/DriveApi;

    const-string v2, "archive"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda5;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v1, p1, v2, v3}, Lcom/vino/car3dwall/DriveApi;->uploadOnce(Lcom/vino/car3dwall/Journal$Archive;Ljava/lang/String;Ljava/util/function/Consumer;)Ljava/lang/String;

    move-result-object p1

    .line 124
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->main:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p2, p1}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda6;-><init>(Lcom/vino/car3dwall/Reports;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 128
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->log:Lcom/vino/car3dwall/DriveLog;

    const-string v1, "network"

    const-string v2, "logs_failed"

    invoke-virtual {v0, v1, v2, p1}, Lcom/vino/car3dwall/DriveLog;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 129
    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->main:Landroid/os/Handler;

    new-instance v0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p2}, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda7;-><init>(Lcom/vino/car3dwall/Reports;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method openLink(Ljava/lang/String;)Z
    .locals 2

    .line 157
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "android.intent.category.BROWSABLE"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x10000000

    .line 158
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 159
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method prepare()V
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 84
    :try_start_0
    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-ne v1, v2, :cond_0

    invoke-direct {p0}, Lcom/vino/car3dwall/Reports;->prepareSelection()V

    .line 85
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method preparedArchive()Lcom/vino/car3dwall/Journal$Archive;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/vino/car3dwall/UploadConfirmation$Selection;->archive()Lcom/vino/car3dwall/Journal$Archive;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method prompt()Lcom/vino/car3dwall/UploadConfirmation;
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->CONFIRM:Lcom/vino/car3dwall/Reports$Page;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->selection:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/vino/car3dwall/UploadConfirmation$Selection;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method rotation()V
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    return-void
.end method

.method settings()V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    return-void
.end method

.method tyres()V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    return-void
.end method

.method viewerStarted()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/UsageReporter;->event(I)V

    :cond_0
    return-void
.end method

.method visible(ZI)V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/UsageReporter;->visible(ZI)V

    if-eqz p1, :cond_0

    .line 44
    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Announcements;->start()V

    :cond_0
    return-void
.end method
