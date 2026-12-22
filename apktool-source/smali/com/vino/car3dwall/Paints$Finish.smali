.class final Lcom/vino/car3dwall/Paints$Finish;
.super Ljava/lang/Object;
.source "Paints.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Paints;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Finish"
.end annotation


# static fields
.field static final RECOMMENDED_COAT:I = 0x53


# instance fields
.field final material:Lcom/vino/car3dwall/PaintMaterial;

.field final metalness:F

.field final name:Ljava/lang/String;

.field final rgb:I

.field final roughness:F


# direct methods
.method constructor <init>(ILcom/vino/car3dwall/PaintMaterial;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "\u81ea\u5b9a\u4e49"

    iput-object v0, p0, Lcom/vino/car3dwall/Paints$Finish;->name:Ljava/lang/String;

    const v0, 0xffffff

    and-int/2addr p1, v0

    iput p1, p0, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    .line 24
    iput-object p2, p0, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    .line 25
    iget p1, p2, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/vino/car3dwall/Paints$Finish;->metalness:F

    iget p1, p2, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    int-to-float p1, p1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/vino/car3dwall/Paints$Finish;->roughness:F

    return-void
.end method

.method constructor <init>(Ljava/lang/String;IFF)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/vino/car3dwall/Paints$Finish;->name:Ljava/lang/String;

    const p1, 0xffffff

    and-int/2addr p1, p2

    iput p1, p0, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    .line 19
    iput p3, p0, Lcom/vino/car3dwall/Paints$Finish;->metalness:F

    iput p4, p0, Lcom/vino/car3dwall/Paints$Finish;->roughness:F

    const/4 p1, 0x0

    .line 20
    iput-object p1, p0, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    return-void
.end method


# virtual methods
.method coat()F
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    if-nez v0, :cond_0

    const/16 v0, 0x53

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    :goto_0
    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0
.end method

.method editable()Lcom/vino/car3dwall/Paints$Finish;
    .locals 6

    .line 28
    iget-object v0, p0, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    if-eqz v0, :cond_0

    return-object p0

    .line 29
    :cond_0
    new-instance v0, Lcom/vino/car3dwall/Paints$Finish;

    iget v1, p0, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    new-instance v2, Lcom/vino/car3dwall/PaintMaterial;

    iget v3, p0, Lcom/vino/car3dwall/Paints$Finish;->roughness:F

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v5, p0, Lcom/vino/car3dwall/Paints$Finish;->metalness:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v5, 0x53

    invoke-direct {v2, v3, v4, v5}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    return-object v0
.end method
