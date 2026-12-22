.class final Lcom/vino/car3dwall/Announcements;
.super Ljava/lang/Object;
.source "Announcements.java"


# static fields
.field static final CLOSE:Landroid/graphics/RectF;

.field static final IMAGE:Landroid/graphics/RectF;

.field static final WIDTH:I = 0x210


# instance fields
.field volatile active:Lcom/vino/car3dwall/Notice;

.field private final context:Landroid/content/Context;

.field private day:Ljava/lang/String;

.field private final desk:Lcom/vino/car3dwall/Desk;

.field private downX:F

.field private downY:F

.field image:Landroid/graphics/Bitmap;

.field private final main:Landroid/os/Handler;

.field maxScroll:F

.field private final prefs:Landroid/content/SharedPreferences;

.field private pressed:Z

.field private recorded:Z

.field private final redraw:Ljava/lang/Runnable;

.field private final reports:Lcom/vino/car3dwall/Reports;

.field scroll:F

.field private startScroll:F

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 17
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x43fa0000    # 500.0f

    const/high16 v2, 0x43870000    # 270.0f

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v4, 0x429c0000    # 78.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Announcements;->IMAGE:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x44020000    # 520.0f

    const/high16 v2, 0x428c0000    # 70.0f

    const/high16 v3, 0x43e50000    # 458.0f

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Announcements;->CLOSE:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/vino/car3dwall/Reports;Lcom/vino/car3dwall/Desk;Ljava/lang/Runnable;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/vino/car3dwall/Announcements;->main:Landroid/os/Handler;

    .line 19
    new-instance v0, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Announcements;->worker:Ljava/util/concurrent/ExecutorService;

    .line 33
    iput-object p1, p0, Lcom/vino/car3dwall/Announcements;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/vino/car3dwall/Announcements;->reports:Lcom/vino/car3dwall/Reports;

    iput-object p3, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    iput-object p4, p0, Lcom/vino/car3dwall/Announcements;->redraw:Ljava/lang/Runnable;

    .line 34
    const-string p2, "driveNotice"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    return-void
.end method

