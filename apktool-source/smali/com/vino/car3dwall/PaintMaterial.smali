.class final Lcom/vino/car3dwall/PaintMaterial;
.super Ljava/lang/Object;
.source "PaintMaterial.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/PaintMaterial$Control;,
        Lcom/vino/car3dwall/PaintMaterial$Preset;
    }
.end annotation


# static fields
.field static final CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

.field static final DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

.field static final LEGACY:Lcom/vino/car3dwall/PaintMaterial;

.field static final PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;


# instance fields
.field final coat:I

.field final metal:I

.field final rough:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 6
    new-instance v0, Lcom/vino/car3dwall/PaintMaterial;

    const/16 v1, 0x53

    const/16 v2, 0x18

    const/16 v3, 0x40

    invoke-direct {v0, v2, v3, v1}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial;->LEGACY:Lcom/vino/car3dwall/PaintMaterial;

    .line 7
    new-instance v0, Lcom/vino/car3dwall/PaintMaterial;

    sget-object v1, Lcom/vino/car3dwall/PaintMaterial$Preset;->STANDARD:Lcom/vino/car3dwall/PaintMaterial$Preset;

    iget v1, v1, Lcom/vino/car3dwall/PaintMaterial$Preset;->rough:I

    sget-object v2, Lcom/vino/car3dwall/PaintMaterial$Preset;->STANDARD:Lcom/vino/car3dwall/PaintMaterial$Preset;

    iget v2, v2, Lcom/vino/car3dwall/PaintMaterial$Preset;->coat:I

    invoke-direct {v0, v1, v3, v2}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    .line 25
    invoke-static {}, Lcom/vino/car3dwall/PaintMaterial$Preset;->values()[Lcom/vino/car3dwall/PaintMaterial$Preset;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    .line 26
    invoke-static {}, Lcom/vino/car3dwall/PaintMaterial$Control;->values()[Lcom/vino/car3dwall/PaintMaterial$Control;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    return-void
.end method

.method constructor <init>(III)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->ROUGH:Lcom/vino/car3dwall/PaintMaterial$Control;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/PaintMaterial$Control;->clamp(I)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    .line 30
    sget-object p1, Lcom/vino/car3dwall/PaintMaterial$Control;->METAL:Lcom/vino/car3dwall/PaintMaterial$Control;

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/PaintMaterial$Control;->clamp(I)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 31
    sget-object p1, Lcom/vino/car3dwall/PaintMaterial$Control;->COAT:Lcom/vino/car3dwall/PaintMaterial$Control;

    invoke-virtual {p1, p3}, Lcom/vino/car3dwall/PaintMaterial$Control;->clamp(I)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    return-void
.end method


# virtual methods
.method fraction(Lcom/vino/car3dwall/PaintMaterial$Control;)F
    .locals 2

    .line 36
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/PaintMaterial;->value(Lcom/vino/car3dwall/PaintMaterial$Control;)I

    move-result v0

    iget v1, p1, Lcom/vino/car3dwall/PaintMaterial$Control;->min:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p1, Lcom/vino/car3dwall/PaintMaterial$Control;->max:I

    iget p1, p1, Lcom/vino/car3dwall/PaintMaterial$Control;->min:I

    sub-int/2addr v1, p1

    int-to-float p1, v1

    div-float/2addr v0, p1

    return v0
.end method

.method matches(Lcom/vino/car3dwall/PaintMaterial$Preset;)Z
    .locals 2

    .line 33
    iget v0, p1, Lcom/vino/car3dwall/PaintMaterial$Preset;->rough:I

    iget v1, p0, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    if-ne v0, v1, :cond_0

    iget p1, p1, Lcom/vino/car3dwall/PaintMaterial$Preset;->coat:I

    iget v0, p0, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method preset(Lcom/vino/car3dwall/PaintMaterial$Preset;)Lcom/vino/car3dwall/PaintMaterial;
    .locals 3

    .line 34
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/PaintMaterial;->matches(Lcom/vino/car3dwall/PaintMaterial$Preset;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/vino/car3dwall/PaintMaterial;

    iget v1, p1, Lcom/vino/car3dwall/PaintMaterial$Preset;->rough:I

    iget v2, p0, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    iget p1, p1, Lcom/vino/car3dwall/PaintMaterial$Preset;->coat:I

    invoke-direct {v0, v1, v2, p1}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    :goto_0
    return-object v0
.end method

.method slide(Lcom/vino/car3dwall/PaintMaterial$Control;F)Lcom/vino/car3dwall/PaintMaterial;
    .locals 4

    .line 38
    iget v0, p1, Lcom/vino/car3dwall/PaintMaterial$Control;->min:I

    int-to-float v0, v0

    iget v1, p1, Lcom/vino/car3dwall/PaintMaterial$Control;->max:I

    iget v2, p1, Lcom/vino/car3dwall/PaintMaterial$Control;->min:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr p2, v1

    add-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/PaintMaterial$Control;->clamp(I)I

    move-result p2

    .line 39
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/PaintMaterial;->value(Lcom/vino/car3dwall/PaintMaterial$Control;)I

    move-result v0

    if-ne v0, p2, :cond_0

    return-object p0

    .line 40
    :cond_0
    new-instance v0, Lcom/vino/car3dwall/PaintMaterial;

    sget-object v1, Lcom/vino/car3dwall/PaintMaterial$Control;->ROUGH:Lcom/vino/car3dwall/PaintMaterial$Control;

    if-ne p1, v1, :cond_1

    move v1, p2

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    :goto_0
    sget-object v2, Lcom/vino/car3dwall/PaintMaterial$Control;->METAL:Lcom/vino/car3dwall/PaintMaterial$Control;

    if-ne p1, v2, :cond_2

    move v2, p2

    goto :goto_1

    :cond_2
    iget v2, p0, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    :goto_1
    sget-object v3, Lcom/vino/car3dwall/PaintMaterial$Control;->COAT:Lcom/vino/car3dwall/PaintMaterial$Control;

    if-ne p1, v3, :cond_3

    goto :goto_2

    :cond_3
    iget p2, p0, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    :goto_2
    invoke-direct {v0, v1, v2, p2}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    return-object v0
.end method

.method value(Lcom/vino/car3dwall/PaintMaterial$Control;)I
    .locals 1

    .line 35
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->ROUGH:Lcom/vino/car3dwall/PaintMaterial$Control;

    if-ne p1, v0, :cond_0

    iget p1, p0, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->METAL:Lcom/vino/car3dwall/PaintMaterial$Control;

    if-ne p1, v0, :cond_1

    iget p1, p0, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    :goto_0
    return p1
.end method
