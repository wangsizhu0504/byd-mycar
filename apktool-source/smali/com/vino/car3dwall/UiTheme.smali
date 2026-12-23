.class final Lcom/vino/car3dwall/UiTheme;
.super Ljava/lang/Object;
.source "UiTheme.java"


# static fields
.field private static final BOLD:Landroid/graphics/Typeface;

.field private static final DISPLAY:Landroid/graphics/Typeface;

.field static final ICON_STROKE:F = 2.0f

.field private static final LIGHT:Landroid/graphics/Typeface;

.field private static final MEDIUM:Landroid/graphics/Typeface;

.field static final RADIUS_CARD:F = 22.0f

.field static final RADIUS_CONTROL:F = 16.0f

.field static final RADIUS_DRAWER:F = 30.0f

.field static final RADIUS_PILL:F = 999.0f

.field static final RADIUS_SM:F = 12.0f

.field private static final REGULAR:Landroid/graphics/Typeface;

.field static final SPACE_1:F = 4.0f

.field static final SPACE_2:F = 8.0f

.field static final SPACE_3:F = 12.0f

.field static final SPACE_4:F = 16.0f

.field static final SPACE_5:F = 20.0f

.field static final SPACE_6:F = 24.0f

.field static final SPACE_7:F = 32.0f

.field static final SPACE_8:F = 40.0f

.field static final STROKE:F = 1.0f

.field static final TYPE_BODY:F = 16.0f

.field static final TYPE_CAPTION:F = 12.5f

.field static final TYPE_DISPLAY:F = 88.0f

.field static final TYPE_LABEL:F = 14.0f

.field static final TYPE_METRIC:F = 23.0f

.field static final TYPE_MICRO:F = 11.5f

.field static final TYPE_TITLE:F = 20.0f


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 43
    const-string v0, "sans-serif-condensed"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/UiTheme;->DISPLAY:Landroid/graphics/Typeface;

    .line 44
    const-string v0, "sans-serif-light"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/UiTheme;->LIGHT:Landroid/graphics/Typeface;

    .line 45
    const-string v0, "sans-serif"

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    sput-object v3, Lcom/vino/car3dwall/UiTheme;->REGULAR:Landroid/graphics/Typeface;

    .line 46
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    sput-object v2, Lcom/vino/car3dwall/UiTheme;->MEDIUM:Landroid/graphics/Typeface;

    .line 47
    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/UiTheme;->BOLD:Landroid/graphics/Typeface;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accent(Z)I
    .locals 0

    const p0, -0x495701

    return p0
.end method

.method static accentInk(Z)I
    .locals 0

    const p0, -0xedf1d5

    return p0
.end method

.method static bold()Landroid/graphics/Typeface;
    .locals 1

    .line 80
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->BOLD:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static card(Z)I
    .locals 0

    const p0, -0x19eaebd6

    return p0
.end method

.method static card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V
    .locals 0

    .line 96
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 97
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz p5, :cond_0

    .line 100
    sget-object p4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p4, 0x3f800000    # 1.0f

    .line 101
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 102
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method static cardElevated(Z)I
    .locals 0

    const p0, -0x5e3e5cb

    return p0
.end method

.method static cardStroke(Z)I
    .locals 0

    const p0, 0x42ffffff    # 127.99999f

    return p0
.end method

.method static centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V
    .locals 1

    .line 158
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-static {p1, p5, p6, p7, v0}, Lcom/vino/car3dwall/UiTheme;->prepareText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 159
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