.method private clear()V
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 123
    :try_start_0
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 v1, 0x0

    .line 124
    iput-object v1, p0, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    const/4 v1, 0x0

    iput v1, p0, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    iput v1, p0, Lcom/vino/car3dwall/Announcements;->scroll:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/vino/car3dwall/Announcements;->recorded:Z

    iput-boolean v1, p0, Lcom/vino/car3dwall/Announcements;->pressed:Z

    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    iget v2, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/vino/car3dwall/Desk;->revision:I

    .line 125
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->redraw:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :catchall_0
    move-exception v1

    .line 125
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private display(Lorg/json/JSONObject;)V
    .locals 4

    .line 60
    invoke-static {p1}, Lcom/vino/car3dwall/Notice;->parse(Lorg/json/JSONObject;)Lcom/vino/car3dwall/Notice;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 61
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "seen"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Notice;->shouldShow(Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 63
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter p1

    :try_start_0
    iput-object v0, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    iget v2, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/vino/car3dwall/Desk;->revision:I

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->redraw:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 65
    iget-object p1, v0, Lcom/vino/car3dwall/Notice;->image:Ljava/lang/String;

    if-nez p1, :cond_1

    return-void

    .line 66
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda4;-><init>(Lcom/vino/car3dwall/Announcements;Lcom/vino/car3dwall/Notice;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    .line 63
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_2
    :goto_0
    return-void
.end method

.method private static download(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/4 v0, 0x0

    .line 80
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v1, 0xbb8

    .line 81
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 83
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v2, 0xc8

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    .line 100
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v3

    .line 84
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 85
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0x2000

    .line 86
    new-array v4, v4, [B

    .line 87
    :goto_0
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 88
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/2addr v6, v5

    const/high16 v7, 0x400000

    if-le v6, v7, :cond_2

    if-eqz v1, :cond_1

    .line 99
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 100
    :cond_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v3

    .line 89
    :cond_2
    :try_start_4
    invoke-virtual {v2, v4, v0, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 91
    :cond_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 92
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v4, 0x1

    .line 93
    iput-boolean v4, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 94
    array-length v5, v2

    invoke-static {v2, v0, v5, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 95
    iput-boolean v0, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iput v4, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 96
    :goto_1
    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v4, v5

    const/16 v5, 0x578

    if-gt v4, v5, :cond_6

    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v5, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v4, v5

    const/16 v5, 0x3e8

    if-le v4, v5, :cond_4

    goto :goto_2

    .line 98
    :cond_4
    array-length v4, v2

    invoke-static {v2, v0, v4, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v1, :cond_5

    .line 99
    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 100
    :cond_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    .line 97
    :cond_6
    :goto_2
    :try_start_6
    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v4, v4, 0x2

    iput v4, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_7

    .line 84
    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    :try_start_8
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    .line 100
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 19
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "DriveNotice"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method private record(Lcom/vino/car3dwall/Notice;)V
    .locals 4

    .line 108
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-ne v0, p1, :cond_3

    iget-boolean v0, p0, Lcom/vino/car3dwall/Announcements;->recorded:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 109
    iput-boolean v0, p0, Lcom/vino/car3dwall/Announcements;->recorded:Z

    .line 110
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    const/4 v1, 0x5

    invoke-virtual {v0, p1, v1}, Lcom/vino/car3dwall/UsageReporter;->notice(Lcom/vino/car3dwall/Notice;I)V

    .line 111
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Notice;->forced:Z

    if-eqz p1, :cond_1

    return-void

    .line 112
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pending"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Notice;->once:Z

    if-eqz v0, :cond_2

    .line 114
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    const-string v3, "seen"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 115
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-object v1, v1, Lcom/vino/car3dwall/Notice;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 116
    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 118
    :cond_2
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method back()Z
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 130
    :cond_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Announcements;->recorded:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Notice;->forced:Z

    if-nez v0, :cond_1

    .line 131
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/UsageReporter;->notice(Lcom/vino/car3dwall/Notice;I)V

    .line 132
    invoke-direct {p0}, Lcom/vino/car3dwall/Announcements;->clear()V

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method height()I
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/16 v0, 0xb8

    goto :goto_0

    :cond_0
    const/16 v0, 0x1a4

    :goto_0
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-object v1, v1, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/16 v1, 0x44

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method synthetic lambda$display$3$com-vino-car3dwall-Announcements(Lcom/vino/car3dwall/Notice;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-eq v0, p1, :cond_0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    .line 71
    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter p1

    :try_start_0
    iput-object p2, p0, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    iget-object p2, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    iget v0, p2, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p2, Lcom/vino/car3dwall/Desk;->revision:I

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->redraw:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :catchall_0
    move-exception p2

    .line 71
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method synthetic lambda$display$4$com-vino-car3dwall-Announcements(Lcom/vino/car3dwall/Notice;)V
    .locals 3

    .line 68
    :try_start_0
    iget-object v0, p1, Lcom/vino/car3dwall/Notice;->image:Ljava/lang/String;

    invoke-static {v0}, Lcom/vino/car3dwall/Announcements;->download(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->main:Landroid/os/Handler;

    new-instance v2, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, v0}, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/Announcements;Lcom/vino/car3dwall/Notice;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method synthetic lambda$presented$5$com-vino-car3dwall-Announcements(Lcom/vino/car3dwall/Notice;)V
    .locals 0

    .line 105
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Announcements;->record(Lcom/vino/car3dwall/Notice;)V

    return-void
.end method

.method synthetic lambda$start$1$com-vino-car3dwall-Announcements(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->day:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p2}, Lcom/vino/car3dwall/Announcements;->display(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$start$2$com-vino-car3dwall-Announcements(Ljava/lang/String;)V
    .locals 3

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->api:Lcom/vino/car3dwall/DriveApi;

    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->edition:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/DriveApi;->notice(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->main:Landroid/os/Handler;

    new-instance v2, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0}, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/Announcements;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method presented(Lcom/vino/car3dwall/Notice;)V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->main:Landroid/os/Handler;

    new-instance v1, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/Announcements;Lcom/vino/car3dwall/Notice;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method scale(IIZ)F
    .locals 3

    int-to-float v0, p1

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v0, v1

    int-to-float v1, p2

    const v2, 0x3f68f5c3    # 0.91f

    mul-float/2addr v2, v1

    .line 138
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v2, 0x44040000    # 528.0f

    div-float/2addr v0, v2

    if-nez p3, :cond_1

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x3ef0a3d7    # 0.47f

    goto :goto_1

    :cond_1
    :goto_0
    const p1, 0x3f47ae14    # 0.78f

    :goto_1
    mul-float/2addr v1, p1

    invoke-virtual {p0}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method start()V
    .locals 7

    .line 38
    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v0

    .line 39
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->day:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 40
    :cond_0
    iput-object v0, p0, Lcom/vino/car3dwall/Announcements;->day:Ljava/lang/String;

    .line 41
    invoke-direct {p0}, Lcom/vino/car3dwall/Announcements;->clear()V

    .line 42
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    const-string v2, ""

    const-string v3, "day"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "pending"

    const/16 v4, 0x19

    const-string v5, "build"

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    const/4 v6, 0x0

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v4, :cond_2

    .line 43
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 45
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/vino/car3dwall/Announcements;->display(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void

    .line 50
    :cond_2
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 51
    iget-object v1, p0, Lcom/vino/car3dwall/Announcements;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda5;-><init>(Lcom/vino/car3dwall/Announcements;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method top(IIZ)F
    .locals 3

    int-to-float v0, p2

    const/high16 v1, 0x3f000000    # 0.5f

    if-nez p3, :cond_1

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const v2, 0x3ec51eb8    # 0.385f

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v1

    :goto_1
    mul-float/2addr v0, v2

    .line 141
    invoke-virtual {p0}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0, p1, p2, p3}, Lcom/vino/car3dwall/Announcements;->scale(IIZ)F

    move-result p1

    mul-float/2addr v2, p1

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    return v0
.end method

.method touch(Landroid/view/MotionEvent;IIZ)V
    .locals 5

    .line 145
    iget-boolean v0, p0, Lcom/vino/car3dwall/Announcements;->recorded:Z

    if-nez v0, :cond_0

    return-void

    .line 146
    :cond_0
    invoke-virtual {p0, p2, p3, p4}, Lcom/vino/car3dwall/Announcements;->scale(IIZ)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    int-to-float v2, p2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    div-float/2addr v1, v0

    const/high16 v2, 0x43840000    # 264.0f

    add-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0, p2, p3, p4}, Lcom/vino/car3dwall/Announcements;->top(IIZ)F

    move-result p2

    sub-float/2addr v2, p2

    div-float/2addr v2, v0

    .line 147
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_9

    const/4 p3, 0x0

    if-eq p1, p2, :cond_3

    const/4 p4, 0x2

    if-eq p1, p4, :cond_2

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    const/4 p2, 0x5

    if-eq p1, p2, :cond_1

    goto/16 :goto_2

    .line 150
    :cond_1
    iput-boolean p3, p0, Lcom/vino/car3dwall/Announcements;->pressed:Z

    goto/16 :goto_2

    .line 152
    :cond_2
    iget-boolean p1, p0, Lcom/vino/car3dwall/Announcements;->pressed:Z

    if-eqz p1, :cond_a

    iget p1, p0, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    const/4 p3, 0x0

    cmpl-float p4, p1, p3

    if-lez p4, :cond_a

    .line 153
    iget p4, p0, Lcom/vino/car3dwall/Announcements;->startScroll:F

    iget v0, p0, Lcom/vino/car3dwall/Announcements;->downY:F

    add-float/2addr p4, v0

    sub-float/2addr p4, v2

    invoke-static {p1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Announcements;->scroll:F

    .line 154
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->desk:Lcom/vino/car3dwall/Desk;

    iget p3, p1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p3, p2

    iput p3, p1, Lcom/vino/car3dwall/Desk;->revision:I

    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->redraw:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto/16 :goto_2

    .line 158
    :cond_3
    iget-boolean p1, p0, Lcom/vino/car3dwall/Announcements;->pressed:Z

    if-eqz p1, :cond_a

    iget p1, p0, Lcom/vino/car3dwall/Announcements;->downX:F

    sub-float p1, v1, p1

    float-to-double p1, p1

    iget p4, p0, Lcom/vino/car3dwall/Announcements;->downY:F

    sub-float p4, v2, p4

    float-to-double v3, p4

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    const-wide/high16 v3, 0x4028000000000000L    # 12.0

    cmpl-double p1, p1, v3

    if-lez p1, :cond_4

    goto/16 :goto_2

    .line 159
    :cond_4
    iput-boolean p3, p0, Lcom/vino/car3dwall/Announcements;->pressed:Z

    .line 160
    sget-object p1, Lcom/vino/car3dwall/Announcements;->CLOSE:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/vino/car3dwall/Announcements;->back()Z

    goto/16 :goto_2

    .line 162
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-object p1, p1, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-eqz p1, :cond_6

    const/high16 p1, 0x41e00000    # 28.0f

    cmpl-float p1, v1, p1

    if-ltz p1, :cond_6

    const/high16 p1, 0x43fa0000    # 500.0f

    cmpg-float p1, v1, p1

    if-gtz p1, :cond_6

    invoke-virtual {p0}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result p1

    add-int/lit8 p1, p1, -0x4a

    int-to-float p1, p1

    cmpl-float p1, v2, p1

    if-ltz p1, :cond_6

    invoke-virtual {p0}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result p1

    add-int/lit8 p1, p1, -0x16

    int-to-float p1, p1

    cmpg-float p1, v2, p1

    if-gtz p1, :cond_6

    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-object p1, p1, Lcom/vino/car3dwall/Notice;->link:Ljava/lang/String;

    goto :goto_0

    .line 163
    :cond_6
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_7

    sget-object p1, Lcom/vino/car3dwall/Announcements;->IMAGE:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-object p1, p1, Lcom/vino/car3dwall/Notice;->imageLink:Ljava/lang/String;

    goto :goto_0

    :cond_7
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_a

    .line 165
    iget-object p2, p0, Lcom/vino/car3dwall/Announcements;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p2, p2, Lcom/vino/car3dwall/Reports;->usage:Lcom/vino/car3dwall/UsageReporter;

    iget-object p3, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    sget-object p4, Lcom/vino/car3dwall/Announcements;->IMAGE:Landroid/graphics/RectF;

    invoke-virtual {p4, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p4

    if-eqz p4, :cond_8

    iget-object p4, p0, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    if-eqz p4, :cond_8

    const/16 p4, 0xa

    goto :goto_1

    :cond_8
    const/16 p4, 0xb

    :goto_1
    invoke-virtual {p2, p3, p4}, Lcom/vino/car3dwall/UsageReporter;->notice(Lcom/vino/car3dwall/Notice;I)V

    .line 167
    :try_start_0
    iget-object p2, p0, Lcom/vino/car3dwall/Announcements;->context:Landroid/content/Context;

    new-instance p3, Landroid/content/Intent;

    const-string p4, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p3, p4, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "android.intent.category.BROWSABLE"

    .line 168
    invoke-virtual {p3, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 p3, 0x10000000

    invoke-virtual {p1, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 167
    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 169
    iget-object p1, p0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Notice;->forced:Z

    if-nez p1, :cond_a

    invoke-direct {p0}, Lcom/vino/car3dwall/Announcements;->clear()V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 149
    :cond_9
    iput v1, p0, Lcom/vino/car3dwall/Announcements;->downX:F

    iput v2, p0, Lcom/vino/car3dwall/Announcements;->downY:F

    iget p1, p0, Lcom/vino/car3dwall/Announcements;->scroll:F

    iput p1, p0, Lcom/vino/car3dwall/Announcements;->startScroll:F

    iput-boolean p2, p0, Lcom/vino/car3dwall/Announcements;->pressed:Z

    :catch_0
    :cond_a
    :goto_2
    return-void
.end method
