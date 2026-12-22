.class final Lcom/vino/car3dwall/Paints$Editor;
.super Ljava/lang/Object;
.source "Paints.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Paints;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Editor"
.end annotation


# static fields
.field static final HEX:Ljava/lang/String; = "0123456789ABCDEF"

.field static final HUE:I = 0x2

.field static final PAD_BOTTOM:I = 0xf2

.field static final PAD_TOP:I = 0x8c

.field static final PRESET_HEIGHT:I = 0x2e

.field static final PRESET_LEFT:I = 0x1c

.field static final PRESET_RIGHT:I = 0x1a0

.field static final PRESET_TOP:I = 0x8c

.field static final SLIDER:I = 0x3

.field static final SV:I = 0x1

.field static final TRACK_LEFT:I = 0x54

.field static final TRACK_RIGHT:I = 0x168


# instance fields
.field comparing:Z

.field cursor:I

.field drag:I

.field final hsv:[F

.field material:Z

.field night:Z

.field preview:Lcom/vino/car3dwall/Paints$Finish;


# direct methods
.method constructor <init>(Lcom/vino/car3dwall/Paints$Finish;Z)V
    .locals 1

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 90
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    .line 95
    iput-boolean p2, p0, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    invoke-virtual {p1}, Lcom/vino/car3dwall/Paints$Finish;->editable()Lcom/vino/car3dwall/Paints$Finish;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    .line 96
    iget p1, p1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    return-void
.end method

.method static presetAt(FF)I
    .locals 2

    const/high16 v0, 0x41e00000    # 28.0f

    cmpg-float v1, p0, v0

    if-ltz v1, :cond_1

    const/high16 v1, 0x43d00000    # 416.0f

    cmpl-float v1, p0, v1

    if-gez v1, :cond_1

    const/high16 v1, 0x43080000    # 136.0f

    cmpg-float v1, p1, v1

    if-ltz v1, :cond_1

    const/high16 v1, 0x433e0000    # 190.0f

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    sub-float/2addr p0, v0

    .line 88
    invoke-static {}, Lcom/vino/car3dwall/Paints$Editor;->presetWidth()F

    move-result p1

    div-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method static presetCenter(I)F
    .locals 1

    int-to-float p0, p0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    .line 85
    invoke-static {}, Lcom/vino/car3dwall/Paints$Editor;->presetWidth()F

    move-result v0

    mul-float/2addr p0, v0

    const/high16 v0, 0x41e00000    # 28.0f

    add-float/2addr p0, v0

    return p0
.end method

.method static presetWidth()F
    .locals 2

    .line 84
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    array-length v0, v0

    int-to-float v0, v0

    const/high16 v1, 0x43c20000    # 388.0f

    div-float/2addr v1, v0

    return v1
.end method

.method private set(I)V
    .locals 2

    .line 116
    new-instance v0, Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    invoke-direct {v0, p1, v1}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    iput-object v0, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    .line 117
    iget-object v0, p0, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    return-void
.end method

.method static sliderY(I)I
    .locals 0

    mul-int/lit8 p0, p0, 0x4b

    add-int/lit16 p0, p0, 0xf1

    return p0
.end method


# virtual methods
.method apply(Lcom/vino/car3dwall/PaintMaterial;)V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    if-eq v0, p1, :cond_0

    new-instance v0, Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    invoke-direct {v0, v1, p1}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    iput-object v0, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    :cond_0
    return-void
.end method

.method begin(FF)V
    .locals 3

    const/4 v0, 0x0

    .line 104
    iput v0, p0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    iput-boolean v0, p0, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    const/high16 v1, 0x41b00000    # 22.0f

    cmpg-float v1, p1, v1

    if-ltz v1, :cond_5

    const/high16 v1, 0x43d30000    # 422.0f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    goto :goto_1

    .line 106
    :cond_0
    iget-boolean v1, p0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    const v1, 0x43d48000    # 425.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_1

    const v1, 0x43ee8000    # 477.0f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_1

    const/high16 v1, 0x41e00000    # 28.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_1

    const/high16 v1, 0x43700000    # 240.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_1

    .line 107
    iput-boolean v2, p0, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    return-void

    .line 108
    :cond_1
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    array-length v1, v1

    if-ge v0, v1, :cond_5

    .line 109
    invoke-static {v0}, Lcom/vino/car3dwall/Paints$Editor;->sliderY(I)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, p2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x41b80000    # 23.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2

    const/high16 v1, 0x42800000    # 64.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_2

    const/high16 v1, 0x43be0000    # 380.0f

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_2

    add-int/lit8 v1, v0, 0x3

    iput v1, p0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/high16 p1, 0x43060000    # 134.0f

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_4

    const/high16 p1, 0x43760000    # 246.0f

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_4

    .line 111
    iput v2, p0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    goto :goto_1

    :cond_4
    const/high16 p1, 0x437a0000    # 250.0f

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_5

    const p1, 0x43988000    # 305.0f

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_5

    const/4 p1, 0x2

    .line 112
    iput p1, p0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    :cond_5
    :goto_1
    return-void
.end method

.method hex()Ljava/lang/String;
    .locals 3

    .line 114
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v1, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%06X"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method key(I)V
    .locals 3

    if-ltz p1, :cond_1

    const/16 v0, 0x10

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    iget v0, p0, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    rsub-int/lit8 v0, v0, 0x5

    mul-int/lit8 v0, v0, 0x4

    .line 122
    iget-object v1, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const/16 v2, 0xf

    shl-int/2addr v2, v0

    not-int v2, v2

    and-int/2addr v1, v2

    shl-int/2addr p1, v0

    or-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Paints$Editor;->set(I)V

    .line 123
    iget p1, p0, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    add-int/lit8 p1, p1, 0x1

    rem-int/lit8 p1, p1, 0x6

    iput p1, p0, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    :cond_1
    :goto_0
    return-void
.end method

.method move(FF)V
    .locals 5

    .line 126
    iget v0, p0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    .line 127
    iget-object p2, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    sget-object v0, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    iget v2, p0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    sub-int/2addr v2, v1

    aget-object v0, v0, v2

    const/high16 v1, 0x42a80000    # 84.0f

    sub-float/2addr p1, v1

    const/high16 v1, 0x438a0000    # 276.0f

    div-float/2addr p1, v1

    invoke-virtual {p2, v0, p1}, Lcom/vino/car3dwall/PaintMaterial;->slide(Lcom/vino/car3dwall/PaintMaterial$Control;F)Lcom/vino/car3dwall/PaintMaterial;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Paints$Editor;->apply(Lcom/vino/car3dwall/PaintMaterial;)V

    return-void

    :cond_0
    const/high16 v0, 0x41e00000    # 28.0f

    sub-float/2addr p1, v0

    const/high16 v0, 0x43c20000    # 388.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 130
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 131
    iget v2, p0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    .line 132
    iget-object v2, p0, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    aput p1, v2, v4

    const/high16 p1, 0x43720000    # 242.0f

    sub-float/2addr p1, p2

    const/high16 p2, 0x42cc0000    # 102.0f

    div-float/2addr p1, p2

    .line 133
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    aput p1, v2, v3

    goto :goto_0

    :cond_1
    if-ne v2, v3, :cond_2

    .line 134
    iget-object p2, p0, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    const v0, 0x43b3feb8    # 359.99f

    mul-float/2addr p1, v0

    const/4 v0, 0x0

    aput p1, p2, v0

    .line 136
    :goto_0
    iget-object p1, p0, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    invoke-static {p1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    const p2, 0xffffff

    and-int/2addr p1, p2

    .line 137
    iget-object p2, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget p2, p2, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    if-eq p2, p1, :cond_2

    new-instance p2, Lcom/vino/car3dwall/Paints$Finish;

    iget-object v0, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    invoke-direct {p2, p1, v0}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    iput-object p2, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    :cond_2
    return-void
.end method

.method shown()Lcom/vino/car3dwall/Paints$Finish;
    .locals 3

    .line 98
    iget-boolean v0, p0, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    sget-object v2, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    :goto_0
    return-object v0
.end method
