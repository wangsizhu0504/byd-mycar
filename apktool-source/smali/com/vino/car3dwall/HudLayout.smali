.class final Lcom/vino/car3dwall/HudLayout;
.super Ljava/lang/Object;
.source "HudLayout.java"


# static fields
.field static final BASE_H:F = 720.0f

.field static final DOCK_H:F = 68.0f

.field static final DOCK_ITEM_W:F = 92.0f

.field static final DRAWER_H:F = 684.0f

.field static final DRAWER_MARGIN:F = 18.0f

.field static final DRAWER_W:F = 500.0f

.field static final LIST_ROW:F = 46.0f

.field static final MARGIN:F = 28.0f

.field static final MODAL_W:F = 444.0f

.field static final ORDER_ROW:F = 34.0f

.field static final TAB_COUNT:F = 4.0f


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static applyWallpaper(F)Landroid/graphics/RectF;
    .locals 6

    .line 131
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object v0

    .line 132
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 133
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Landroid/graphics/RectF;->left:F

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x41c00000    # 24.0f

    sub-float/2addr v3, v4

    const/high16 v5, 0x42500000    # 52.0f

    sub-float/2addr v3, v5

    iget p0, p0, Landroid/graphics/RectF;->right:F

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v4

    invoke-direct {v1, v2, v3, p0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1
.end method

.method static bottomSeg(FF)Landroid/graphics/RectF;
    .locals 3

    .line 137
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 138
    iget v0, p0, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, p1

    .line 139
    new-instance p1, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    iget p0, p0, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x42300000    # 44.0f

    add-float/2addr v2, v0

    invoke-direct {p1, v1, v0, p0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static clockRect(F)Landroid/graphics/RectF;
    .locals 4

    .line 42
    new-instance p0, Landroid/graphics/RectF;

    const/high16 v0, 0x43c20000    # 388.0f

    const/high16 v1, 0x438e0000    # 284.0f

    const/high16 v2, 0x42000000    # 32.0f

    const/high16 v3, 0x43120000    # 146.0f

    invoke-direct {p0, v2, v3, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p0
.end method

.method static closeRect(F)Landroid/graphics/RectF;
    .locals 5

    .line 108
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 109
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x42780000    # 62.0f

    sub-float/2addr v1, v2

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41800000    # 16.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41b00000    # 22.0f

    sub-float/2addr v3, v4

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42600000    # 56.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static contains(Landroid/graphics/RectF;FF)Z
    .locals 0

    .line 213
    invoke-virtual {p0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    return p0
.end method

.method static content(F)Landroid/graphics/RectF;
    .locals 5

    .line 103
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 104
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41c00000    # 24.0f

    add-float/2addr v1, v2

    iget v3, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42f40000    # 122.0f

    add-float/2addr v3, v4

    iget v4, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v2

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p0, v2

    invoke-direct {v0, v1, v3, v4, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static customPaintButton(F)Landroid/graphics/RectF;
    .locals 5

    .line 154
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 155
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x433a0000    # 186.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->right:F

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x436a0000    # 234.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static diagnosticsButton(F)Landroid/graphics/RectF;
    .locals 5

    .line 201
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 202
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x43810000    # 258.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->right:F

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x439a0000    # 308.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static dock(FI)Landroid/graphics/RectF;
    .locals 3

    const/4 v0, 0x1

    .line 85
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42b80000    # 92.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x41800000    # 16.0f

    add-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p0, v0

    mul-float/2addr v0, p1

    sub-float/2addr p0, v0

    .line 88
    new-instance v0, Landroid/graphics/RectF;

    add-float/2addr p1, p0

    const/high16 v1, 0x442d0000    # 692.0f

    const/high16 v2, 0x441c0000    # 624.0f

    invoke-direct {v0, p0, v2, p1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static dockItem(FII)Landroid/graphics/RectF;
    .locals 4

    .line 92
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->dock(FI)Landroid/graphics/RectF;

    move-result-object p0

    .line 93
    iget p1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v0, 0x41000000    # 8.0f

    add-float/2addr p1, v0

    int-to-float p2, p2

    const/high16 v0, 0x42b80000    # 92.0f

    mul-float/2addr p2, v0

    add-float/2addr p1, p2

    .line 94
    new-instance p2, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x40a00000    # 5.0f

    add-float/2addr v1, v2

    add-float/2addr v0, p1

    const/high16 v3, 0x40c00000    # 6.0f

    sub-float/2addr v0, v3

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p0, v2

    invoke-direct {p2, p1, v1, v0, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p2
.end method

.method static dockOrderButton(FIZ)Landroid/graphics/RectF;
    .locals 4

    .line 188
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->dockOrderRow(FI)Landroid/graphics/RectF;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_0

    .line 190
    new-instance p2, Landroid/graphics/RectF;

    iget v0, p0, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x42ac0000    # 86.0f

    sub-float/2addr v0, v1

    iget v1, p0, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, p1

    iget v2, p0, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x42380000    # 46.0f

    sub-float/2addr v2, v3

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p0, p1

    invoke-direct {p2, v0, v1, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p2

    .line 192
    :cond_0
    new-instance p2, Landroid/graphics/RectF;

    iget v0, p0, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x42200000    # 40.0f

    sub-float/2addr v0, v1

    iget v1, p0, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, p1

    iget v2, p0, Landroid/graphics/RectF;->right:F

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p0, p1

    invoke-direct {p2, v0, v1, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p2
.end method

.method static dockOrderRow(FI)Landroid/graphics/RectF;
    .locals 3

    .line 182
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 183
    iget v0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x43a10000    # 322.0f

    add-float/2addr v0, v1

    int-to-float p1, p1

    const/high16 v1, 0x42080000    # 34.0f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    .line 184
    new-instance p1, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    iget p0, p0, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41f00000    # 30.0f

    add-float/2addr v2, v0

    invoke-direct {p1, v1, v0, p0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static drawer(F)Landroid/graphics/RectF;
    .locals 4

    const/high16 v0, 0x41900000    # 18.0f

    sub-float/2addr p0, v0

    const/high16 v1, 0x43fa0000    # 500.0f

    sub-float v1, p0, v1

    .line 99
    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x442f8000    # 702.0f

    invoke-direct {v2, v1, v0, p0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v2
.end method

.method static fallbackSettings(F)Landroid/graphics/RectF;
    .locals 4

    .line 77
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41e00000    # 28.0f

    sub-float/2addr p0, v1

    const/high16 v1, 0x42580000    # 54.0f

    sub-float v1, p0, v1

    const v2, 0x441f8000    # 638.0f

    const/high16 v3, 0x442d0000    # 692.0f

    invoke-direct {v0, v1, v2, p0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static miniCard(F)Landroid/graphics/RectF;
    .locals 4

    const v0, 0x3e666666    # 0.225f

    mul-float/2addr p0, v0

    const/high16 v0, 0x43810000    # 258.0f

    .line 51
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 53
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41e00000    # 28.0f

    add-float/2addr p0, v1

    const/high16 v2, 0x442d0000    # 692.0f

    const v3, 0x440d8000    # 566.0f

    invoke-direct {v0, v1, v3, p0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static miniCenter(F)Landroid/graphics/RectF;
    .locals 5

    .line 67
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->miniCard(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 68
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x43180000    # 152.0f

    add-float/2addr v1, v2

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42980000    # 76.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x433a0000    # 186.0f

    add-float/2addr v3, v4

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42dc0000    # 110.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static miniNext(F)Landroid/graphics/RectF;
    .locals 5

    .line 72
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->miniCard(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 73
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x43400000    # 192.0f

    add-float/2addr v1, v2

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42a00000    # 80.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x435c0000    # 220.0f

    add-float/2addr v3, v4

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42dc0000    # 110.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static miniPrev(F)Landroid/graphics/RectF;
    .locals 5

    .line 62
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->miniCard(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 63
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42ec0000    # 118.0f

    add-float/2addr v1, v2

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42a00000    # 80.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x43120000    # 146.0f

    add-float/2addr v3, v4

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42dc0000    # 110.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static miniThumb(F)Landroid/graphics/RectF;
    .locals 5

    .line 57
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->miniCard(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 58
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41200000    # 10.0f

    add-float/2addr v1, v2

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41700000    # 15.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x42d40000    # 106.0f

    add-float/2addr v3, v4

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42de0000    # 111.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static modal(FF)Landroid/graphics/RectF;
    .locals 3

    const/high16 v0, 0x43de0000    # 444.0f

    sub-float/2addr p0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p0, v1

    const/high16 v2, 0x44340000    # 720.0f

    sub-float/2addr v2, p1

    mul-float/2addr v2, v1

    .line 209
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr v0, p0

    add-float/2addr p1, v2

    invoke-direct {v1, p0, v2, v0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1
.end method

.method static plateClearButton(F)Landroid/graphics/RectF;
    .locals 5

    .line 165
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 166
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    sub-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 167
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v0

    iget v0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x43900000    # 288.0f

    add-float/2addr v0, v3

    iget v3, p0, Landroid/graphics/RectF;->right:F

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x43a80000    # 336.0f

    add-float/2addr p0, v4

    invoke-direct {v1, v2, v0, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1
.end method

.method static plateEditButton(F)Landroid/graphics/RectF;
    .locals 5

    .line 159
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 160
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    sub-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 161
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Landroid/graphics/RectF;->left:F

    iget v3, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x43900000    # 288.0f

    add-float/2addr v3, v4

    iget v4, p0, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v0

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v0, 0x43a80000    # 336.0f

    add-float/2addr p0, v0

    invoke-direct {v1, v2, v3, v4, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1
.end method

.method static restorePill(F)Landroid/graphics/RectF;
    .locals 4

    .line 81
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p0, v1

    const/high16 v1, 0x42b80000    # 92.0f

    sub-float v2, p0, v1

    add-float/2addr p0, v1

    const/high16 v1, 0x442d0000    # 692.0f

    const v3, 0x44238000    # 654.0f

    invoke-direct {v0, v2, v3, p0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static scale(II)F
    .locals 0

    int-to-float p0, p1

    const/high16 p1, 0x44340000    # 720.0f

    div-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    .line 30
    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static segmentAt(Landroid/graphics/RectF;FI)I
    .locals 3

    .line 217
    iget v0, p0, Landroid/graphics/RectF;->left:F

    cmpg-float v0, p1, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 218
    :cond_0
    iget v0, p0, Landroid/graphics/RectF;->right:F

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1

    add-int/lit8 p2, p2, -0x1

    return p2

    :cond_1
    add-int/lit8 v0, p2, -0x1

    .line 219
    iget v2, p0, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v2

    int-to-float p2, p2

    mul-float/2addr p1, p2

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    div-float/2addr p1, p0

    float-to-int p0, p1

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static statusRect(F)Landroid/graphics/RectF;
    .locals 4

    .line 46
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41e00000    # 28.0f

    sub-float/2addr p0, v1

    const/high16 v1, 0x43a80000    # 336.0f

    sub-float v1, p0, v1

    const/high16 v2, 0x41b00000    # 22.0f

    const/high16 v3, 0x42d00000    # 104.0f

    invoke-direct {v0, v1, v2, p0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static swatchCell(FI)Landroid/graphics/RectF;
    .locals 4

    .line 143
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 145
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x42100000    # 36.0f

    sub-float/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    .line 146
    rem-int/lit8 v1, p1, 0x4

    .line 147
    div-int/lit8 p1, p1, 0x4

    .line 148
    iget v2, p0, Landroid/graphics/RectF;->left:F

    int-to-float v1, v1

    const/high16 v3, 0x41400000    # 12.0f

    add-float/2addr v3, v0

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    .line 149
    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x42400000    # 48.0f

    add-float/2addr p0, v1

    int-to-float p1, p1

    const/high16 v1, 0x42800000    # 64.0f

    mul-float/2addr p1, v1

    add-float/2addr p0, p1

    .line 150
    new-instance p1, Landroid/graphics/RectF;

    add-float/2addr v0, v2

    const/high16 v1, 0x42580000    # 54.0f

    add-float/2addr v1, p0

    invoke-direct {p1, v2, p0, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static tabRect(FI)Landroid/graphics/RectF;
    .locals 4

    .line 113
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object v0

    .line 114
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 116
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    sub-float/2addr v1, v2

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v1, v2

    .line 117
    iget p0, p0, Landroid/graphics/RectF;->left:F

    int-to-float p1, p1

    const/high16 v2, 0x40c00000    # 6.0f

    add-float/2addr v2, v1

    mul-float/2addr p1, v2

    add-float/2addr p0, p1

    .line 118
    new-instance p1, Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42880000    # 68.0f

    add-float/2addr v2, v3

    add-float/2addr v1, p0

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42d80000    # 108.0f

    add-float/2addr v0, v3

    invoke-direct {p1, p0, v2, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static topStatusRect(F)Landroid/graphics/RectF;
    .locals 4

    .line 38
    new-instance p0, Landroid/graphics/RectF;

    const/high16 v0, 0x436e0000    # 238.0f

    const/high16 v1, 0x42d80000    # 108.0f

    const/high16 v2, 0x42000000    # 32.0f

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v2, v3, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p0
.end method

.method static updateButton(F)Landroid/graphics/RectF;
    .locals 5

    .line 196
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 197
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x43440000    # 196.0f

    add-float/2addr v2, v3

    iget v3, p0, Landroid/graphics/RectF;->right:F

    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x43760000    # 246.0f

    add-float/2addr p0, v4

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method static vw(II)F
    .locals 1

    int-to-float v0, p0

    .line 34
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p0

    div-float/2addr v0, p0

    return v0
.end method

.method static wallpaperCard(FI)Landroid/graphics/RectF;
    .locals 3

    .line 122
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 124
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    sub-float/2addr v0, v1

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    .line 125
    iget v1, p0, Landroid/graphics/RectF;->left:F

    int-to-float p1, p1

    const/high16 v2, 0x41200000    # 10.0f

    add-float/2addr v2, v0

    mul-float/2addr p1, v2

    add-float/2addr v1, p1

    .line 126
    iget p0, p0, Landroid/graphics/RectF;->top:F

    const/high16 p1, 0x41f00000    # 30.0f

    add-float/2addr p0, p1

    .line 127
    new-instance p1, Landroid/graphics/RectF;

    add-float/2addr v0, v1

    const/high16 v2, 0x43160000    # 150.0f

    add-float/2addr v2, p0

    invoke-direct {p1, v1, p0, v0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static widgetRow(FI)Landroid/graphics/RectF;
    .locals 3

    .line 171
    invoke-static {p0}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object p0

    .line 172
    iget v0, p0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x40c00000    # 6.0f

    add-float/2addr v0, v1

    int-to-float p1, p1

    const/high16 v1, 0x42380000    # 46.0f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    .line 173
    new-instance p1, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    iget p0, p0, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x42280000    # 42.0f

    add-float/2addr v2, v0

    invoke-direct {p1, v1, v0, p0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static widgetSwitch(FI)Landroid/graphics/RectF;
    .locals 5

    .line 177
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->widgetRow(FI)Landroid/graphics/RectF;

    move-result-object p0

    .line 178
    new-instance p1, Landroid/graphics/RectF;

    iget v0, p0, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x42580000    # 54.0f

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    sub-float/2addr v1, v2

    iget v3, p0, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x40000000    # 2.0f

    sub-float/2addr v3, v4

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    add-float/2addr p0, v2

    invoke-direct {p1, v0, v1, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method
