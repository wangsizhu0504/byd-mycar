.class final Lcom/vino/car3dwall/Journal;
.super Ljava/lang/Object;
.source "Journal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Journal$Archive;
    }
.end annotation


# static fields
.field private static final BATCH:I = 0x2000

.field static final BUCKET:J = 0x493e0L

.field private static final DETAIL:Ljava/lang/String; = "vehicle_detail"

.field static final LIMIT:J = 0x500000L

.field static final RETAIN:J = 0x6ddd00L

.field private static final SHARD:I = 0x40000


# instance fields
.field private final batch:Ljava/io/ByteArrayOutputStream;

.field private batchBucket:J

.field private begin:J

.field private bytes:J

.field private final dir:Ljava/io/File;

.field private elapsed:J

.field private partNumber:J

.field private final parts:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    const-wide/16 v0, -0x1

    .line 20
    iput-wide v0, p0, Lcom/vino/car3dwall/Journal;->begin:J

    .line 21
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x2000

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    iput-object v0, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    .line 33
    iput-object p1, p0, Lcom/vino/car3dwall/Journal;->dir:Ljava/io/File;

    .line 34
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "log directory"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 35
    :cond_1
    :goto_0
    new-instance v0, Lcom/vino/car3dwall/Journal$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/vino/car3dwall/Journal$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 37
    invoke-static {p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 38
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_2

    aget-object v3, p1, v2

    iget-object v4, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {v4, v3}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    iget-wide v4, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 39
    :cond_2
    iget-object p1, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    .line 40
    iget-object p1, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->getLast()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2e

    .line 41
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/16 v2, 0xd

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/vino/car3dwall/Journal;->partNumber:J

    .line 42
    iget-object p1, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->descendingIterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 44
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-static {v0}, Lcom/vino/car3dwall/Journal;->reader(Ljava/io/File;)Ljava/io/BufferedReader;

    move-result-object v0

    move v2, v1

    .line 46
    :catch_0
    :cond_4
    :goto_2
    :try_start_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 47
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/high16 v5, 0x40000

    if-le v4, v5, :cond_5

    goto :goto_2

    .line 49
    :cond_5
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/vino/car3dwall/Journal;->activeOf(Lorg/json/JSONObject;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_4

    .line 50
    iget-wide v5, p0, Lcom/vino/car3dwall/Journal;->elapsed:J

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/vino/car3dwall/Journal;->elapsed:J
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x1

    goto :goto_2

    :cond_6
    if-eqz v0, :cond_7

    .line 53
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    :cond_7
    if-eqz v2, :cond_3

    goto :goto_4

    :catchall_0
    move-exception p1

    if-eqz v0, :cond_8

    .line 44
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_3
    throw p1

    .line 56
    :cond_9
    :goto_4
    iget-wide v2, p0, Lcom/vino/car3dwall/Journal;->elapsed:J

    const-wide/32 v4, 0x493e0

    div-long/2addr v2, v4

    invoke-direct {p0, v2, v3, v1}, Lcom/vino/car3dwall/Journal;->trim(JI)V

    :cond_a
    return-void

    .line 36
    :cond_b
    new-instance p1, Ljava/io/IOException;

    const-string v0, "log listing"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static activeOf(Lorg/json/JSONObject;)J
    .locals 2

    .line 141
    const-string v0, "active_ms"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 142
    instance-of v0, p0, Ljava/lang/Integer;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    goto :goto_1

    :cond_1
    :goto_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    :goto_1
    return-wide v0
.end method

.method static clearLegacy(Ljava/io/File;)V
    .locals 4

    .line 25
    new-instance v0, Ljava/io/File;

    const-string v1, "diagnostics"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 26
    new-instance p0, Lcom/vino/car3dwall/Journal$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/vino/car3dwall/Journal$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, p0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 28
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method static hex([B)Ljava/lang/String;
    .locals 6

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 137
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 138
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$clearLegacy$0(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 26
    const-string p0, "[0-9]{12}-[0-9]{15}\\.jsonl"

    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$1(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 35
    const-string p0, "[0-9]{12}-[0-9]{15}\\.jsonl"

    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static reader(Ljava/io/File;)Ljava/io/BufferedReader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method

.method private static safeRow(Lorg/json/JSONObject;JZ)Lorg/json/JSONObject;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 159
    const-string v0, "time"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "level"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "module"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "event"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 160
    const-string v8, "data"

    invoke-virtual {p0, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 161
    instance-of v9, v1, Ljava/lang/String;

    const/4 v10, 0x0

    if-eqz v9, :cond_6

    instance-of v9, v3, Ljava/lang/String;

    if-eqz v9, :cond_6

    instance-of v9, v5, Ljava/lang/String;

    if-eqz v9, :cond_6

    instance-of v9, v7, Ljava/lang/String;

    if-eqz v9, :cond_6

    if-nez p0, :cond_0

    goto :goto_1

    .line 162
    :cond_0
    const-string v9, "vehicle_detail"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 163
    move-object v9, v1

    check-cast v9, Ljava/lang/String;

    const-string v11, "[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}(?:\\.[0-9]{1,9})?Z"

    invoke-virtual {v9, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    const-string v9, "INFO"

    .line 164
    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    .line 165
    move-object p3, v7

    check-cast p3, Ljava/lang/String;

    invoke-static {p3, p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->allows(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p3

    if-nez p3, :cond_5

    :cond_2
    :goto_0
    return-object v10

    .line 166
    :cond_3
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    const-string p3, "display"

    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    const-string p3, "vehicle_theme"

    invoke-virtual {p3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    goto :goto_1

    :cond_4
    const/4 p3, 0x0

    .line 168
    invoke-static {p0, p3}, Lcom/vino/car3dwall/Journal;->stripLegacy(Ljava/lang/Object;I)V

    .line 169
    :cond_5
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    const-string v0, "active_ms"

    invoke-virtual {p3, v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    .line 170
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v8, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_6
    :goto_1
    return-object v10
.end method

.method static sha256()Ljava/security/MessageDigest;
    .locals 2

    .line 132
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 133
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method private static stripLegacy(Ljava/lang/Object;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/16 v0, 0x20

    if-gt p1, v0, :cond_2

    .line 148
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 149
    check-cast p0, Lorg/json/JSONObject;

    const-string v0, "vehicle_night"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "vehicle_detail"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 150
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 151
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, p1, 0x1

    invoke-static {v1, v2}, Lcom/vino/car3dwall/Journal;->stripLegacy(Ljava/lang/Object;I)V

    goto :goto_0

    .line 152
    :cond_0
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_1

    .line 153
    check-cast p0, Lorg/json/JSONArray;

    const/4 v0, 0x0

    .line 154
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, p1, 0x1

    invoke-static {v1, v2}, Lcom/vino/car3dwall/Journal;->stripLegacy(Ljava/lang/Object;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void

    .line 147
    :cond_2
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "diagnostic data nesting"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private trim(JI)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 91
    iget-object v0, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 92
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0xc

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    sub-long v1, p1, v1

    const-wide/16 v3, 0x18

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 93
    iget-wide v1, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    int-to-long v3, p3

    add-long/2addr v1, v3

    const-wide/32 v3, 0x500000

    cmp-long v1, v1, v3

    if-gtz v1, :cond_0

    goto :goto_1

    .line 94
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 95
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 96
    iget-object v0, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    iget-wide v3, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    sub-long/2addr v3, v1

    iput-wide v3, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    goto :goto_0

    .line 95
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "log trim"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method varargs add(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/Journal;->at(J)J

    move-result-wide p1

    const-wide/32 v0, 0x493e0

    div-long v0, p1, v0

    .line 75
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 76
    :goto_0
    array-length v5, p6

    if-ge v4, v5, :cond_0

    aget-object v5, p6, v4

    check-cast v5, Ljava/lang/String;

    add-int/lit8 v6, v4, 0x1

    aget-object v6, p6, v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x2

    goto :goto_0

    .line 77
    :cond_0
    const-string p6, "vehicle_detail"

    invoke-virtual {p6, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_1

    invoke-static {p5, v2}, Lcom/vino/car3dwall/VehicleDetailSchema;->allows(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p6

    if-nez p6, :cond_1

    return-void

    .line 78
    :cond_1
    new-instance p6, Lorg/json/JSONObject;

    invoke-direct {p6}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "time"

    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p6

    const-string v4, "active_ms"

    invoke-virtual {p6, v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p6

    const-string v4, "level"

    .line 79
    invoke-virtual {p6, v4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p6

    const-string v4, "module"

    invoke-virtual {p6, v4, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p4

    const-string p6, "event"

    invoke-virtual {p4, p6, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p4

    const-string p5, "data"

    invoke-virtual {p4, p5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p4

    .line 80
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "\n"

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    sget-object p5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p4, p5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    array-length p5, p4

    const/high16 p6, 0x40000

    if-gt p5, p6, :cond_6

    .line 83
    iget-object p5, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p5

    if-lez p5, :cond_3

    iget-wide v4, p0, Lcom/vino/car3dwall/Journal;->batchBucket:J

    cmp-long p5, v4, v0

    if-nez p5, :cond_2

    iget-object p5, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p5

    array-length v2, p4

    add-int/2addr p5, v2

    if-le p5, p6, :cond_3

    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/Journal;->flush(J)V

    .line 84
    :cond_3
    iput-wide v0, p0, Lcom/vino/car3dwall/Journal;->batchBucket:J

    .line 85
    iget-object p5, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    array-length p6, p4

    invoke-virtual {p5, p4, v3, p6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 86
    iget-object p4, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p4

    const/16 p5, 0x2000

    if-ge p4, p5, :cond_4

    const-string p4, "INFO"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5

    :cond_4
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/Journal;->flush(J)V

    :cond_5
    return-void

    .line 82
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "log entry size"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p1

    .line 81
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method archive(J)Lcom/vino/car3dwall/Journal$Archive;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 173
    invoke-virtual {p0, p1, p2, v0}, Lcom/vino/car3dwall/Journal;->archive(JZ)Lcom/vino/car3dwall/Journal$Archive;

    move-result-object p1

    return-object p1
.end method

.method archive(JZ)Lcom/vino/car3dwall/Journal$Archive;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 175
    invoke-virtual/range {p0 .. p2}, Lcom/vino/car3dwall/Journal;->at(J)J

    move-result-wide v2

    .line 176
    invoke-virtual {v1, v2, v3}, Lcom/vino/car3dwall/Journal;->flush(J)V

    .line 177
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 179
    invoke-static {}, Lcom/vino/car3dwall/Journal;->sha256()Ljava/security/MessageDigest;

    move-result-object v4

    .line 180
    new-instance v5, Ljava/security/DigestOutputStream;

    new-instance v6, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v6, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v5, v6, v4}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V

    .line 181
    :try_start_0
    iget-object v6, v1, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {v6}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-wide/16 v7, -0x1

    move-wide v11, v7

    move-wide v13, v11

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    .line 182
    invoke-static {v7}, Lcom/vino/car3dwall/Journal;->reader(Ljava/io/File;)Ljava/io/BufferedReader;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 184
    :goto_1
    :try_start_1
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 185
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/high16 v10, 0x40000

    if-le v9, v10, :cond_0

    :catch_0
    move/from16 v8, p3

    move-object/from16 p1, v0

    goto :goto_3

    .line 189
    :cond_0
    :try_start_2
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 p1, v0

    .line 190
    :try_start_3
    invoke-static {v9}, Lcom/vino/car3dwall/Journal;->activeOf(Lorg/json/JSONObject;)J

    move-result-wide v0
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-wide/16 v15, 0x0

    cmp-long v8, v0, v15

    if-ltz v8, :cond_5

    const-wide/32 v17, 0x6ddd00

    sub-long v17, v2, v17

    cmp-long v8, v0, v17

    if-ltz v8, :cond_5

    cmp-long v8, v0, v2

    if-lez v8, :cond_1

    goto :goto_2

    :cond_1
    move/from16 v8, p3

    .line 192
    :try_start_4
    invoke-static {v9, v0, v1, v8}, Lcom/vino/car3dwall/Journal;->safeRow(Lorg/json/JSONObject;JZ)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v9, :cond_2

    goto :goto_3

    :cond_2
    cmp-long v10, v11, v15

    if-ltz v10, :cond_3

    cmp-long v10, v0, v11

    if-gez v10, :cond_4

    :cond_3
    move-wide v11, v0

    .line 196
    :cond_4
    :try_start_5
    invoke-static {v13, v14, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    .line 197
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/security/DigestOutputStream;->write([B)V

    const/16 v0, 0xa

    .line 198
    invoke-virtual {v5, v0}, Ljava/security/DigestOutputStream;->write(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3

    :catch_1
    :cond_5
    :goto_2
    move/from16 v8, p3

    :catch_2
    :goto_3
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    goto :goto_1

    :cond_6
    move/from16 v8, p3

    move-object/from16 p1, v0

    if-eqz v7, :cond_7

    .line 200
    :try_start_6
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_7
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v7, :cond_8

    .line 182
    :try_start_7
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_8
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_4
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :cond_9
    move/from16 v8, p3

    move-object/from16 p1, v0

    .line 202
    invoke-virtual {v5}, Ljava/security/DigestOutputStream;->close()V

    .line 203
    new-instance v0, Lcom/vino/car3dwall/Journal$Archive;

    invoke-virtual/range {p1 .. p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Journal;->hex([B)Ljava/lang/String;

    move-result-object v15

    move-object v9, v0

    move/from16 v16, p3

    invoke-direct/range {v9 .. v16}, Lcom/vino/car3dwall/Journal$Archive;-><init>([BJJLjava/lang/String;Z)V

    return-object v0

    :catchall_2
    move-exception v0

    move-object v1, v0

    .line 180
    :try_start_9
    invoke-virtual {v5}, Ljava/security/DigestOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v1
.end method

.method at(J)J
    .locals 7

    .line 69
    iget-wide v0, p0, Lcom/vino/car3dwall/Journal;->elapsed:J

    iget-wide v2, p0, Lcom/vino/car3dwall/Journal;->begin:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    goto :goto_0

    :cond_0
    sub-long v4, p1, v2

    :goto_0
    add-long/2addr v0, v4

    return-wide v0
.end method

.method flush(J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/32 v0, 0x493e0

    .line 101
    div-long/2addr p1, v0

    .line 102
    iget-object v0, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/vino/car3dwall/Journal;->batchBucket:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x18

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Lcom/vino/car3dwall/Journal;->trim(JI)V

    .line 104
    iget-object p1, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 105
    :cond_1
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v0, p0, Lcom/vino/car3dwall/Journal;->batchBucket:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "%012d-"

    invoke-static {p1, v0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 106
    iget-object p2, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {p2}, Ljava/util/Deque;->peekLast()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    if-eqz p2, :cond_2

    .line 107
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-object v2, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    const-wide/32 v2, 0x40000

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    .line 108
    :cond_2
    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lcom/vino/car3dwall/Journal;->dir:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v2, p0, Lcom/vino/car3dwall/Journal;->partNumber:J

    const-wide/16 v4, 0x1

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/vino/car3dwall/Journal;->partNumber:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%015d.jsonl"

    invoke-static {p1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 110
    :cond_3
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    .line 111
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    const/4 v4, 0x1

    invoke-direct {p1, p2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v4, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4, p1}, Ljava/io/ByteArrayOutputStream;->writeTo(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 113
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->peekLast()Ljava/lang/Object;

    move-result-object p1

    if-eq p2, p1, :cond_4

    iget-object p1, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {p1, p2}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 114
    :cond_4
    iget-wide v4, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide p1

    sub-long/2addr p1, v0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    add-long/2addr v4, p1

    iput-wide v4, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    .line 115
    iget-object p1, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->reset()V

    return-void

    :catchall_0
    move-exception v4

    .line 111
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v4, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    .line 113
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {v4}, Ljava/util/Deque;->peekLast()Ljava/lang/Object;

    move-result-object v4

    if-eq p2, v4, :cond_5

    iget-object v4, p0, Lcom/vino/car3dwall/Journal;->parts:Ljava/util/Deque;

    invoke-interface {v4, p2}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 114
    :cond_5
    iget-wide v4, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v6

    sub-long/2addr v6, v0

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    add-long/2addr v4, v0

    iput-wide v4, p0, Lcom/vino/car3dwall/Journal;->bytes:J

    .line 115
    iget-object p2, p0, Lcom/vino/car3dwall/Journal;->batch:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 116
    throw p1
.end method

.method visible(ZJ)V
    .locals 4

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_0

    .line 65
    iget-wide v2, p0, Lcom/vino/car3dwall/Journal;->begin:J

    cmp-long v2, v2, v0

    if-gez v2, :cond_0

    iput-wide p2, p0, Lcom/vino/car3dwall/Journal;->begin:J

    :cond_0
    if-nez p1, :cond_1

    .line 66
    iget-wide v2, p0, Lcom/vino/car3dwall/Journal;->begin:J

    cmp-long p1, v2, v0

    if-ltz p1, :cond_1

    iget-wide v0, p0, Lcom/vino/car3dwall/Journal;->elapsed:J

    sub-long/2addr p2, v2

    add-long/2addr v0, p2

    iput-wide v0, p0, Lcom/vino/car3dwall/Journal;->elapsed:J

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/vino/car3dwall/Journal;->begin:J

    :cond_1
    return-void
.end method
