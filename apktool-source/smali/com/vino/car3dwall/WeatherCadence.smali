.class final Lcom/vino/car3dwall/WeatherCadence;
.super Ljava/lang/Object;
.source "WeatherCadence.java"


# instance fields
.field private next:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method advance(JZ)Z
    .locals 7

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    .line 23
    invoke-virtual {p0}, Lcom/vino/car3dwall/WeatherCadence;->reset()V

    return v0

    .line 24
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/WeatherCadence;->due(J)Z

    move-result p3

    if-nez p3, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const-wide/16 v1, 0x3

    mul-long/2addr p1, v1

    .line 27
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

    :goto_1
    iput-wide v1, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    return v0
.end method

.method advanceSnow(JI)Z
    .locals 9

    .line 13
    invoke-virtual {p0, p1, p2}, Lcom/vino/car3dwall/WeatherCadence;->due(J)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const-wide/16 v0, 0x3

    mul-long/2addr p1, v0

    if-lez p3, :cond_1

    const/16 v0, 0xbb8

    .line 17
    div-int/2addr v0, p3

    add-int/lit8 v0, v0, 0x3

    int-to-long v0, v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x32

    .line 18
    :goto_0
    iget-wide v2, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    const-wide/16 v5, 0x64

    if-eqz v4, :cond_3

    sub-long v7, p1, v2

    cmp-long v0, v7, v0

    if-gtz v0, :cond_3

    if-lez p3, :cond_2

    rem-int/lit8 p3, p3, 0x1e

    if-nez p3, :cond_2

    goto :goto_1

    :cond_2
    add-long/2addr v2, v5

    goto :goto_2

    :cond_3
    :goto_1
    add-long v2, p1, v5

    :goto_2
    iput-wide v2, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    const/4 p1, 0x1

    return p1
.end method

.method due(J)Z
    .locals 2

    const-wide/16 v0, 0x3

    mul-long/2addr p1, v0

    const-wide/16 v0, 0x6

    add-long/2addr p1, v0

    .line 7
    iget-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    cmp-long p1, p1, v0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method reset()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 6
    iput-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    return-void
.end method

.method spareTime(J)Z
    .locals 4

    .line 21
    iget-wide v0, p0, Lcom/vino/car3dwall/WeatherCadence;->next:J

    const-wide/16 v2, 0x3

    mul-long/2addr p1, v2

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x36

    cmp-long p1, v0, p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
