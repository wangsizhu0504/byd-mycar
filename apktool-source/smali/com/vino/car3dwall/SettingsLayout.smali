.class Lcom/vino/car3dwall/SettingsLayout;
.super Ljava/lang/Object;
.source "SettingsLayout.java"


# static fields
.field static final CONTROL_END:I = 0x1a0

.field static final CONTROL_W:I = 0x12c

.field static final CONTROL_X:I = 0x74

.field static final DURATION_MS:I = 0x15e

.field static final HEADER:I = 0x3e

.field static final MAX_HEIGHT:I = 0x2c7

.field static final SLIDE:I = 0x50

.field static final SWATCH_LEFT:I = 0x18

.field static final SWATCH_STEP:I = 0x35

.field static final WIDTH:I = 0x1bc


# instance fields
.field final authorY:I

.field final colors:I

.field final confirmBottom:I

.field final confirmTop:I

.field final day:I

.field final diagnosticY:I

.field final footer:I

.field final height:I

.field final model:I

.field final plate:I

.field final quality:I

.field final row:I

.field final scene:I

.field final updateY:I


# direct methods
.method constructor <init>(ZZ)V
    .locals 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    const/16 v0, 0x66

    goto :goto_0

    :cond_0
    const/16 v0, 0x62

    .line 12
    :goto_0
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->model:I

    if-eqz p2, :cond_2

    if-eqz p1, :cond_1

    const/16 p2, 0x3c

    goto :goto_1

    :cond_1
    const/16 p2, 0x36

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    add-int/2addr v0, p2

    .line 13
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->quality:I

    if-eqz p1, :cond_3

    const/16 p2, 0x5b

    goto :goto_2

    :cond_3
    const/16 p2, 0x56

    :goto_2
    add-int/2addr v0, p2

    .line 14
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->colors:I

    if-eqz p1, :cond_4

    const/16 p2, 0x41

    goto :goto_3

    :cond_4
    const/16 p2, 0x38

    :goto_3
    add-int/2addr v0, p2

    .line 15
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->scene:I

    const/16 p2, 0x3e

    const/16 v1, 0x37

    if-eqz p1, :cond_5

    move v2, p2

    goto :goto_4

    :cond_5
    move v2, v1

    :goto_4
    add-int/2addr v0, v2

    .line 16
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->day:I

    if-eqz p1, :cond_6

    goto :goto_5

    :cond_6
    move p2, v1

    :goto_5
    add-int/2addr v0, p2

    .line 17
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->plate:I

    if-eqz p1, :cond_7

    const/16 p2, 0x28

    goto :goto_6

    :cond_7
    const/16 p2, 0x24

    :goto_6
    add-int/2addr v0, p2

    .line 18
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->footer:I

    if-eqz p1, :cond_8

    const/16 p1, 0x30

    goto :goto_7

    :cond_8
    const/16 p1, 0x2a

    .line 19
    :goto_7
    iput p1, p0, Lcom/vino/car3dwall/SettingsLayout;->row:I

    .line 20
    div-int/lit8 p2, p1, 0x2

    add-int/2addr p2, v0

    iput p2, p0, Lcom/vino/car3dwall/SettingsLayout;->authorY:I

    add-int/2addr p2, p1

    .line 21
    iput p2, p0, Lcom/vino/car3dwall/SettingsLayout;->updateY:I

    add-int/2addr p2, p1

    .line 22
    iput p2, p0, Lcom/vino/car3dwall/SettingsLayout;->diagnosticY:I

    mul-int/lit8 p1, p1, 0x3

    add-int/2addr v0, p1

    add-int/lit8 p1, v0, 0xb

    .line 23
    iput p1, p0, Lcom/vino/car3dwall/SettingsLayout;->confirmTop:I

    add-int/lit8 p1, v0, 0x3f

    .line 24
    iput p1, p0, Lcom/vino/car3dwall/SettingsLayout;->confirmBottom:I

    add-int/lit8 v0, v0, 0x55

    .line 25
    iput v0, p0, Lcom/vino/car3dwall/SettingsLayout;->height:I

    return-void
.end method

.method static inControl(F)Z
    .locals 1

    const/high16 v0, 0x42e80000    # 116.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_0

    const/high16 v0, 0x43d00000    # 416.0f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static reveal(FZJ)F
    .locals 0

    long-to-float p2, p2

    const/high16 p3, 0x43af0000    # 350.0f

    div-float/2addr p2, p3

    const/high16 p3, 0x3f800000    # 1.0f

    .line 39
    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 p3, 0x0

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    int-to-float p1, p1

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    mul-float/2addr p1, p2

    const/high16 p3, 0x40000000    # 2.0f

    mul-float/2addr p2, p3

    const/high16 p3, 0x40400000    # 3.0f

    sub-float/2addr p3, p2

    mul-float/2addr p1, p3

    add-float/2addr p0, p1

    return p0
.end method

.method static scale(II)F
    .locals 5

    int-to-float v0, p0

    const v1, 0x3f68f5c3    # 0.91f

    mul-float/2addr v1, v0

    const/high16 v2, 0x43de0000    # 444.0f

    div-float/2addr v1, v2

    int-to-float v3, p1

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v4

    const v4, 0x4431c000    # 711.0f

    div-float/2addr v3, v4

    .line 29
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    if-le p0, p1, :cond_0

    const p0, 0x3ec7ae14    # 0.39f

    mul-float/2addr v0, p0

    div-float/2addr v0, v2

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40400000    # 3.0f

    :goto_0
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static segment(FI)I
    .locals 1

    const/high16 v0, 0x42e80000    # 116.0f

    sub-float/2addr p0, v0

    int-to-float p1, p1

    mul-float/2addr p0, p1

    const/high16 p1, 0x43960000    # 300.0f

    div-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method static swatch(F)I
    .locals 2

    const/high16 v0, 0x41c00000    # 24.0f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    sub-float/2addr p0, v0

    const/high16 v0, 0x42540000    # 53.0f

    div-float/2addr p0, v0

    float-to-int p0, p0

    :goto_0
    return p0
.end method

.method static swatchX(I)F
    .locals 1

    int-to-float p0, p0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    const/high16 v0, 0x42540000    # 53.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x41c00000    # 24.0f

    add-float/2addr p0, v0

    return p0
.end method


# virtual methods
.method panelScale(IIZ)F
    .locals 0

    .line 32
    invoke-static {p1, p2}, Lcom/vino/car3dwall/SettingsLayout;->scale(II)F

    move-result p1

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p2, p2

    const p3, 0x3ef0a3d7    # 0.47f

    mul-float/2addr p2, p3

    iget p3, p0, Lcom/vino/car3dwall/SettingsLayout;->height:I

    int-to-float p3, p3

    div-float/2addr p2, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    :goto_0
    return p1
.end method
