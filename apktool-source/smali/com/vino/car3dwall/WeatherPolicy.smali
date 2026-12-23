.class final Lcom/vino/car3dwall/WeatherPolicy;
.super Ljava/lang/Object;
.source "WeatherPolicy.java"


# static fields
.field static final AIR:I = 0xe1

.field static final MAX:I = 0x7d0

.field static final QUALITY_HIGH:I = 0x2

.field static final QUALITY_LOW:I = 0x0

.field static final QUALITY_STANDARD:I = 0x1

.field static final STRIDE:I = 0x18

.field private static volatile particleQuality:I = 0x1


# instance fields
.field private final cadence:Lcom/vino/car3dwall/WeatherCadence;

.field private coverMs:J

.field dt:F

.field elapsed:F

.field frozen:Z

.field private last:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lcom/vino/car3dwall/WeatherCadence;

    invoke-direct {v0}, Lcom/vino/car3dwall/WeatherCadence;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->cadence:Lcom/vino/car3dwall/WeatherCadence;

    const-wide/16 v0, -0x1

    .line 18
    iput-wide v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->last:J

    return-void
.end method

.method static bytes(IZ)I
    .locals 0

    if-eqz p1, :cond_0

    const/16 p1, 0x10

    goto :goto_0

    :cond_0
    const/16 p1, 0x18

    :goto_0
    mul-int/2addr p0, p1

    return p0
.end method

.method static count(ZZ)I
    .locals 3

    const/16 v0, 0xe1

    const/16 v1, 0x7d0

    if-nez p0, :cond_1

    if-eqz p1, :cond_0

    const/16 p1, 0x4b0

    goto :goto_0

    :cond_0
    const/16 p1, 0x37f

    :goto_0
    add-int/2addr p1, v0

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    const/16 p1, 0x24e

    :goto_1
    if-eqz p0, :cond_3

    const/4 v0, 0x0

    .line 48
    :cond_3
    sget p0, Lcom/vino/car3dwall/WeatherPolicy;->particleQuality:I

    if-nez p0, :cond_4

    const p0, 0x3f0ccccd    # 0.55f

    goto :goto_2

    .line 49
    :cond_4
    sget p0, Lcom/vino/car3dwall/WeatherPolicy;->particleQuality:I

    const/4 v2, 0x2

    if-ne p0, v2, :cond_5

    const/high16 p0, 0x3fa00000    # 1.25f

    goto :goto_2

    :cond_5
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_2
    sub-int/2addr p1, v0

    int-to-float p1, p1

    mul-float/2addr p1, p0

    .line 50
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr p0, v0

    add-int/lit16 v0, v0, 0xa0

    .line 53
    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static particleQuality()I
    .locals 1

    .line 31
    sget v0, Lcom/vino/car3dwall/WeatherPolicy;->particleQuality:I

    return v0
.end method

.method static retention(FFZ)F
    .locals 3

    const v0, 0x3ee66666    # 0.45f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_1

    if-eqz p2, :cond_0

    const/high16 p0, 0x3f000000    # 0.5f

    return p0

    :cond_0
    const p0, 0x3df5c28f    # 0.12f

    return p0

    :cond_1
    const/high16 v0, 0x41200000    # 10.0f

    sub-float/2addr v0, p0

    const/high16 p0, 0x40c00000    # 6.0f

    div-float/2addr v0, p0

    const/4 p0, 0x0

    .line 60
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v2, 0x3fd33333    # 1.65f

    sub-float/2addr p1, v2

    const/high16 v2, 0x40a00000    # 5.0f

    div-float/2addr p1, v2

    .line 61
    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    if-eqz p2, :cond_2

    const p1, 0x3f19999a    # 0.6f

    goto :goto_0

    :cond_2
    const p1, 0x3db851ec    # 0.09f

    :goto_0
    sub-float/2addr v1, p1

    mul-float/2addr v1, v0

    mul-float/2addr v1, v0

    mul-float/2addr v1, p0

    add-float/2addr p1, v1

    return p1
.end method

.method static setParticleQuality(I)V
    .locals 1

    const/4 v0, 0x2

    .line 27
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sput p0, Lcom/vino/car3dwall/WeatherPolicy;->particleQuality:I

    return-void
