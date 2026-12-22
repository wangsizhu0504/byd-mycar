.class final Lcom/vino/car3dwall/Desk$Panel;
.super Lcom/vino/car3dwall/SettingsLayout;
.source "Desk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Desk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Panel"
.end annotation


# instance fields
.field final author:Landroid/graphics/RectF;

.field final confirm:Landroid/graphics/RectF;

.field final update:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(ZZ)V
    .locals 4

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/SettingsLayout;-><init>(ZZ)V

    .line 31
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/vino/car3dwall/Desk$Panel;->footer:I

    int-to-float p2, p2

    iget v0, p0, Lcom/vino/car3dwall/Desk$Panel;->footer:I

    iget v1, p0, Lcom/vino/car3dwall/Desk$Panel;->row:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x438b0000    # 278.0f

    const/high16 v2, 0x43d00000    # 416.0f

    invoke-direct {p1, v1, p2, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/vino/car3dwall/Desk$Panel;->author:Landroid/graphics/RectF;

    .line 32
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/vino/car3dwall/Desk$Panel;->footer:I

    iget v0, p0, Lcom/vino/car3dwall/Desk$Panel;->row:I

    add-int/2addr p2, v0

    int-to-float p2, p2

    iget v0, p0, Lcom/vino/car3dwall/Desk$Panel;->footer:I

    iget v3, p0, Lcom/vino/car3dwall/Desk$Panel;->row:I

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    int-to-float v0, v0

    invoke-direct {p1, v1, p2, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/vino/car3dwall/Desk$Panel;->update:Landroid/graphics/RectF;

    .line 33
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/vino/car3dwall/Desk$Panel;->confirmTop:I

    int-to-float p2, p2

    iget v0, p0, Lcom/vino/car3dwall/Desk$Panel;->confirmBottom:I

    int-to-float v0, v0

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-direct {p1, v1, p2, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/vino/car3dwall/Desk$Panel;->confirm:Landroid/graphics/RectF;

    return-void
.end method
