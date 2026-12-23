.class final Lcom/vino/car3dwall/UiTheme;
.super Ljava/lang/Object;
.source "UiTheme.java"


# static fields
.field private static final LIGHT:Landroid/graphics/Typeface;

.field private static final MEDIUM:Landroid/graphics/Typeface;

.field static final RADIUS_CARD:F = 22.0f

.field static final RADIUS_CONTROL:F = 14.0f

.field static final RADIUS_PILL:F = 999.0f

.field private static final REGULAR:Landroid/graphics/Typeface;

.field static final STROKE:F = 1.1f


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    const-string v0, "sans-serif-light"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/UiTheme;->LIGHT:Landroid/graphics/Typeface;

    .line 20
    const-string v0, "sans-serif"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/UiTheme;->REGULAR:Landroid/graphics/Typeface;

    .line 21
    const-string v0, "sans-serif-medium"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/UiTheme;->MEDIUM:Landroid/graphics/Typeface;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accent(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0xa02b01

    return p0

    :cond_0
    const p0, -0xf7815c

    return p0
.end method

.method static accentInk(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0xfaebe1

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method static card(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x26eee7da

    return p0

    :cond_0
    const p0, -0x19000001

    return p0
.end method

.method static card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V
    .locals 0

    .line 55
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 56
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz p5, :cond_0

    .line 59
    sget-object p4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p4, 0x3f8ccccd    # 1.1f

    .line 60
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 61
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 62
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method static cardElevated(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x14e8ddcc

    return p0

    :cond_0
    const p0, -0x8000001

    return p0
.end method

.method static cardStroke(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, 0x2effffff

    return p0

    :cond_0
    const p0, 0x1a0d1a28

    return p0
.end method

.method static centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V
    .locals 0

    .line 88
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 89
    invoke-virtual {p1, p7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 90
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 91
    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 92
    sget-object p5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 p5, 0x1

    .line 93
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    .line 94
    invoke-virtual {p1}, Landroid/graphics/Paint;->ascent()F

    move-result p5

    invoke-virtual {p1}, Landroid/graphics/Paint;->descent()F

    move-result p6

    add-float/2addr p5, p6

    const/high16 p6, 0x3f000000    # 0.5f

    mul-float/2addr p5, p6

    sub-float/2addr p4, p5

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method static check(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFIF)V
    .locals 1

    .line 112
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 113
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 114
    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 115
    sget-object p6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 116
    sget-object p6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 117
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    new-instance p5, Landroid/graphics/Path;

    invoke-direct {p5}, Landroid/graphics/Path;-><init>()V

    const p6, 0x3ed70a3d    # 0.42f

    mul-float/2addr p6, p4

    sub-float p6, p2, p6

    const v0, 0x3ca3d70a    # 0.02f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    .line 119
    invoke-virtual {p5, p6, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const p6, 0x3dcccccd    # 0.1f

    mul-float/2addr p6, p4

    sub-float p6, p2, p6

    const v0, 0x3ea3d70a    # 0.32f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    .line 120
    invoke-virtual {p5, p6, v0}, Landroid/graphics/Path;->lineTo(FF)V

    const p6, 0x3eeb851f    # 0.46f

    mul-float/2addr p6, p4

    add-float/2addr p2, p6

    const p6, 0x3eae147b    # 0.34f

    mul-float/2addr p4, p6

    sub-float/2addr p3, p4

    .line 121
    invoke-virtual {p5, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 122
    invoke-virtual {p0, p5, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method static divider(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, 0x22ffffff

    return p0

    :cond_0
    const p0, 0x1f0d1a28

    return p0
.end method

.method static divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V
    .locals 1

    .line 104
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 105
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 106
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 107
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    move-object p5, p1

    move p1, p2

    move p2, p4

    .line 108
    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method static dockIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFFI)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move/from16 v1, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p6

    .line 138
    invoke-static {v5}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 139
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v9, 0x400ccccd    # 2.2f

    .line 140
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 141
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 142
    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 143
    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v10, p5, v2

    const v3, 0x3f0ccccd    # 0.55f

    const v12, 0x3eb33333    # 0.35f

    const v4, 0x3f47ae14    # 0.78f

    const v13, 0x3e8f5c29    # 0.28f

    const/high16 v14, 0x40800000    # 4.0f

    if-eqz v1, :cond_7

    const/high16 v15, 0x3e800000    # 0.25f

    const p5, 0x3da3d70a    # 0.08f

    const/4 v11, 0x1

    if-eq v1, v11, :cond_6

    move/from16 v16, v2

    const/4 v2, 0x2

    const v17, 0x3ed70a3d    # 0.42f

    if-eq v1, v2, :cond_5

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    .line 194
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, v6, v10

    mul-float/2addr v3, v10

    sub-float v8, v7, v3

    add-float v9, v6, v10

    add-float/2addr v3, v7

    invoke-direct {v1, v2, v8, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    mul-float/2addr v15, v10

    .line 195
    invoke-virtual {v0, v6, v7, v15, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v1, 0x3f51eb85    # 0.82f

    mul-float/2addr v1, v10

    move v2, v1

    sub-float v1, v6, v2

    mul-float/2addr v10, v4

    move v3, v2

    add-float v2, v7, v10

    add-float/2addr v3, v6

    sub-float v4, v7, v10

    .line 196
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    .line 182
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v2, v10

    sub-float v3, v6, v2

    mul-float v11, v10, p5

    sub-float v4, v7, v11

    add-float/2addr v2, v6

    mul-float v17, v17, v10

    add-float v8, v7, v17

    invoke-direct {v1, v3, v4, v2, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v1, v14, v14, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 183
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, v10

    sub-float v3, v6, v2

    .line 184
    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v13, v10

    sub-float v3, v6, v13

    mul-float v8, v10, v16

    sub-float v8, v7, v8

    .line 185
    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v3, v6, v13

    .line 186
    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v2, v6

    .line 187
    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 188
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v1, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, v10

    sub-float v2, v6, v1

    const v3, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, v10

    add-float/2addr v3, v7

    const v4, 0x3e2e147b    # 0.17f

    mul-float/2addr v10, v4

    .line 189
    invoke-virtual {v0, v2, v3, v10, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v1, v6

    .line 190
    invoke-virtual {v0, v1, v3, v10, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_1
    const/4 v1, -0x1

    move v13, v1

    :goto_0
    if-gt v13, v11, :cond_4

    int-to-float v1, v13

    mul-float/2addr v1, v10

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v2

    add-float v2, v7, v1

    sub-float v1, v6, v10

    add-float v3, v6, v10

    move v4, v2

    .line 171
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v14, v0

    move-object v0, v5

    if-nez v13, :cond_2

    mul-float v1, v10, v12

    :goto_1
    add-float/2addr v1, v6

    goto :goto_2

    :cond_2
    if-gez v13, :cond_3

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v10

    sub-float v1, v6, v1

    goto :goto_2

    :cond_3
    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v10

    goto :goto_1

    .line 173
    :goto_2
    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 174
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x404ccccd    # 3.2f

    .line 175
    invoke-virtual {v14, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 176
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 177
    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 178
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    add-int/lit8 v13, v13, 0x1

    move-object v5, v0

    move-object v0, v14

    goto :goto_0

    :cond_4
    return-void

    :cond_5
    move-object v14, v0

    move-object v0, v5

    mul-float v17, v17, v10

    .line 163
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, v6, v10

    sub-float v3, v7, v10

    const v4, 0x3fcccccd    # 1.6f

    mul-float v17, v17, v4

    add-float v4, v2, v17

    add-float v5, v3, v17

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v8, 0x40400000    # 3.0f

    invoke-virtual {v14, v1, v8, v8, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 164
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr v6, v10

    sub-float v9, v6, v17

    invoke-direct {v1, v9, v3, v6, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v14, v1, v8, v8, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 165
    new-instance v1, Landroid/graphics/RectF;

    add-float v3, v7, v10

    sub-float v5, v3, v17

    invoke-direct {v1, v2, v5, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v14, v1, v8, v8, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 166
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v9, v5, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v14, v1, v8, v8, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void

    :cond_6
    move-object v14, v0

    .line 154
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sub-float v8, v7, v10

    .line 155
    invoke-virtual {v0, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    const v1, 0x3f19999a    # 0.6f

    mul-float v9, v10, v1

    sub-float v1, v6, v9

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v10

    sub-float v2, v7, v2

    sub-float v3, v6, v10

    mul-float/2addr v15, v10

    add-float v4, v7, v15

    add-float v6, v7, v10

    move-object/from16 v11, p1

    move/from16 v5, p3

    .line 156
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    add-float v1, p3, v10

    add-float v3, p3, v9

    move v5, v4

    move v4, v2

    move v2, v5

    move/from16 v5, p3

    move v6, v8

    .line 157
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 158
    invoke-virtual {v14, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v0, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v10

    sub-float v0, p3, v0

    mul-float/2addr v13, v10

    add-float v1, v7, v13

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v10, v2

    .line 159
    invoke-virtual {v14, v0, v1, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_7
    move-object v11, v5

    const p5, 0x3da3d70a    # 0.08f

    .line 147
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, p3, v10

    mul-float/2addr v4, v10

    sub-float v5, v7, v4

    add-float v6, p3, v10

    add-float/2addr v4, v7

    invoke-direct {v1, v2, v5, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v1, v14, v14, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    mul-float/2addr v12, v10

    sub-float v1, p3, v12

    mul-float/2addr v13, v10

    sub-float v2, v7, v13

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v10

    .line 148
    invoke-virtual {v0, v1, v2, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float/2addr v3, v10

    sub-float v1, p3, v3

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v10

    add-float/2addr v2, v7

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v10

    sub-float v3, p3, v3

    move v4, v7

    move-object v5, v11

    .line 149
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v1, v3

    add-float v3, p3, v13

    const v0, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v10

    add-float v2, p4, v0

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move v4, v2

    move/from16 v2, p4

    .line 150
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v1, v3

    move v2, v4

    const v0, 0x3f0f5c29    # 0.56f

    mul-float/2addr v0, v10

    add-float v3, p3, v0

    mul-float v10, v10, p5

    add-float v4, p4, v10

    move-object/from16 v0, p0

    .line 151
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method static good(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x971c5e

    return p0

    :cond_0
    const p0, -0xf185b4

    return p0
.end method

.method static ink(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0xd0801

    return p0

    :cond_0
    const p0, -0xf2e5d8

    return p0
.end method

.method static light()Landroid/graphics/Typeface;
    .locals 1

    .line 40
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->LIGHT:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static medium()Landroid/graphics/Typeface;
    .locals 1

    .line 42
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->MEDIUM:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static muted(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x574834

    return p0

    :cond_0
    const p0, -0xad9c86

    return p0
.end method

.method static outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V
    .locals 1

    .line 67
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 68
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 69
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 70
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 71
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method static pill(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFLjava/lang/String;II)V
    .locals 6

    .line 98
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p4, v0

    sub-float v1, p2, p4

    mul-float v3, p5, v0

    sub-float p5, p3, v3

    add-float/2addr p4, p2

    add-float v0, p3, v3

    invoke-direct {v2, v1, p5, p4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, p7

    .line 99
    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    const/high16 p5, 0x41680000    # 14.5f

    .line 100
    sget-object p7, Lcom/vino/car3dwall/UiTheme;->MEDIUM:Landroid/graphics/Typeface;

    move p4, p3

    move p3, p2

    move-object p2, p6

    move p6, p8

    invoke-static/range {p0 .. p7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method static regular()Landroid/graphics/Typeface;
    .locals 1

    .line 41
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->REGULAR:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static reset(Landroid/graphics/Paint;)V
    .locals 2

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 46
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 47
    invoke-virtual {p0, v0, v0, v0, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 48
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 49
    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 50
    sget-object v0, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const/16 v0, 0xff

    .line 51
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method static scrim(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, -0x59f6f2ec

    return p0

    :cond_0
    const p0, 0x7a101a28

    return p0
.end method

.method static selected(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, 0x385fd4ff

    return p0

    :cond_0
    const p0, 0x26087ea4

    return p0
.end method

.method static text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V
    .locals 0

    .line 76
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 77
    invoke-virtual {p1, p7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 78
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 79
    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    invoke-virtual {p1, p8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 p5, 0x1

    .line 81
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    .line 82
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 83
    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method static toggle(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;ZZ)V
    .locals 8

    .line 126
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    if-eqz p3, :cond_0

    .line 127
    invoke-static {p4}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static {p4}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v1

    :goto_0
    move v6, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v5, v0, v1

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .line 128
    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    const p0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p0

    if-eqz p3, :cond_1

    .line 130
    iget p0, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr p0, v5

    goto :goto_1

    :cond_1
    iget p0, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr p0, v5

    .line 131
    :goto_1
    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    if-eqz p3, :cond_2

    .line 132
    invoke-static {p4}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result p1

    goto :goto_2

    :cond_2
    if-eqz p4, :cond_3

    const p1, -0x271c0c

    goto :goto_2

    :cond_3
    const/4 p1, -0x1

    :goto_2
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 133
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    invoke-virtual {v2, p0, p1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method static track(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const p0, 0x24ffffff

    return p0

    :cond_0
    const p0, 0x140d1a28

    return p0
.end method

.method static warn(Z)I
    .locals 0

    if-eqz p0, :cond_0

    const/16 p0, -0x3f95

    return p0

    :cond_0
    const p0, -0x47a300

    return p0
.end method