.end method


# virtual methods
.method advance(JZZZI)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    .line 93
    invoke-virtual {p0}, Lcom/vino/car3dwall/WeatherPolicy;->pause()V

    .line 94
    iput-boolean v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    return v1

    .line 97
    :cond_0
    iget-boolean p3, p0, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    if-eqz p4, :cond_2

    if-eqz p5, :cond_1

    goto :goto_0

    .line 98
    :cond_1
    iget-object p4, p0, Lcom/vino/car3dwall/WeatherPolicy;->cadence:Lcom/vino/car3dwall/WeatherCadence;

    invoke-virtual {p4, p1, p2, p6}, Lcom/vino/car3dwall/WeatherCadence;->advanceSnow(JI)Z

    move-result p4

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p4, p0, Lcom/vino/car3dwall/WeatherPolicy;->cadence:Lcom/vino/car3dwall/WeatherCadence;

    invoke-virtual {p4, p1, p2, p5}, Lcom/vino/car3dwall/WeatherCadence;->advance(JZ)Z

    move-result p4

    :goto_1
    if-nez p4, :cond_3

    return v1

    .line 102
    :cond_3
    iput-boolean v1, p0, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    .line 104
    iget-wide v2, p0, Lcom/vino/car3dwall/WeatherPolicy;->last:J

    const-wide/16 v4, 0x0

    cmp-long p4, v2, v4

    if-gez p4, :cond_6

    if-eqz p3, :cond_5

    if-eqz p5, :cond_4

    const/16 p3, 0x1e

    .line 106
    invoke-static {p3, p6}, Ljava/lang/Math;->max(II)I

    move-result p3

    const/16 p4, 0x3e8

    div-int/2addr p4, p3

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p3

    goto :goto_2

    :cond_4
    const/16 p3, 0x21

    goto :goto_2

    :cond_5
    move p3, v1

    :goto_2
    int-to-long p3, p3

    goto :goto_3

    :cond_6
    sub-long p3, p1, v2

    .line 109
    invoke-static {v4, v5, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p3

    .line 111
    :goto_3
    iput-wide p1, p0, Lcom/vino/car3dwall/WeatherPolicy;->last:J

    .line 112
    iget-wide p1, p0, Lcom/vino/car3dwall/WeatherPolicy;->coverMs:J

    add-long/2addr p1, p3

    const-wide/32 p5, 0xea60

    invoke-static {p5, p6, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/vino/car3dwall/WeatherPolicy;->coverMs:J

    long-to-float p1, p3

    const p2, 0x3a83126f    # 0.001f

    mul-float/2addr p1, p2

    const p2, 0x3d851eb8    # 0.065f

    .line 113
    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 114
    iput p1, p0, Lcom/vino/car3dwall/WeatherPolicy;->dt:F

    .line 115
    iget p2, p0, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    add-float/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_7

    return v0

    :cond_7
    return v1
.end method

.method cover()F
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->coverMs:J

    long-to-float v0, v0

    const v1, 0x3766afcd    # 1.375E-5f

    mul-float/2addr v0, v1

    const v1, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method due(J)Z
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->cadence:Lcom/vino/car3dwall/WeatherCadence;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/WeatherCadence;->due(J)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method init()V
    .locals 2

    .line 67
    invoke-virtual {p0}, Lcom/vino/car3dwall/WeatherPolicy;->pause()V

    const-wide/16 v0, 0x0

    .line 68
    iput-wide v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->coverMs:J

    const/4 v0, 0x0

    .line 69
    iput v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->elapsed:F

    return-void
.end method

.method pause()V
    .locals 2

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    const-wide/16 v0, -0x1

    .line 74
    iput-wide v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->last:J

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->dt:F

    .line 76
    iget-object v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->cadence:Lcom/vino/car3dwall/WeatherCadence;

    invoke-virtual {v0}, Lcom/vino/car3dwall/WeatherCadence;->reset()V

    return-void
.end method

.method spareTime(J)Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->frozen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/WeatherPolicy;->cadence:Lcom/vino/car3dwall/WeatherCadence;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/WeatherCadence;->spareTime(J)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
