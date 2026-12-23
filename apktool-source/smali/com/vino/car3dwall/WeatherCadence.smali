.class final Lcom/vino/car3dwall/WeatherCadence;
.super Ljava/lang/Object;
.source "WeatherCadence.java"


# instance fields
.field private next:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method advance(JZ)Z
    .locals 7

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    .line 36
    invoke-virtual {p0}, Lcom/vino/car3dwall/WeatherCadence;->reset()V

    return v0

    .line 39
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/WeatherCadence;->due(J)Z

    move-result p3

    if-nez p3, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const-wide/16 v1, 0x3

    mul-long/2addr p1, v1

    .line 43
    iget-wide v1, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    const-wide/16 v3, 0x0

    cmp-long p3, v1, v3

    const-wide/16 v3, 0x64

    if-eqz p3, :cond_3

    sub-long v5, p1, v1

    cmp-long p3, v5, v3

    if-ltz p3, :cond_2

    goto :goto_0

    :cond_2
    add-long/2addr v1, v3

    goto :goto_1

    :cond_3
    :goto_0
    add-long v1, p1, v3

    .line 44
    :goto_1
    iput-wide v1, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    return v0
.end method

.method advanceSnow(JI)Z
    .locals 9

    .line 19
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/WeatherCadence;->due(J)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const-wide/16 v0, 0x3

    mul-long/2addr p1, v0

    if-lez p3, :cond_1

    const-wide/16 v2, 0xbb8

    int-to-long v4, p3

    .line 23
    div-long/2addr v2, v4

    add-long/2addr v2, v0

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x32

    .line 24
    :goto_0
    iget-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    const-wide/16 v5, 0x64

    if-eqz v4, :cond_3

    sub-long v7, p1, v0

    cmp-long v2, v7, v2

    if-gtz v2, :cond_3

    if-lez p3, :cond_2

    .line 25
    rem-int/lit8 p3, p3, 0x1e

    if-nez p3, :cond_2

    goto :goto_1

    :cond_2
    add-long/2addr v0, v5

    goto :goto_2

    :cond_3
    :goto_1
    add-long v0, p1, v5

    .line 26
    :goto_2
    iput-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    const/4 p1, 0x1

    return p1
.end method

.method due(J)Z
    .locals 2

    const-wide/16 v0, 0x3

    mul-long/2addr p1, v0

    const-wide/16 v0, 0x6

    add-long/2addr p1, v0

    .line 15
    iget-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    cmp-long p1, p1, v0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method reset()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 11
    iput-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    return-void
.end method

.method spareTime(J)Z
    .locals 4

    .line 31
    iget-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    const-wide/16 v2, 0x3

    mul-long/2addr p1, v2

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x36

    cmp-long p1, v0, p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