.method static centeredNumeric(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V
    .locals 1

    .line 172
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-static {p1, p5, p6, p7, v0}, Lcom/vino/car3dwall/UiTheme;->prepareText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 173
    const-string p5, "tnum"

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 174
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

    .line 192
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 193
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 194
    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 195
    sget-object p6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 196
    sget-object p6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 197
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 198
    new-instance p5, Landroid/graphics/Path;

    invoke-direct {p5}, Landroid/graphics/Path;-><init>()V

    const p6, 0x3ed70a3d    # 0.42f

    mul-float/2addr p6, p4

    sub-float p6, p2, p6

    const v0, 0x3ca3d70a    # 0.02f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    .line 199
    invoke-virtual {p5, p6, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const p6, 0x3dcccccd    # 0.1f

    mul-float/2addr p6, p4

    sub-float p6, p2, p6

    const v0, 0x3ea3d70a    # 0.32f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    .line 200
    invoke-virtual {p5, p6, v0}, Landroid/graphics/Path;->lineTo(FF)V

    const p6, 0x3eeb851f    # 0.46f

    mul-float/2addr p6, p4

    add-float/2addr p2, p6

    const p6, 0x3eae147b    # 0.34f

    mul-float/2addr p4, p6

    sub-float/2addr p3, p4

    .line 201
    invoke-virtual {p5, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 202
    invoke-virtual {p0, p5, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method static display()Landroid/graphics/Typeface;
    .locals 1

    .line 81
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->DISPLAY:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static divider(Z)I
    .locals 0

    const p0, 0x36ffffff

    return p0
.end method

.method static divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V
    .locals 1

    .line 184
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 185
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 186
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 187
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    move-object p5, p1

    move p1, p2

    move p2, p4

    .line 188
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

    .line 219
    invoke-static {v5}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 220
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v9, 0x40000000    # 2.0f

    .line 221
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 222
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 223
    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 224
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

    .line 274
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, v6, v10

    mul-float/2addr v3, v10

    sub-float v8, v7, v3

    add-float v9, v6, v10

    add-float/2addr v3, v7

    invoke-direct {v1, v2, v8, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    mul-float/2addr v15, v10

    .line 275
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

    .line 276
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    .line 262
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

    .line 263
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, v10

    sub-float v3, v6, v2

    .line 264
    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v13, v10

    sub-float v3, v6, v13

    mul-float v8, v10, v16

    sub-float v8, v7, v8

    .line 265
    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v3, v6, v13

    .line 266
    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v2, v6

    .line 267
    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 268
    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v1, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, v10

    sub-float v2, v6, v1

    const v3, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, v10

    add-float/2addr v3, v7

    const v4, 0x3e2e147b    # 0.17f

    mul-float/2addr v10, v4

    .line 269
    invoke-virtual {v0, v2, v3, v10, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v1, v6

    .line 270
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

    .line 252
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 253
    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 254
    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v1, v6, v10

    add-float v3, v6, v10

    move v4, v2

    .line 255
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

    .line 257
    :goto_2
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, 0x404ccccd    # 3.2f

    .line 258
    invoke-virtual {v14, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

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

    .line 244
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

    .line 245
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr v6, v10

    sub-float v9, v6, v17

    invoke-direct {v1, v9, v3, v6, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v14, v1, v8, v8, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 246
    new-instance v1, Landroid/graphics/RectF;

    add-float v3, v7, v10

    sub-float v5, v3, v17

    invoke-direct {v1, v2, v5, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v14, v1, v8, v8, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 247
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v9, v5, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v14, v1, v8, v8, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void

    :cond_6
    move-object v14, v0

    .line 235
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sub-float v8, v7, v10

    .line 236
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

    .line 237
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    add-float v1, p3, v10

    add-float v3, p3, v9

    move v5, v4

    move v4, v2

    move v2, v5

    move/from16 v5, p3

    move v6, v8

    .line 238
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 239
    invoke-virtual {v14, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v0, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v10

    sub-float v0, p3, v0

    mul-float/2addr v13, v10

    add-float v1, v7, v13

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v10, v2

    .line 240
    invoke-virtual {v14, v0, v1, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_7
    move-object v11, v5

    const p5, 0x3da3d70a    # 0.08f

    .line 228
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

    .line 229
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

    .line 230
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

    .line 231
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v1, v3

    move v2, v4

    const v0, 0x3f0f5c29    # 0.56f

    mul-float/2addr v0, v10

    add-float v3, p3, v0

    mul-float v10, v10, p5

    add-float v4, p4, v10

    move-object/from16 v0, p0

    .line 232
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method static glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V
    .locals 9

    .line 113
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    if-eqz p5, :cond_0

    const p4, -0x5dee0c0

    goto :goto_0

    :cond_0
    const p4, -0xfe4e5cc

    :goto_0
    move v5, p4

    if-eqz p5, :cond_1

    const p4, -0xaedefde

    goto :goto_1

    :cond_1
    const p4, -0x15eeefdf

    :goto_1
    move v6, p4

    if-eqz p5, :cond_2

    const p4, 0x52ffffff

    goto :goto_2

    :cond_2
    const p4, 0x42ffffff    # 127.99999f

    .line 117
    :goto_2
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz p5, :cond_3

    const/high16 v0, 0x41d00000    # 26.0f

    goto :goto_3

    :cond_3
    const/high16 v0, 0x41a00000    # 20.0f

    :goto_3
    if-eqz p5, :cond_4

    const/high16 v1, 0x41200000    # 10.0f

    goto :goto_4

    :cond_4
    const/high16 v1, 0x41000000    # 8.0f

    :goto_4
    if-eqz p5, :cond_5

    const/high16 p5, -0x60000000

    goto :goto_5

    :cond_5
    const/high16 p5, -0x67000000

    :goto_5
    const/4 v8, 0x0

    .line 118
    invoke-virtual {p1, v0, v8, v1, p5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 120
    new-instance v0, Landroid/graphics/LinearGradient;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget v3, p2, Landroid/graphics/RectF;->right:F

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 122
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 p5, 0x0

    .line 123
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 p5, 0x0

    .line 124
    invoke-virtual {p1, v8, v8, v8, p5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 125
    sget-object p5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p5, 0x3f800000    # 1.0f

    .line 126
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 127
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 128
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method static good(Z)I
    .locals 0

    .line 67
    invoke-static {p0}, Lcom/vino/car3dwall/UiTheme;->metric(Z)I

    move-result p0

    return p0
.end method

.method static highlight(Z)I
    .locals 0

    const p0, -0x8838

    return p0
.end method

.method static ink(Z)I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method static light()Landroid/graphics/Typeface;
    .locals 1

    .line 77
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->LIGHT:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static medium()Landroid/graphics/Typeface;
    .locals 1

    .line 79
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->MEDIUM:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static metric(Z)I
    .locals 0

    const p0, -0x830d58

    return p0
.end method

.method static metricFill(Z)I
    .locals 0

    const p0, 0x2e7cf2a8

    return p0
.end method

.method static muted(Z)I
    .locals 0

    const p0, -0x3a3220

    return p0
.end method

.method static outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V
    .locals 1

    .line 132
    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 133
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 134
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 135
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 136
    invoke-virtual {p0, p2, p3, p3, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method static pill(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFLjava/lang/String;II)V
    .locals 6

    .line 178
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

    .line 179
    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    const/high16 p5, 0x41600000    # 14.0f

    .line 180
    sget-object p7, Lcom/vino/car3dwall/UiTheme;->MEDIUM:Landroid/graphics/Typeface;

    move p4, p3

    move p3, p2

    move-object p2, p6

    move p6, p8

    invoke-static/range {p0 .. p7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private static prepareText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V
    .locals 0

    .line 140
    invoke-static {p0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 141
    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 142
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 143
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 144
    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 p2, 0x1

    .line 145
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    .line 146
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 p2, 0x41c00000    # 24.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_0

    const p1, -0x438a3d71    # -0.015f

    goto :goto_0

    :cond_0
    const/high16 p2, 0x41480000    # 12.5f

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_1

    const p1, 0x3ca3d70a    # 0.02f

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 147
    :goto_0
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    return-void
.end method

.method static regular()Landroid/graphics/Typeface;
    .locals 1

    .line 78
    sget-object v0, Lcom/vino/car3dwall/UiTheme;->REGULAR:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static reset(Landroid/graphics/Paint;)V
    .locals 3

    const/4 v0, 0x0

    .line 84
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 85
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 86
    invoke-virtual {p0, v2, v2, v2, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 87
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 88
    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 89
    sget-object v1, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    const/16 v1, 0xff

    .line 90
    invoke-virtual {p0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 91
    invoke-virtual {p0, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 92
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setFontFeatureSettings(Ljava/lang/String;)V

    return-void
.end method

.method static scrim(Z)I
    .locals 0

    const p0, -0x33f7f8ef    # -3.565882E7f

    return p0
.end method

.method static selected(Z)I
    .locals 0

    const p0, 0x55b6a8ff

    return p0
.end method

.method static text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V
    .locals 0

    .line 152
    invoke-static {p1, p5, p6, p7, p8}, Lcom/vino/car3dwall/UiTheme;->prepareText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 153
    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method static textNumeric(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V
    .locals 0

    .line 165
    invoke-static {p1, p5, p6, p7, p8}, Lcom/vino/car3dwall/UiTheme;->prepareText(Landroid/graphics/Paint;FILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 166
    const-string p5, "tnum"

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 167
    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method static toggle(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;ZZ)V
    .locals 8

    .line 206
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    if-eqz p3, :cond_0

    .line 207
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

    .line 208
    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    const p0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p0

    if-eqz p3, :cond_1

    .line 210
    iget p0, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr p0, v5

    goto :goto_1

    :cond_1
    iget p0, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr p0, v5

    .line 211
    :goto_1
    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    if-eqz p3, :cond_2

    .line 212
    invoke-static {p4}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result p1

    goto :goto_2

    :cond_2
    if-eqz p4, :cond_3

    const p1, -0x1e1706

    goto :goto_2

    :cond_3
    const/4 p1, -0x1

    :goto_2
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    const/high16 p2, 0x33000000

    const/high16 p3, 0x40400000    # 3.0f

    const/4 p4, 0x0

    .line 213
    invoke-virtual {v3, p3, p4, p1, p2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 214
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    invoke-virtual {v2, p0, p1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method static track(Z)I
    .locals 0

    const p0, 0x30ffffff

    return p0
.end method

.method static warn(Z)I
    .locals 0

    const/16 p0, -0x2e9a

    return p0
.end method
