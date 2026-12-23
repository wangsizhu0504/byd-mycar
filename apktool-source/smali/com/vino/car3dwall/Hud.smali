.class final Lcom/vino/car3dwall/Hud;
.super Ljava/lang/Object;
.source "Hud.java"


# static fields
.field private static final HEX:Ljava/lang/String; = "0123456789ABCDEF"

.field private static final HUES:[I

.field private static final MODE_ANNOUNCEMENT:I = 0x4

.field private static final MODE_DIAGNOSTICS:I = 0x6

.field private static final MODE_HIDDEN:I = 0x9

.field private static final MODE_HOME:I = 0x0

.field private static final MODE_NOTICE:I = 0x3

.field private static final MODE_PAINT:I = 0x7

.field private static final MODE_PLATE:I = 0x8

.field private static final MODE_REPORT:I = 0x5

.field private static final MODE_SETTINGS:I = 0x1

.field private static final MODE_TYRES:I = 0x2


# instance fields
.field private final assets:Landroid/content/res/AssetManager;

.field private c:Landroid/graphics/Canvas;

.field private confirmation:Lcom/vino/car3dwall/UploadConfirmation;

.field private final d:Lcom/vino/car3dwall/Desk;

.field private final gl:Lcom/vino/car3dwall/GL$Program;

.field private layer:Landroid/graphics/Bitmap;

.field loading:Lcom/vino/car3dwall/VehicleEntry;

.field private mode:I

.field private final p:Landroid/graphics/Paint;

.field private final platePreviews:[Landroid/graphics/Bitmap;

.field private reported:Lcom/vino/car3dwall/Notice;

.field private revision:I

.field private final tex:I

.field private final thumbs:[Landroid/graphics/Bitmap;

.field private final tp:Landroid/graphics/Paint;

.field private viewH:I

.field private viewW:I

.field private viewer:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    .line 44
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/vino/car3dwall/Hud;->HUES:[I

    return-void

    nop

    :array_0
    .array-data 4
        -0x10000
        -0x100
        -0xff0100
        -0xff0001
        -0xffff01
        -0xff01
        -0x10000
    .end array-data
.end method

.method constructor <init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/Desk;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    const/4 v0, 0x6

    .line 53
    new-array v1, v0, [Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    .line 54
    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->platePreviews:[Landroid/graphics/Bitmap;

    const/4 v0, -0x1

    .line 59
    iput v0, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 60
    iput v0, p0, Lcom/vino/car3dwall/Hud;->revision:I

    .line 67
    iput-object p1, p0, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    .line 68
    iput-object p2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    .line 69
    new-instance p2, Lcom/vino/car3dwall/GL$Program;

    const-string v0, "hud"

    invoke-direct {p2, p1, v0, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const/4 p1, 0x0

    .line 70
    invoke-static {p1}, Lcom/vino/car3dwall/GL;->texture(Z)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Hud;->tex:I

    return-void
.end method

.method private blendAlpha(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method

.method private drawAnnouncementLayer(Landroid/graphics/Canvas;II)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 627
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-nez v4, :cond_0

    goto :goto_0

    .line 628
    :cond_0
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v10, v4, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    .line 629
    iget-object v11, v10, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-nez v11, :cond_1

    :goto_0
    return-void

    .line 631
    :cond_1
    iget-boolean v4, v0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v10, v2, v3, v4}, Lcom/vino/car3dwall/Announcements;->scale(IIZ)F

    move-result v4

    .line 632
    iget-boolean v5, v0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v10, v2, v3, v5}, Lcom/vino/car3dwall/Announcements;->top(IIZ)F

    move-result v3

    .line 633
    invoke-virtual {v10}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result v5

    int-to-float v12, v5

    .line 634
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    int-to-float v2, v2

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v2, v13

    const/high16 v5, 0x43840000    # 264.0f

    mul-float/2addr v5, v4

    sub-float/2addr v2, v5

    .line 635
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 636
    invoke-virtual {v1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 637
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v14, v2, Lcom/vino/car3dwall/Desk;->night:Z

    .line 638
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v2, 0x44040000    # 528.0f

    const/4 v15, 0x0

    invoke-direct {v3, v15, v15, v2, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 639
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v5

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v6

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 640
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v7

    .line 641
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/high16 v1, 0x43d20000    # 420.0f

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v3

    const-string v4, ""

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {v0, v4, v1, v5, v3}, Lcom/vino/car3dwall/Hud;->truncate(Ljava/lang/String;FFLandroid/graphics/Typeface;)Ljava/lang/String;

    move-result-object v3

    .line 642
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v1, v4

    const/high16 v4, 0x41e00000    # 28.0f

    move v6, v5

    const/high16 v5, 0x42300000    # 44.0f

    move/from16 v16, v6

    const/high16 v6, 0x41b00000    # 22.0f

    move-object/from16 p2, v1

    move-object/from16 v1, p1

    .line 641
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 643
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 644
    sget-object v7, Lcom/vino/car3dwall/Announcements;->CLOSE:Landroid/graphics/RectF;

    .line 645
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    iget v1, v7, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41000000    # 8.0f

    add-float/2addr v1, v4

    iget v5, v7, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v4

    iget v6, v7, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v4

    iget v8, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v8, v4

    invoke-direct {v3, v1, v5, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 646
    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    move-object/from16 v1, p1

    .line 645
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 647
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 648
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 649
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 650
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 651
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 652
    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 653
    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    sub-float v4, v1, v3

    sub-float v5, v2, v3

    add-float/2addr v1, v3

    add-float/2addr v3, v2

    .line 654
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v2, v5

    move v5, v3

    move v3, v2

    move v2, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 655
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v1, v4

    move v4, v2

    move v2, v1

    move v1, v5

    move v5, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 658
    iget-object v2, v10, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 659
    iget-object v2, v10, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    .line 660
    sget-object v4, Lcom/vino/car3dwall/Announcements;->IMAGE:Landroid/graphics/RectF;

    .line 661
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 662
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v5

    .line 663
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v5

    .line 664
    new-instance v5, Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    mul-float/2addr v6, v13

    sub-float/2addr v8, v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    mul-float/2addr v7, v13

    sub-float/2addr v9, v7

    .line 665
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    add-float/2addr v13, v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v4, v7

    invoke-direct {v5, v8, v9, v13, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 666
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 667
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/4 v4, 0x0

    .line 668
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/16 v2, 0x11e

    goto :goto_1

    :cond_2
    const/16 v2, 0x4c

    .line 673
    :goto_1
    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v3}, Landroid/text/TextPaint;-><init>(I)V

    .line 674
    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v7, 0x41880000    # 17.0f

    .line 675
    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 676
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 677
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x1d8

    const/4 v8, 0x0

    move-object/from16 v9, p2

    invoke-static {v9, v8, v5, v4, v6}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    const/high16 v5, 0x40800000    # 4.0f

    const/high16 v6, 0x3f800000    # 1.0f

    .line 678
    invoke-virtual {v4, v5, v6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v4

    float-to-int v5, v12

    .line 679
    iget-object v8, v11, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-nez v8, :cond_3

    const/16 v8, 0x18

    goto :goto_2

    :cond_3
    const/16 v8, 0x5a

    :goto_2
    sub-int/2addr v5, v8

    sub-int v8, v5, v2

    .line 680
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 681
    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v8

    sub-int/2addr v8, v3

    int-to-float v8, v8

    invoke-static {v15, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iput v8, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    .line 682
    iget v8, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    iget v9, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    iput v8, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    .line 683
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    int-to-float v2, v2

    int-to-float v5, v5

    const/high16 v8, 0x41e00000    # 28.0f

    const/high16 v9, 0x43fa0000    # 500.0f

    .line 684
    invoke-virtual {v1, v8, v2, v9, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 685
    iget v5, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    sub-float v5, v2, v5

    invoke-virtual {v1, v8, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 686
    invoke-virtual {v4, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 687
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 688
    iget v5, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    cmpl-float v5, v5, v15

    if-lez v5, :cond_4

    mul-int v5, v3, v3

    int-to-float v5, v5

    .line 689
    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v5, v4

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    int-to-float v3, v3

    sub-float/2addr v3, v4

    .line 690
    iget v5, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    mul-float/2addr v3, v5

    iget v5, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    div-float/2addr v3, v5

    add-float/2addr v2, v3

    .line 691
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v5, v3

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v6, 0x44000000    # 512.0f

    add-float/2addr v4, v2

    const v10, 0x43fe8000    # 509.0f

    invoke-direct {v3, v10, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v2, v5

    .line 692
    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x3fc00000    # 1.5f

    .line 691
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 694
    :cond_4
    iget-object v1, v11, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 695
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v1, 0x42940000    # 74.0f

    sub-float v1, v12, v1

    sub-float v12, v12, v16

    invoke-direct {v2, v8, v1, v9, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 696
    iget-object v1, v11, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    const/high16 v3, 0x43b40000    # 360.0f

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-direct {v0, v1, v3, v7, v4}, Lcom/vino/car3dwall/Hud;->truncate(Ljava/lang/String;FFLandroid/graphics/Typeface;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    move-object/from16 v1, p1

    move v5, v14

    .line 697
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 699
    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawArrowButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZZ)V
    .locals 13

    .line 537
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41200000    # 10.0f

    move-object v0, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 538
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 539
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 540
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 541
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 542
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 543
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz p4, :cond_0

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v1

    const/16 v2, 0x66

    invoke-direct {p0, v1, v2}, Lcom/vino/car3dwall/Hud;->blendAlpha(II)I

    move-result v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 544
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    .line 545
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    const/high16 v0, 0x40800000    # 4.0f

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40c00000    # 6.0f

    if-eqz p3, :cond_1

    move v9, v7

    sub-float v7, v9, v2

    add-float v10, p2, v1

    sub-float v8, p2, v0

    .line 547
    iget-object v11, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v6, v10

    move v10, v8

    move v8, v6

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v12, v10

    move v10, v8

    move v8, v12

    add-float v7, v9, v2

    .line 548
    iget-object v11, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v6, v9

    move v9, v7

    move v7, v6

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    :cond_1
    move v9, v7

    sub-float v7, v9, v2

    sub-float v10, p2, v1

    add-float v8, p2, v0

    .line 550
    iget-object v11, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v6, v10

    move v10, v8

    move v8, v6

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v12, v10

    move v10, v8

    move v8, v12

    add-float v7, v9, v2

    .line 551
    iget-object v11, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v6, v9

    move v9, v7

    move v7, v6

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawCenterCrop(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 7

    if-nez p2, :cond_0

    return-void

    .line 1098
    :cond_0
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1099
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, v0

    .line 1100
    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v0

    .line 1101
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    .line 1102
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v2

    mul-float/2addr v4, v3

    .line 1103
    new-instance v3, Landroid/graphics/Rect;

    float-to-int v5, v0

    float-to-int v6, v4

    add-float/2addr v0, v1

    float-to-int v0, v0

    add-float/2addr v4, v2

    float-to-int v1, v4

    invoke-direct {v3, v5, v6, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1104
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1105
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1106
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v3, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V
    .locals 7

    .line 872
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 873
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p5}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 874
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 875
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 876
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 877
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 878
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p5}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    const p5, 0x3eae147b    # 0.34f

    mul-float/2addr p4, p5

    sub-float v1, p2, p4

    sub-float v2, p3, p4

    add-float v3, p2, p4

    add-float v4, p3, p4

    .line 880
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 881
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v6, v3

    move v3, v1

    move v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawColorEditor(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Paints$Editor;Z)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v9, p2

    .line 970
    iget-object v2, v9, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    const/4 v10, 0x0

    .line 971
    aget v3, v2, v10

    const/4 v4, 0x3

    new-array v4, v4, [F

    aput v3, v4, v10

    const/4 v11, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v4, v11

    const/4 v5, 0x2

    aput v3, v4, v5

    invoke-static {v4}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v18

    .line 972
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 973
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    const/16 v17, -0x1

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v13, 0x41e00000    # 28.0f

    const/4 v14, 0x0

    const/high16 v15, 0x43d00000    # 416.0f

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 974
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v12, 0x41e00000    # 28.0f

    const/high16 v4, 0x430c0000    # 140.0f

    const/high16 v13, 0x43d00000    # 416.0f

    const/high16 v6, 0x43720000    # 242.0f

    invoke-direct {v3, v12, v4, v13, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v1, v3, v8, v8, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 975
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    const/high16 v20, -0x1000000

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/high16 v16, 0x430c0000    # 140.0f

    const/16 v17, 0x0

    const/high16 v18, 0x43720000    # 242.0f

    const/16 v19, 0x0

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 976
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v12, v4, v13, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v8, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 977
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    sget-object v19, Lcom/vino/car3dwall/Hud;->HUES:[I

    const/16 v20, 0x0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v15, 0x41e00000    # 28.0f

    const/16 v16, 0x0

    const/high16 v17, 0x43d00000    # 416.0f

    const/16 v18, 0x0

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 978
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v4, 0x43840000    # 264.0f

    const/high16 v7, 0x43920000    # 292.0f

    invoke-direct {v3, v12, v4, v13, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, 0x41600000    # 14.0f

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v4, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 979
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 980
    aget v3, v2, v11

    const/high16 v4, 0x43c20000    # 388.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v12

    .line 981
    aget v5, v2, v5

    const/high16 v7, 0x42cc0000    # 102.0f

    mul-float/2addr v5, v7

    sub-float/2addr v6, v5

    .line 982
    aget v2, v2, v10

    mul-float/2addr v2, v4

    const/high16 v4, 0x43b40000    # 360.0f

    div-float/2addr v2, v4

    add-float/2addr v2, v12

    .line 983
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 984
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 985
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, -0x5a000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 986
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v1, v3, v6, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 987
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x438b0000    # 278.0f

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v1, v2, v7, v14, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 988
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 989
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v8, 0x40200000    # 2.5f

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 990
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 991
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v14, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 992
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 993
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const-string v3, "#"

    const/high16 v4, 0x421c0000    # 39.0f

    const v5, 0x43a78000    # 335.0f

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 994
    invoke-virtual {v9}, Lcom/vino/car3dwall/Paints$Editor;->hex()Ljava/lang/String;

    move-result-object v15

    move v7, v10

    :goto_0
    const/4 v1, 0x6

    const/high16 v2, 0x43b20000    # 356.0f

    const/high16 v3, 0x439d0000    # 314.0f

    if-ge v7, v1, :cond_3

    .line 996
    iget v1, v9, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    if-ne v7, v1, :cond_0

    move v8, v11

    goto :goto_1

    :cond_0
    move v8, v10

    .line 997
    :goto_1
    new-instance v1, Landroid/graphics/RectF;

    int-to-float v4, v7

    const/high16 v5, 0x42300000    # 44.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x42680000    # 58.0f

    add-float/2addr v5, v4

    const/high16 v6, 0x42c40000    # 98.0f

    add-float/2addr v4, v6

    invoke-direct {v1, v5, v3, v4, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 998
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_1

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v3

    goto :goto_2

    :cond_1
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v3

    :goto_2
    move v5, v3

    const/4 v6, 0x0

    const/high16 v4, 0x41300000    # 11.0f

    move-object v3, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 999
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v1, v7, 0x1

    invoke-virtual {v15, v7, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    move-object v5, v3

    move-object v3, v4

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    if-eqz v8, :cond_2

    .line 1000
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v6

    goto :goto_3

    :cond_2
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    :goto_3
    move v7, v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v6, 0x41a00000    # 20.0f

    move/from16 v16, v1

    move-object/from16 v1, p1

    .line 999
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    move/from16 v7, v16

    goto :goto_0

    :cond_3
    move-object/from16 v1, p1

    .line 1002
    new-instance v4, Landroid/graphics/RectF;

    const v5, 0x43a68000    # 333.0f

    invoke-direct {v4, v5, v3, v13, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1003
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1004
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget-object v3, v9, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget v3, v3, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const/high16 v5, -0x1000000

    or-int/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1005
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v14, v14, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1006
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz p3, :cond_4

    const v3, 0x66ffffff

    goto :goto_4

    :cond_4
    const/high16 v3, 0x33000000

    :goto_4
    move v5, v3

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v3, v4

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    :goto_5
    const/16 v1, 0x10

    if-ge v10, v1, :cond_5

    .line 1008
    new-instance v3, Landroid/graphics/RectF;

    rem-int/lit8 v1, v10, 0x8

    int-to-float v1, v1

    const/high16 v2, 0x42440000    # 49.0f

    mul-float/2addr v1, v2

    add-float v2, v1, v12

    div-int/lit8 v4, v10, 0x8

    int-to-float v4, v4

    const/high16 v5, 0x42540000    # 53.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x43b90000    # 370.0f

    add-float/2addr v5, v4

    const/high16 v6, 0x428c0000    # 70.0f

    add-float/2addr v1, v6

    add-float/2addr v4, v13

    invoke-direct {v3, v2, v5, v1, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1010
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1011
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v9, v10, 0x1

    const-string v1, "0123456789ABCDEF"

    invoke-virtual {v1, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 1012
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v6, 0x41900000    # 18.0f

    move-object v3, v1

    move-object/from16 v1, p1

    .line 1011
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    move v10, v9

    goto :goto_5

    :cond_5
    return-void
.end method

.method private drawDiagnosticsCard(Landroid/graphics/Canvas;F)V
    .locals 15

    const/high16 v0, 0x43ee0000    # 476.0f

    move/from16 v1, p2

    .line 825
    invoke-static {v1, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v1

    .line 826
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 827
    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    move-object/from16 v3, p1

    invoke-virtual {v3, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 828
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v12, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 829
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x43de0000    # 444.0f

    invoke-direct {v5, v1, v1, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 830
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v7

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v8

    const/high16 v6, 0x41d00000    # 26.0f

    .line 829
    invoke-static/range {v3 .. v8}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 831
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 832
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 833
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 834
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 835
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 836
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x42300000    # 44.0f

    .line 837
    iget-object v8, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x42180000    # 38.0f

    const/high16 v5, 0x42180000    # 38.0f

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v7, 0x42480000    # 50.0f

    .line 838
    iget-object v8, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v5, 0x42300000    # 44.0f

    const/high16 v6, 0x42180000    # 38.0f

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 839
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v9

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v10

    sget-object v11, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v5, "\u8f66\u51b5\u8bca\u65ad"

    const/high16 v6, 0x42580000    # 54.0f

    const/high16 v8, 0x41a80000    # 21.0f

    invoke-static/range {v3 .. v11}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v6, 0x42300000    # 44.0f

    const/high16 v7, 0x41900000    # 18.0f

    const/high16 v5, 0x43c20000    # 388.0f

    move-object v3, p0

    move-object/from16 v4, p1

    move v8, v12

    .line 840
    invoke-direct/range {v3 .. v8}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    .line 841
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 842
    const-string v2, "\u8f66\u51b5\u8ba2\u9605"

    const-string v3, "\u6709\u6548\u5b57\u6bb5"

    const-string v4, "UiPlus \u5bbf\u4e3b"

    const-string v5, "\u53ea\u8bfb\u6388\u6743"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 843
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/vino/car3dwall/Readings;->count()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "0 / "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    filled-new-array {v4, v4, v4, v3}, [Ljava/lang/String;

    move-result-object v13

    .line 844
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v3, 0x43d30000    # 422.0f

    const v4, 0x43a88000    # 337.0f

    const/high16 v6, 0x41b00000    # 22.0f

    const/high16 v7, 0x42a60000    # 83.0f

    invoke-direct {v5, v6, v7, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 845
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v7

    const/4 v8, 0x0

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v3, p1

    invoke-static/range {v3 .. v8}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    const/4 v3, 0x0

    move v14, v3

    :goto_0
    const/4 v3, 0x4

    if-ge v14, v3, :cond_1

    int-to-float v3, v14

    const/high16 v4, 0x42780000    # 62.0f

    mul-float/2addr v3, v4

    const/high16 v4, 0x42f40000    # 122.0f

    add-float v7, v3, v4

    .line 848
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v5, v2, v14

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v9

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v10

    sget-object v11, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x42200000    # 40.0f

    const/high16 v8, 0x41800000    # 16.0f

    move-object/from16 v3, p1

    invoke-static/range {v3 .. v11}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 849
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v5, v13, v14

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v9

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v10

    sget-object v11, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x43c90000    # 402.0f

    invoke-static/range {v3 .. v11}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/4 v3, 0x3

    if-ge v14, v3, :cond_0

    .line 850
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41c00000    # 24.0f

    add-float/2addr v7, v3

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v8

    const/high16 v5, 0x42200000    # 40.0f

    const/high16 v6, 0x43c90000    # 402.0f

    move-object/from16 v3, p1

    invoke-static/range {v3 .. v8}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    :cond_0
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 852
    :cond_1
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 858
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v10

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v11

    const/high16 v5, 0x41c00000    # 24.0f

    const/high16 v6, 0x43c50000    # 394.0f

    const/high16 v7, 0x433a0000    # 186.0f

    const/high16 v8, 0x425c0000    # 55.0f

    const-string v9, "\u91cd\u65b0\u68c0\u6d4b"

    move-object v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v12}, Lcom/vino/car3dwall/Hud;->drawSecondaryRect(Landroid/graphics/Canvas;FFFFLjava/lang/String;IIZ)V

    move v8, v12

    .line 859
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v0, 0x43d20000    # 420.0f

    const v1, 0x43e08000    # 449.0f

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x43c50000    # 394.0f

    invoke-direct {v5, v2, v3, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const-string v6, "\u4e0a\u4f20\u65e5\u5fd7"

    const/4 v7, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 861
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawDock(Landroid/graphics/Canvas;FZ)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 289
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    .line 290
    invoke-static {v1, v2}, Lcom/vino/car3dwall/HudLayout;->dock(FI)Landroid/graphics/RectF;

    move-result-object v5

    .line 291
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz p3, :cond_0

    const v3, -0x26eee7da

    goto :goto_0

    :cond_0
    const v3, -0x19000001

    :goto_0
    move v7, v3

    .line 292
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v8

    const/high16 v6, 0x41e00000    # 28.0f

    move-object/from16 v3, p1

    .line 291
    invoke-static/range {v3 .. v8}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    .line 294
    invoke-static {v1, v2, v3}, Lcom/vino/car3dwall/HudLayout;->dockItem(FII)Landroid/graphics/RectF;

    move-result-object v4

    .line 295
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget v11, v5, v3

    .line 296
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    iget v5, v4, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x41b80000    # 23.0f

    add-float v13, v5, v6

    const/high16 v14, 0x41a80000    # 21.0f

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v15

    move-object/from16 v9, p1

    invoke-static/range {v9 .. v15}, Lcom/vino/car3dwall/UiTheme;->dockIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFFI)V

    .line 297
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v5, Lcom/vino/car3dwall/Desk;->DOCK_NAMES:[Ljava/lang/String;

    aget-object v11, v5, v11

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41500000    # 13.0f

    sub-float v13, v4, v5

    .line 298
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v15

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v16

    const/high16 v14, 0x41480000    # 12.5f

    .line 297
    invoke-static/range {v9 .. v16}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private drawHome(Landroid/graphics/Canvas;F)V
    .locals 11

    .line 237
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v9, v0, Lcom/vino/car3dwall/Desk;->night:Z

    .line 238
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showDate:Z

    if-eqz v0, :cond_3

    .line 239
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    .line 240
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v0, :cond_1

    .line 241
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/16 v1, 0xb

    .line 242
    invoke-virtual {v10, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v10, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 241
    const-string v2, "%02d:%02d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 243
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->light()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x42200000    # 40.0f

    const/high16 v4, 0x42e00000    # 112.0f

    const/high16 v5, 0x429c0000    # 78.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 245
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showDate:Z

    if-eqz v0, :cond_3

    .line 246
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const/4 v1, 0x2

    invoke-virtual {v10, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    .line 247
    invoke-virtual {v10, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x7

    invoke-virtual {v10, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/vino/car3dwall/Hud;->weekDay(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 246
    const-string v2, "%d\u6708%d\u65e5 \u00b7 %s"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 248
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v0, :cond_2

    const/high16 v0, 0x43160000    # 150.0f

    goto :goto_0

    :cond_2
    const/high16 v0, 0x42ac0000    # 86.0f

    :goto_0
    move v4, v0

    .line 249
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v5, 0x41a00000    # 20.0f

    move-object v0, p1

    .line 248
    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 252
    :cond_3
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showStatus:Z

    if-eqz v1, :cond_4

    .line 253
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawStatusCard(Landroid/graphics/Canvas;FZ)V

    .line 255
    :cond_4
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showDock:Z

    if-eqz v1, :cond_5

    .line 256
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawDock(Landroid/graphics/Canvas;FZ)V

    .line 257
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 258
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v2

    const/16 v3, 0xcc

    invoke-direct {p0, v2, v3}, Lcom/vino/car3dwall/Hud;->blendAlpha(II)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 257
    const-string v2, "\u62d6\u52a8\u8f66\u8f86\u65cb\u8f6c \u00b7 \u8f7b\u89e6\u65f6\u949f\u6216 Dock \u6253\u5f00\u8bbe\u7f6e"

    const/high16 v3, 0x41e00000    # 28.0f

    const v4, 0x442c8000    # 690.0f

    const/high16 v5, 0x41600000    # 14.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void

    .line 260
    :cond_5
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->fallbackSettings(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 261
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->card(Z)I

    move-result v4

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v3, 0x41900000    # 18.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 262
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v6

    const/4 v2, 0x3

    invoke-static/range {v0 .. v6}, Lcom/vino/car3dwall/UiTheme;->dockIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFFI)V

    return-void
.end method

.method private drawLookTab(Landroid/graphics/Canvas;FZ)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v10, p3

    .line 455
    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v11

    .line 456
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->paintName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u8f66\u6f06 \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41900000    # 18.0f

    add-float/2addr v5, v1

    .line 457
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41880000    # 17.0f

    move-object/from16 v1, p1

    .line 456
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 458
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v1, v1

    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v2

    add-int v8, v1, v2

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v8, :cond_8

    move/from16 v13, p2

    .line 460
    invoke-static {v13, v12}, Lcom/vino/car3dwall/HudLayout;->swatchCell(FI)Landroid/graphics/RectF;

    move-result-object v1

    .line 461
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v2

    const/4 v3, 0x1

    if-ne v12, v2, :cond_0

    move v2, v3

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 462
    :goto_1
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->finish:I

    if-ne v4, v12, :cond_1

    move v7, v3

    goto :goto_2

    :cond_1
    const/4 v7, 0x0

    .line 463
    :goto_2
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    .line 464
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    if-eqz v2, :cond_2

    .line 465
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-nez v1, :cond_2

    .line 466
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v1, 0x41a00000    # 20.0f

    sub-float v4, v14, v1

    sub-float v5, v15, v1

    add-float v6, v14, v1

    add-float/2addr v1, v15

    invoke-direct {v3, v4, v5, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 467
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    .line 466
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 468
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 469
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 470
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 471
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/high16 v7, 0x41000000    # 8.0f

    sub-float v2, v14, v7

    add-float v4, v14, v7

    .line 472
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v5, v15

    move-object/from16 v1, p1

    move v3, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v3, v15, v7

    add-float v5, v15, v7

    .line 473
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v4, v14

    move v2, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_7

    .line 475
    :cond_2
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    if-eqz v2, :cond_3

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    goto :goto_3

    :cond_3
    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    aget-object v1, v1, v12

    :goto_3
    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    move/from16 v16, v1

    if-eqz v7, :cond_4

    .line 477
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v1, 0x41c00000    # 24.0f

    sub-float v4, v14, v1

    sub-float v5, v15, v1

    add-float v6, v14, v1

    add-float/2addr v1, v15

    invoke-direct {v3, v4, v5, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 478
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    const/high16 v4, 0x41c00000    # 24.0f

    move-object/from16 v1, p1

    .line 477
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    goto :goto_4

    :cond_4
    move-object/from16 v1, p1

    .line 480
    :goto_4
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 481
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    or-int v3, v16, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 482
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v1, v14, v15, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 483
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v4, v3

    new-instance v3, Landroid/graphics/RectF;

    sub-float v5, v14, v4

    sub-float v6, v15, v4

    move/from16 v17, v4

    add-float v4, v14, v17

    add-float v9, v15, v17

    invoke-direct {v3, v5, v6, v4, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz v10, :cond_5

    const v4, 0x33ffffff

    goto :goto_5

    :cond_5
    const/high16 v4, 0x22000000

    :goto_5
    move v5, v4

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v4, 0x41980000    # 19.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    if-eqz v7, :cond_7

    .line 486
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->luminance(I)F

    move-result v1

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_6

    const v1, -0xf2e5d8

    goto :goto_6

    :cond_6
    const/4 v1, -0x1

    :goto_6
    move v6, v1

    const v7, 0x400ccccd    # 2.2f

    const/high16 v5, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    move v3, v14

    move v4, v15

    invoke-static/range {v1 .. v7}, Lcom/vino/car3dwall/UiTheme;->check(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFIF)V

    goto :goto_7

    :cond_7
    move-object/from16 v1, p1

    :goto_7
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_0

    :cond_8
    move-object/from16 v1, p1

    move/from16 v13, p2

    .line 490
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 491
    invoke-static {v13}, Lcom/vino/car3dwall/HudLayout;->customPaintButton(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 492
    const-string v3, "\u81ea\u5b9a\u4e49\u8f66\u6f06"

    invoke-direct {v0, v1, v2, v3, v10}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    goto :goto_8

    .line 494
    :cond_9
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget v3, v11, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x43520000    # 210.0f

    add-float/2addr v5, v3

    .line 495
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    .line 494
    const-string v3, "\u5f53\u524d\u8f66\u578b\u4f7f\u7528\u539f\u5382\u56fa\u5b9a\u8272"

    const/high16 v6, 0x41680000    # 14.5f

    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 497
    :goto_8
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v4, v11, Landroid/graphics/RectF;->right:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x437e0000    # 254.0f

    add-float/2addr v5, v1

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v6

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 498
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    if-eqz v1, :cond_b

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_9

    :cond_a
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    goto :goto_a

    :cond_b
    :goto_9
    const-string v1, "\u672a\u8bbe\u7f6e (DiLink)"

    .line 499
    :goto_a
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u8f66\u724c \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x438c0000    # 280.0f

    add-float/2addr v5, v1

    .line 500
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41880000    # 17.0f

    move-object/from16 v1, p1

    .line 499
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 501
    invoke-static {v13}, Lcom/vino/car3dwall/HudLayout;->plateEditButton(F)Landroid/graphics/RectF;

    move-result-object v2

    const-string v3, "\u66f4\u6362\u8f66\u724c"

    invoke-direct {v0, v1, v2, v3, v10}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 502
    invoke-static {v13}, Lcom/vino/car3dwall/HudLayout;->plateClearButton(F)Landroid/graphics/RectF;

    move-result-object v2

    const-string v3, "\u6e05\u9664\u8f66\u724c"

    invoke-direct {v0, v1, v2, v3, v10}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 503
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v4, v11, Landroid/graphics/RectF;->right:F

    iget v5, v11, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x43b30000    # 358.0f

    add-float/2addr v5, v6

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 504
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x43c20000    # 388.0f

    add-float v5, v1, v3

    .line 505
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 504
    const-string v3, "\u8f66\u578b \u00b7 "

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 506
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v3, v3, Lcom/vino/car3dwall/Desk;->theme:I

    aget-object v1, v1, v3

    sget-object v3, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->mode:I

    aget-object v3, v3, v4

    .line 507
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v4, v4, Lcom/vino/car3dwall/Desk;->hd:Z

    if-eqz v4, :cond_c

    const-string v4, "\u9ad8\u6e05"

    goto :goto_b

    :cond_c
    const-string v4, "\u5e73\u8861"

    :goto_b
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u5f53\u524d\u65b9\u6848 \u00b7 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x43d10000    # 418.0f

    add-float/2addr v5, v1

    .line 508
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    .line 506
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 509
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x43e00000    # 448.0f

    add-float v5, v1, v3

    .line 510
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 509
    const-string v3, "\u8f7b\u89e6\u8f66\u8eab\u53ef\u65cb\u8f6c\uff0c\u8fdb\u5165\u8f6e\u80ce\u89c6\u89d2\u53ef\u67e5\u770b\u80ce\u538b\u3002"

    const/high16 v6, 0x41600000    # 14.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawMaterialEditor(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Paints$Editor;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v10, p2

    .line 923
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v11, v1, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    const/4 v9, 0x0

    move v12, v9

    .line 924
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    array-length v1, v1

    if-ge v12, v1, :cond_2

    .line 925
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    aget-object v7, v1, v12

    .line 926
    invoke-virtual {v11, v7}, Lcom/vino/car3dwall/PaintMaterial;->matches(Lcom/vino/car3dwall/PaintMaterial$Preset;)Z

    move-result v8

    .line 927
    invoke-static {v12}, Lcom/vino/car3dwall/Paints$Editor;->presetCenter(I)F

    move-result v13

    .line 928
    invoke-static {}, Lcom/vino/car3dwall/Paints$Editor;->presetWidth()F

    move-result v1

    .line 929
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    sub-float v2, v13, v1

    const/high16 v4, 0x40000000    # 2.0f

    add-float/2addr v2, v4

    add-float/2addr v1, v13

    sub-float/2addr v1, v4

    const/high16 v4, 0x433a0000    # 186.0f

    const/high16 v5, 0x430c0000    # 140.0f

    invoke-direct {v3, v2, v5, v1, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 930
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_0

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v1

    goto :goto_1

    :cond_0
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v1

    :goto_1
    move v5, v1

    const/4 v6, 0x0

    const/high16 v4, 0x41500000    # 13.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 931
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v7, Lcom/vino/car3dwall/PaintMaterial$Preset;->name:Ljava/lang/String;

    if-eqz v8, :cond_1

    .line 932
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v1

    goto :goto_2

    :cond_1
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v1

    :goto_2
    move v7, v1

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v5, 0x43230000    # 163.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    move v4, v13

    .line 931
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_2
    move v12, v9

    .line 934
    :goto_3
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    array-length v1, v1

    if-ge v12, v1, :cond_5

    .line 935
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    aget-object v13, v1, v12

    .line 936
    invoke-static {v12}, Lcom/vino/car3dwall/Paints$Editor;->sliderY(I)I

    move-result v1

    .line 937
    invoke-virtual {v11, v13}, Lcom/vino/car3dwall/PaintMaterial;->value(Lcom/vino/car3dwall/PaintMaterial$Control;)I

    move-result v14

    .line 938
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v13, Lcom/vino/car3dwall/PaintMaterial$Control;->label:Ljava/lang/String;

    int-to-float v15, v1

    const/high16 v1, 0x41f00000    # 30.0f

    sub-float v5, v15, v1

    .line 939
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    .line 938
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/16 v1, 0x64

    if-ne v14, v1, :cond_3

    .line 940
    const-string v1, "1.00"

    goto :goto_4

    :cond_3
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "0.%02d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    move-object v3, v1

    .line 941
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 942
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x43d00000    # 416.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    .line 941
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 943
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v13, Lcom/vino/car3dwall/PaintMaterial$Control;->low:Ljava/lang/String;

    const/high16 v1, 0x40800000    # 4.0f

    add-float v5, v15, v1

    .line 944
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v6, 0x41600000    # 14.0f

    move-object/from16 v1, p1

    .line 943
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 945
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v13, Lcom/vino/car3dwall/PaintMaterial$Control;->high:Ljava/lang/String;

    .line 946
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x43d00000    # 416.0f

    .line 945
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 947
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v1, 0x40400000    # 3.0f

    sub-float v7, v15, v1

    add-float v8, v15, v1

    const/high16 v9, 0x42a80000    # 84.0f

    const/high16 v1, 0x43b40000    # 360.0f

    invoke-direct {v3, v9, v7, v1, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x40400000    # 3.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 948
    invoke-virtual {v11, v13}, Lcom/vino/car3dwall/PaintMaterial;->fraction(Lcom/vino/car3dwall/PaintMaterial$Control;)F

    move-result v1

    const/high16 v2, 0x438a0000    # 276.0f

    mul-float/2addr v1, v2

    add-float v13, v1, v9

    cmpl-float v1, v13, v9

    if-lez v1, :cond_4

    .line 951
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v9, v7, v13, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x40400000    # 3.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    goto :goto_5

    :cond_4
    move-object/from16 v1, p1

    .line 953
    :goto_5
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 954
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41300000    # 11.0f

    .line 955
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v15, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 956
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 957
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v15, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_3

    :cond_5
    move-object/from16 v1, p1

    .line 959
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v4, 0x43700000    # 240.0f

    const/high16 v9, 0x43d50000    # 426.0f

    const v11, 0x43ed8000    # 475.0f

    invoke-direct {v3, v2, v9, v4, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 960
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget-boolean v4, v10, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v4, :cond_6

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    goto :goto_6

    :cond_6
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    :goto_6
    move v5, v4

    const/4 v6, 0x0

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 961
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-boolean v1, v10, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v1, :cond_7

    const-string v1, "\u677e\u5f00\u6062\u590d\u8349\u7a3f"

    goto :goto_7

    :cond_7
    const-string v1, "\u6309\u4f4f\u5bf9\u6bd4\u9ed8\u8ba4\u6750\u8d28"

    :goto_7
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    .line 962
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget-boolean v3, v10, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v3, :cond_8

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v3

    goto :goto_8

    :cond_8
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v3

    :goto_8
    move v7, v3

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v6, 0x41700000    # 15.0f

    move-object v3, v1

    move-object/from16 v1, p1

    .line 961
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 963
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v1, 0x437a0000    # 250.0f

    const/high16 v2, 0x43d00000    # 416.0f

    invoke-direct {v3, v1, v9, v2, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 964
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 965
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 966
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    .line 965
    const-string v3, "\u91cd\u7f6e\u6750\u8d28"

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private drawNoticeLayer(Landroid/graphics/Canvas;II)V
    .locals 11

    .line 600
    iget-boolean v4, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {p2, p3, v4}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v4

    .line 601
    iget-boolean v5, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {p2, p3, v5}, Lcom/vino/car3dwall/Desk;->noticeTop(IIZ)F

    move-result v3

    .line 602
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v2, p2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    const/high16 v5, 0x43940000    # 296.0f

    mul-float/2addr v5, v4

    sub-float/2addr v2, v5

    .line 603
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 604
    invoke-virtual {p1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 605
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v10, v2, Lcom/vino/car3dwall/Desk;->night:Z

    .line 606
    new-instance v3, Landroid/graphics/RectF;

    const v2, 0x4413c000    # 591.0f

    const v4, 0x43a38000    # 327.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v5, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 607
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v5

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v6

    const/high16 v4, 0x41e00000    # 28.0f

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 608
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v3, "\u514d\u8d23\u58f0\u660e"

    const/high16 v4, 0x42080000    # 34.0f

    const/high16 v5, 0x42400000    # 48.0f

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 609
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 610
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->warn(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 609
    const-string v3, "\u4ec5\u9650\u505c\u8f66\u65f6\u4f7f\u7528\uff0c\u9a7e\u9a76\u8fc7\u7a0b\u4e2d\u8bf7\u52ff\u4f7f\u7528"

    const/high16 v5, 0x42ac0000    # 86.0f

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 611
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 612
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 611
    const-string v3, "\u4ec5\u4f9b\u4e2a\u4eba\u4f53\u9a8c\uff0c\u8bf7\u52ff\u5546\u7528\u3002\u8f66\u51b5\u8bf7\u4ee5\u4eea\u8868\u4e3a\u51c6\u3002"

    const/high16 v5, 0x42f80000    # 124.0f

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 613
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 614
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 613
    const-string v3, "\u82e5\u51fa\u73b0\u95ee\u9898\uff0c\u8bf7\u505c\u7528\u672c\u8f6f\u4ef6\u3002"

    const/high16 v5, 0x43180000    # 152.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 615
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 616
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 615
    const-string v3, "\u8f66\u8f86\u6a21\u578b\u6765\u6e90\u516c\u5f00\u7f51\u7edc\uff0c\u5982\u6709\u4fb5\u6743\uff0c\u8bf7\u8054\u7cfb\u5220\u9664"

    const/high16 v5, 0x43340000    # 180.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 617
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x43480000    # 200.0f

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v6

    const/high16 v3, 0x42080000    # 34.0f

    const v4, 0x440b8000    # 558.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 618
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 619
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 618
    const-string v3, "\u4ec5\u8bfb\u53d6\u5df2\u6388\u6743\u8f66\u51b5\uff0c\u4e0d\u63a7\u5236\u8f66\u8f86\u3002"

    const/high16 v4, 0x42080000    # 34.0f

    const/high16 v5, 0x43600000    # 224.0f

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 620
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 621
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 620
    const-string v3, "\u540c\u610f\u540e\u5c06\u8054\u7f51\u83b7\u53d6\u516c\u544a\u5e76\u4e0a\u62a5\u90e8\u5206\u4f7f\u7528\u65e5\u5fd7\uff0c\u8bca\u65ad\u65e5\u5fd7\u9700\u53e6\u884c\u786e\u8ba4\u3002"

    const/high16 v5, 0x43760000    # 246.0f

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 622
    sget-object v2, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    const-string v3, "\u6211\u540c\u610f"

    const/4 v4, 0x1

    move-object v0, p0

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 623
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawPaintCard(Landroid/graphics/Canvas;F)V
    .locals 12

    const/high16 v2, 0x440c0000    # 560.0f

    .line 885
    invoke-static {p2, v2}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v3

    .line 886
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 887
    iget v4, v3, Landroid/graphics/RectF;->left:F

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 888
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v10, v3, Lcom/vino/car3dwall/Desk;->night:Z

    .line 889
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v11, v3, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 890
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v4, v3

    new-instance v3, Landroid/graphics/RectF;

    const/4 v5, 0x0

    const/high16 v6, 0x43de0000    # 444.0f

    invoke-direct {v3, v5, v5, v6, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 891
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v5

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v6

    move-object v2, v4

    const/high16 v4, 0x41d00000    # 26.0f

    move-object v1, p1

    .line 890
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 892
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v3, "\u81ea\u5b9a\u4e49\u8f66\u6f06"

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v5, 0x42400000    # 48.0f

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v2, 0x43c20000    # 388.0f

    move-object v0, p0

    move v5, v10

    .line 893
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    move v9, v5

    .line 894
    new-instance v2, Landroid/graphics/RectF;

    const v0, 0x43b08000    # 353.0f

    const/high16 v1, 0x42840000    # 66.0f

    const/high16 v3, 0x43450000    # 197.0f

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 895
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41600000    # 14.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 896
    new-instance v2, Landroid/graphics/RectF;

    iget-boolean v0, v11, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    const v1, 0x43898000    # 275.0f

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/high16 v0, 0x43480000    # 200.0f

    :goto_0
    iget-boolean v3, v11, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    if-eqz v3, :cond_1

    const/high16 v1, 0x43af0000    # 350.0f

    :cond_1
    const/high16 v3, 0x427c0000    # 63.0f

    const/high16 v4, 0x41c80000    # 25.0f

    invoke-direct {v2, v0, v4, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 897
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41400000    # 12.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 898
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 899
    iget-boolean v0, v11, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    if-eqz v0, :cond_2

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    :goto_1
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 898
    const-string v2, "\u767d\u5929"

    const/high16 v3, 0x436d0000    # 237.0f

    const/high16 v4, 0x42340000    # 45.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 900
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 901
    iget-boolean v0, v11, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    if-eqz v0, :cond_3

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_2

    :cond_3
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    :goto_2
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 900
    const-string v2, "\u591c\u95f4"

    const v3, 0x439c8000    # 313.0f

    const/high16 v4, 0x42340000    # 45.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 902
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v0, 0x43d00000    # 416.0f

    const/high16 v1, 0x42fc0000    # 126.0f

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v4, 0x429c0000    # 78.0f

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 903
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 904
    iget-boolean v0, v11, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    const/high16 v1, 0x42f60000    # 123.0f

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x42a20000    # 81.0f

    if-eqz v0, :cond_4

    new-instance v0, Landroid/graphics/RectF;

    const v4, 0x43ce8000    # 413.0f

    invoke-direct {v0, v2, v3, v4, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_3

    :cond_4
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v4, 0x41f80000    # 31.0f

    invoke-direct {v0, v4, v3, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_3
    move-object v2, v0

    .line 905
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41400000    # 12.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 906
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 907
    iget-boolean v0, v11, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_5

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    goto :goto_4

    :cond_5
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    :goto_4
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 906
    const-string v2, "\u989c\u8272"

    const/high16 v3, 0x42fc0000    # 126.0f

    const/high16 v4, 0x42ce0000    # 103.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 908
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 909
    iget-boolean v0, v11, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_6

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_5

    :cond_6
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    :goto_5
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 908
    const-string v2, "\u6750\u8d28"

    const/high16 v3, 0x439f0000    # 318.0f

    const/high16 v4, 0x42ce0000    # 103.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 910
    iget-boolean v1, v11, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v1, :cond_7

    .line 911
    invoke-direct {p0, p1, v11, v9}, Lcom/vino/car3dwall/Hud;->drawMaterialEditor(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Paints$Editor;Z)V

    goto :goto_6

    .line 913
    :cond_7
    invoke-direct {p0, p1, v11, v9}, Lcom/vino/car3dwall/Hud;->drawColorEditor(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Paints$Editor;Z)V

    .line 915
    :goto_6
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 916
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 917
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 916
    const-string v2, "\u53d6\u6d88"

    const/high16 v5, 0x41840000    # 16.5f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 918
    sget-object v2, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    const-string v3, "\u4fdd\u5b58\u8f66\u6f06"

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 919
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawPlateCard(Landroid/graphics/Canvas;F)V
    .locals 14

    const/high16 v1, 0x440c0000    # 560.0f

    move/from16 v2, p2

    .line 1017
    invoke-static {v2, v1}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v2

    .line 1018
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1019
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1020
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->night:Z

    .line 1021
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/RectF;

    const/4 v3, 0x0

    const/high16 v7, 0x43de0000    # 444.0f

    invoke-direct {v6, v3, v3, v7, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1022
    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v8

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v9

    const/high16 v7, 0x41d00000    # 26.0f

    move-object v4, p1

    .line 1021
    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1023
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v10

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v11

    sget-object v12, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v6, "\u7f16\u8f91\u8f66\u724c"

    const/high16 v7, 0x41e00000    # 28.0f

    const/high16 v8, 0x42400000    # 48.0f

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-static/range {v4 .. v12}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x41900000    # 18.0f

    move v5, v2

    const/high16 v2, 0x43c20000    # 388.0f

    move-object v0, p0

    move-object v1, p1

    .line 1024
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    move v1, v5

    .line 1025
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, "        "

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    :goto_0
    const/4 v3, 0x0

    move v12, v3

    :goto_1
    const/16 v4, 0x8

    const/4 v13, 0x1

    if-ge v12, v4, :cond_5

    .line 1027
    new-instance v6, Landroid/graphics/RectF;

    int-to-float v4, v12

    const/high16 v5, 0x42440000    # 49.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x41d80000    # 27.0f

    add-float/2addr v5, v4

    const/high16 v7, 0x42900000    # 72.0f

    add-float/2addr v4, v7

    const/high16 v7, 0x43170000    # 151.0f

    const/high16 v8, 0x42c60000    # 99.0f

    invoke-direct {v6, v5, v8, v4, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1028
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->cursor:I

    if-ne v12, v4, :cond_1

    goto :goto_2

    :cond_1
    move v13, v3

    .line 1029
    :goto_2
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz v13, :cond_2

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    goto :goto_3

    :cond_2
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    :goto_3
    move v8, v4

    const/4 v9, 0x0

    const/high16 v7, 0x41200000    # 10.0f

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1030
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v12, v4, :cond_4

    .line 1031
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v4, v12, 0x1

    invoke-virtual {v2, v12, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    if-eqz v13, :cond_3

    .line 1032
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v6

    goto :goto_4

    :cond_3
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    :goto_4
    move v10, v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v11

    const/high16 v9, 0x41b00000    # 22.0f

    move-object v6, v4

    move-object v4, p1

    .line 1031
    invoke-static/range {v4 .. v11}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    :cond_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 1035
    :cond_5
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Desk;->keys()Ljava/lang/String;

    move-result-object v2

    move v10, v3

    .line 1036
    :goto_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v10, v4, :cond_7

    .line 1037
    rem-int/lit8 v4, v10, 0x7

    .line 1038
    div-int/lit8 v5, v10, 0x7

    int-to-float v4, v4

    const/high16 v6, 0x42640000    # 57.0f

    mul-float/2addr v4, v6

    const/high16 v6, 0x41c00000    # 24.0f

    add-float/2addr v4, v6

    int-to-float v5, v5

    const/high16 v6, 0x42580000    # 54.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x43390000    # 185.0f

    add-float/2addr v5, v6

    const/high16 v6, 0x423c0000    # 47.0f

    add-float/2addr v6, v5

    const/high16 v7, 0x43eb0000    # 470.0f

    cmpl-float v7, v6, v7

    if-lez v7, :cond_6

    goto :goto_6

    .line 1042
    :cond_6
    new-instance v7, Landroid/graphics/RectF;

    const/high16 v8, 0x424c0000    # 51.0f

    add-float/2addr v8, v4

    invoke-direct {v7, v4, v5, v8, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1043
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->card(Z)I

    move-result v8

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v9

    move-object v6, v7

    const/high16 v7, 0x41200000    # 10.0f

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1044
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v12, v10, 0x1

    invoke-virtual {v2, v10, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    .line 1045
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v10

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v11

    const/high16 v9, 0x41980000    # 19.0f

    move-object v6, v4

    move-object v4, p1

    .line 1044
    invoke-static/range {v4 .. v11}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    move v10, v12

    goto :goto_5

    .line 1047
    :cond_7
    :goto_6
    sget-object v6, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    .line 1048
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v8

    const/4 v9, 0x0

    const/high16 v7, 0x41800000    # 16.0f

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1049
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    .line 1050
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v10

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v11

    .line 1049
    const-string v6, "\u53d6\u6d88"

    const/high16 v9, 0x41880000    # 17.0f

    invoke-static/range {v4 .. v11}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1051
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    const/16 v4, 0x20

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v4, -0x1

    if-ne v2, v4, :cond_8

    move v4, v13

    goto :goto_7

    :cond_8
    move v4, v3

    .line 1052
    :goto_7
    sget-object v2, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    const-string v3, "\u5b8c\u6210"

    move-object v0, p0

    move v5, v1

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 1053
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V
    .locals 14

    .line 590
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz p4, :cond_0

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v0

    :goto_0
    move v4, v0

    const/4 v5, 0x0

    const/high16 v3, 0x41880000    # 17.0f

    move-object v0, p1

    move-object/from16 v2, p2

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 591
    iget-object v7, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    if-eqz p4, :cond_1

    .line 592
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    :goto_1
    move v12, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v13

    const/high16 v11, 0x41880000    # 17.0f

    move-object v6, p1

    move-object/from16 v8, p3

    .line 591
    invoke-static/range {v6 .. v13}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private drawReportCard(Landroid/graphics/Canvas;F)V
    .locals 14

    move-object v0, p1

    const/high16 v6, 0x43ee0000    # 476.0f

    move/from16 v1, p2

    .line 704
    invoke-static {v1, v6}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v1

    .line 705
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 706
    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 707
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 708
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RectF;

    const/4 v3, 0x0

    const/high16 v4, 0x43de0000    # 444.0f

    invoke-direct {v2, v3, v3, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 709
    invoke-static {v7}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v4

    invoke-static {v7}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v3, 0x41d00000    # 26.0f

    .line 708
    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v2, 0x43c20000    # 388.0f

    move-object v0, p0

    move-object v1, p1

    move v5, v7

    .line 710
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    move-object v0, v1

    move v8, v5

    .line 711
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v9, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    .line 712
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v1, :cond_0

    iget-object v1, v9, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {v1}, Lcom/vino/car3dwall/Reports;->awaitingUpload(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 713
    invoke-direct {p0, p1, v9, v8, v6}, Lcom/vino/car3dwall/Hud;->drawUploadPage(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Reports;ZF)V

    .line 714
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 721
    :cond_0
    iget-object v1, v9, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {v1}, Lcom/vino/car3dwall/Desk;->splitReport(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result v10

    .line 722
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    xor-int/lit8 v1, v1, 0x1

    .line 723
    sget-object v2, Lcom/vino/car3dwall/Hud$1;->$SwitchMap$com$vino$car3dwall$Reports$Page:[I

    iget-object v3, v9, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-virtual {v3}, Lcom/vino/car3dwall/Reports$Page;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const-string v3, "\u91cd\u8bd5"

    const-string v4, "\u77e5\u9053\u4e86"

    const-string v5, ""

    const-string v6, "\u8fd4\u56de"

    packed-switch v2, :pswitch_data_0

    .line 767
    const-string v2, "\u8bf7\u7a0d\u5019"

    goto/16 :goto_4

    .line 764
    :pswitch_0
    const-string v2, "\u6b63\u5728\u4e0a\u4f20\u2026"

    goto/16 :goto_4

    .line 760
    :pswitch_1
    const-string v2, "\u6b63\u5728\u6574\u7406\u65e5\u5fd7\u2026"

    goto/16 :goto_4

    .line 753
    :pswitch_2
    iget-object v5, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    .line 756
    const-string v2, "\u4e0a\u4f20\u6210\u529f"

    const-string v1, "\u8bca\u65ad\u7f16\u53f7"

    const/4 v3, 0x0

    move-object v12, v1

    move v1, v3

    goto :goto_3

    .line 747
    :pswitch_3
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u65e0\u6cd5\u6253\u5f00\u4e0b\u8f7d\u9875\u9762"

    goto :goto_0

    :cond_1
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    :goto_0
    move-object v11, v4

    goto :goto_2

    .line 743
    :pswitch_4
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "\u4e0a\u4f20\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    goto :goto_1

    :cond_2
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    goto :goto_1

    .line 739
    :pswitch_5
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "\u6682\u65f6\u65e0\u6cd5\u68c0\u67e5\u66f4\u65b0"

    goto :goto_1

    :cond_3
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    :goto_1
    move-object v11, v3

    :goto_2
    move-object v12, v5

    move-object v13, v12

    goto :goto_6

    .line 735
    :pswitch_6
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u53ef\u7528\u7248\u672c  v"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 737
    const-string v3, "\u53d1\u73b0\u65b0\u7248\u672c"

    const-string v4, "\u524d\u5f80\u4e0b\u8f7d"

    move-object v12, v2

    move-object v2, v3

    :goto_3
    move-object v11, v4

    move-object v13, v5

    goto :goto_6

    .line 730
    :pswitch_7
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5c0f\u8fea\u684c\u9762  "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 732
    const-string v3, "\u5df2\u662f\u6700\u65b0\u7248\u672c"

    move-object v12, v2

    move-object v2, v3

    move-object v13, v5

    goto :goto_5

    .line 727
    :pswitch_8
    const-string v2, "\u6b63\u5728\u68c0\u67e5\u66f4\u65b0\u2026"

    :goto_4
    move-object v12, v5

    move-object v13, v12

    :goto_5
    move-object v11, v6

    :goto_6
    if-eqz v1, :cond_5

    .line 771
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x42d80000    # 108.0f

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 772
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 773
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x43140000    # 148.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p1

    move-object v2, v12

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 775
    :cond_4
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    const-string v2, "\u5f53\u524d\u7248\u672c  v0.1.6"

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x43380000    # 184.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 776
    new-instance v2, Landroid/graphics/RectF;

    const v0, 0x43bd8000    # 379.0f

    const v1, 0x43818000    # 259.0f

    const/high16 v3, 0x42820000    # 65.0f

    const/high16 v4, 0x43550000    # 213.0f

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 777
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v3, 0x41600000    # 14.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 778
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 779
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 778
    const-string v2, "\u9879\u76ee\u4e3b\u9875\uff1abyd-mycar"

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 780
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x438a0000    # 276.0f

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v5

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v3, 0x43d00000    # 416.0f

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 781
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 782
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    .line 781
    const-string v2, "\u8f66\u8f86\u6a21\u578b\u6765\u6e90\u516c\u5f00\u7f51\u7edc\uff0c\u5982\u6709\u4fb5\u6743\uff0c\u8bf7\u8054\u7cfb\u5220\u9664\u3002"

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x439f0000    # 318.0f

    const/high16 v5, 0x41680000    # 14.5f

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    goto/16 :goto_9

    .line 784
    :cond_5
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x43240000    # 164.0f

    const/high16 v5, 0x41c00000    # 24.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 785
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 786
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x43580000    # 216.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object v0, p1

    move-object v2, v12

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 788
    :cond_6
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 789
    iget-object v0, v9, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports$Page;->name()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SENT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/high16 v0, 0x41d00000    # 26.0f

    goto :goto_7

    :cond_7
    const/high16 v0, 0x41880000    # 17.0f

    :goto_7
    move v5, v0

    .line 790
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 791
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v6

    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Reports$Page;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v1

    goto :goto_8

    :cond_8
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v1

    :goto_8
    move-object v7, v1

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x43860000    # 268.0f

    move-object v1, v0

    move-object v2, v13

    move-object v0, p1

    .line 790
    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    :cond_9
    :goto_9
    if-eqz v10, :cond_a

    .line 795
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 796
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sget-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 797
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 796
    const-string v2, "\u53d6\u6d88"

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 798
    sget-object v2, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    move v5, v8

    move-object v3, v11

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    goto :goto_a

    :cond_a
    move v5, v8

    move-object v3, v11

    .line 800
    sget-object v2, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 802
    :goto_a
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private drawSceneTab(Landroid/graphics/Canvas;FZ)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v10, p2

    move/from16 v11, p3

    .line 383
    invoke-static {v10}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v12

    .line 384
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v12, Landroid/graphics/RectF;->left:F

    iget v1, v12, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41600000    # 14.0f

    add-float v5, v1, v3

    .line 385
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 384
    const-string v3, "\u52a8\u6001\u58c1\u7eb8"

    const/high16 v6, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/4 v13, 0x0

    move v9, v13

    .line 386
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v14, 0x1

    if-ge v9, v1, :cond_5

    .line 387
    invoke-static {v10, v9}, Lcom/vino/car3dwall/HudLayout;->wallpaperCard(FI)Landroid/graphics/RectF;

    move-result-object v3

    .line 388
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    if-ne v1, v9, :cond_0

    goto :goto_1

    :cond_0
    move v14, v13

    .line 389
    :goto_1
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->card(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 390
    invoke-direct {v0, v9, v11}, Lcom/vino/car3dwall/Hud;->thumb(IZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 391
    new-instance v4, Landroid/graphics/RectF;

    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget v6, v3, Landroid/graphics/RectF;->top:F

    iget v7, v3, Landroid/graphics/RectF;->right:F

    iget v8, v3, Landroid/graphics/RectF;->top:F

    const/high16 v15, 0x42d80000    # 108.0f

    add-float/2addr v8, v15

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 392
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 393
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 394
    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-virtual {v5, v3, v7, v7, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 395
    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    if-eqz v2, :cond_1

    .line 397
    invoke-direct {v0, v1, v2, v4}, Lcom/vino/car3dwall/Hud;->drawCenterCrop(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    goto :goto_2

    .line 399
    :cond_1
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 400
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 401
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 403
    :goto_2
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 404
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz v11, :cond_2

    const/high16 v5, 0x66000000

    goto :goto_3

    :cond_2
    const v5, 0x33ffffff

    :goto_3
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 405
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 406
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 407
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    move-object v15, v3

    .line 408
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    aget-object v3, v1, v9

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget v1, v15, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41900000    # 18.0f

    sub-float v5, v1, v5

    if-eqz v14, :cond_3

    .line 409
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v1

    goto :goto_4

    :cond_3
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v1

    :goto_4
    move v7, v1

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v6, 0x41680000    # 14.5f

    move-object/from16 v1, p1

    .line 408
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    if-eqz v14, :cond_4

    .line 411
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v5

    const v6, 0x4019999a    # 2.4f

    const/high16 v4, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    move-object v3, v15

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    .line 412
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 413
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 414
    iget v2, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41880000    # 17.0f

    sub-float/2addr v2, v4

    iget v5, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v4

    const/high16 v6, 0x41300000    # 11.0f

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 415
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v5, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v4

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v3

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    move v3, v5

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static/range {v1 .. v7}, Lcom/vino/car3dwall/UiTheme;->check(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFIF)V

    goto :goto_5

    :cond_4
    move-object v3, v15

    .line 417
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v4, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 420
    :cond_5
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v12, Landroid/graphics/RectF;->left:F

    iget v1, v12, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x435c0000    # 220.0f

    add-float v5, v1, v3

    .line 421
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 420
    const-string v3, "\u663c\u591c\u6a21\u5f0f"

    const/high16 v6, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v1, 0x43680000    # 232.0f

    .line 422
    invoke-static {v10, v1}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v2

    sget-object v3, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v1, Lcom/vino/car3dwall/Desk;->mode:I

    move-object/from16 v1, p1

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSegmented(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Ljava/lang/String;IZ)V

    move-object v9, v0

    .line 423
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v12, Landroid/graphics/RectF;->left:F

    iget v0, v12, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x439b0000    # 310.0f

    add-float v4, v0, v2

    .line 424
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 423
    const-string v2, "\u6e32\u67d3\u753b\u8d28"

    const/high16 v5, 0x41700000    # 15.0f

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x43a10000    # 322.0f

    .line 425
    invoke-static {v10, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v2

    const-string v0, "\u9ad8\u6e05"

    const-string v1, "\u5e73\u8861"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    .line 426
    iget-object v0, v9, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->hd:Z

    xor-int/lit8 v4, v0, 0x1

    move-object/from16 v1, p1

    move/from16 v5, p3

    move-object v0, v9

    .line 425
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSegmented(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Ljava/lang/String;IZ)V

    .line 427
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v12, Landroid/graphics/RectF;->left:F

    iget v0, v12, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x43cb0000    # 406.0f

    add-float v4, v0, v2

    .line 428
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 427
    const-string v2, "\u5e73\u8861\u6a21\u5f0f\u7701\u7535\uff1b\u9ad8\u6e05\u6a21\u5f0f\u542f\u7528\u8d85\u91c7\u6837\u3002"

    const/high16 v5, 0x41580000    # 13.5f

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 429
    invoke-static {v10}, Lcom/vino/car3dwall/HudLayout;->applyWallpaper(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 430
    iget-object v0, v9, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    if-eqz v0, :cond_6

    move v13, v14

    .line 431
    :cond_6
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz v13, :cond_7

    .line 432
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_6

    :cond_7
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v0

    :goto_6
    move v4, v0

    const/4 v5, 0x0

    const/high16 v3, 0x41900000    # 18.0f

    move-object/from16 v0, p1

    .line 431
    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 433
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    if-eqz v13, :cond_8

    const-string v0, "\u8bbe\u4e3a\u52a8\u6001\u58c1\u7eb8"

    goto :goto_7

    :cond_8
    const-string v0, "\u5df2\u4f5c\u4e3a\u52a8\u6001\u58c1\u7eb8\u8fd0\u884c"

    .line 434
    :goto_7
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    if-eqz v13, :cond_9

    .line 435
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v2

    goto :goto_8

    :cond_9
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v2

    :goto_8
    move v6, v2

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    const/high16 v5, 0x41880000    # 17.0f

    move-object v2, v0

    move-object/from16 v0, p1

    .line 433
    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V
    .locals 16

    move-object/from16 v0, p0

    .line 574
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v6

    const/high16 v4, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 575
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v1, v3, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41800000    # 16.0f

    add-float v10, v1, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x40b00000    # 5.5f

    add-float v11, v1, v2

    .line 576
    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v13

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v14

    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v12, 0x41800000    # 16.0f

    move-object/from16 v7, p1

    move-object/from16 v9, p3

    .line 575
    invoke-static/range {v7 .. v15}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 577
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 578
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 579
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 580
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 581
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 582
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 583
    iget v1, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41c00000    # 24.0f

    sub-float/2addr v1, v4

    .line 584
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    const/high16 v3, 0x40800000    # 4.0f

    sub-float v8, v1, v3

    const/high16 v3, 0x40c00000    # 6.0f

    sub-float v9, v11, v3

    add-float v10, v1, v2

    .line 585
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, v11, v3

    .line 586
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v7, v10

    move v10, v8

    move v8, v7

    move-object/from16 v7, p1

    move v9, v11

    move v11, v1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawSecondaryRect(Landroid/graphics/Canvas;FFFFLjava/lang/String;IIZ)V
    .locals 6

    .line 866
    new-instance v2, Landroid/graphics/RectF;

    add-float/2addr p4, p2

    add-float/2addr p5, p3

    invoke-direct {v2, p2, p3, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 867
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41700000    # 15.0f

    const/4 v5, 0x0

    move-object v0, p1

    move v4, p7

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 868
    iget-object p2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result p5

    move-object p3, p6

    const/high16 p6, 0x41780000    # 15.5f

    move p7, p8

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object p8

    invoke-static/range {p1 .. p8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private drawSegmented(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Ljava/lang/String;IZ)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v7, p3

    move/from16 v8, p4

    .line 439
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 440
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v1

    array-length v2, v7

    int-to-float v2, v2

    div-float/2addr v1, v2

    if-ltz v8, :cond_0

    .line 441
    array-length v2, v7

    if-ge v8, v2, :cond_0

    .line 442
    new-instance v11, Landroid/graphics/RectF;

    iget v2, v3, Landroid/graphics/RectF;->left:F

    int-to-float v4, v8

    mul-float/2addr v4, v1

    add-float/2addr v2, v4

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v2, v4

    iget v5, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v4

    iget v6, v3, Landroid/graphics/RectF;->left:F

    add-int/lit8 v9, v8, 0x1

    int-to-float v9, v9

    mul-float/2addr v9, v1

    add-float/2addr v6, v9

    sub-float/2addr v6, v4

    iget v9, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v9, v4

    invoke-direct {v11, v2, v5, v6, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 444
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v13

    const/4 v14, 0x0

    const/high16 v12, 0x41400000    # 12.0f

    move-object/from16 v9, p1

    invoke-static/range {v9 .. v14}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    :cond_0
    const/4 v2, 0x0

    .line 446
    :goto_0
    array-length v4, v7

    if-ge v2, v4, :cond_3

    .line 447
    iget v4, v3, Landroid/graphics/RectF;->left:F

    int-to-float v5, v2

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float v12, v4, v5

    .line 448
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v11, v7, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    if-ne v2, v8, :cond_1

    .line 449
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    goto :goto_1

    :cond_1
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v4

    :goto_1
    move v15, v4

    if-ne v2, v8, :cond_2

    .line 450
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v4

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v4

    :goto_2
    move-object/from16 v16, v4

    const/high16 v14, 0x41700000    # 15.0f

    move-object/from16 v9, p1

    .line 448
    invoke-static/range {v9 .. v16}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private drawSettings(Landroid/graphics/Canvas;F)V
    .locals 13

    .line 336
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v9, v0, Lcom/vino/car3dwall/Desk;->night:Z

    .line 337
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 338
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->scrim(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x44340000    # 720.0f

    .line 339
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move v3, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v10, v3

    .line 340
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 341
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v4

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 342
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v0, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41c00000    # 24.0f

    add-float/2addr v3, v0

    iget v0, v2, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42400000    # 48.0f

    add-float v4, v0, v2

    .line 343
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 342
    const-string v2, "\u58c1\u7eb8\u4e0e\u684c\u9762"

    const/high16 v5, 0x41c80000    # 25.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 344
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->closeRect(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 345
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 346
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 347
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 348
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 349
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 350
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    .line 352
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    sub-float v3, v0, v2

    move v4, v2

    sub-float v2, v1, v4

    add-float/2addr v0, v4

    add-float/2addr v4, v1

    .line 353
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v1, v3

    move v3, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 354
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v0, v3

    move v3, v1

    move v1, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 355
    const-string v0, "\u7ec4\u4ef6"

    const-string v1, "\u7cfb\u7edf"

    const-string v2, "\u573a\u666f"

    const-string v3, "\u5916\u89c2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x0

    move v12, v11

    :goto_0
    const/4 v0, 0x1

    const/4 v1, 0x4

    if-ge v12, v1, :cond_4

    .line 357
    invoke-static {p2, v12}, Lcom/vino/car3dwall/HudLayout;->tabRect(FI)Landroid/graphics/RectF;

    move-result-object v2

    .line 358
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->tab:I

    if-ne v1, v12, :cond_0

    move v6, v0

    goto :goto_1

    :cond_0
    move v6, v11

    :goto_1
    if-eqz v6, :cond_1

    .line 360
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 362
    :cond_1
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    move-object v0, v2

    aget-object v2, v8, v12

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    if-eqz v6, :cond_2

    .line 363
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_2

    :cond_2
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    :goto_2
    if-eqz v6, :cond_3

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v5

    goto :goto_3

    :cond_3
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v5

    :goto_3
    move-object v7, v5

    const/high16 v5, 0x41700000    # 15.0f

    move v6, v0

    move-object v0, p1

    .line 362
    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 365
    :cond_4
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v2, v2, Lcom/vino/car3dwall/Desk;->tab:I

    if-eq v2, v0, :cond_7

    const/4 v0, 0x2

    if-eq v2, v0, :cond_6

    const/4 v0, 0x3

    if-eq v2, v0, :cond_5

    .line 377
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawSceneTab(Landroid/graphics/Canvas;FZ)V

    return-void

    .line 373
    :cond_5
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawSystemTab(Landroid/graphics/Canvas;FZ)V

    return-void

    .line 370
    :cond_6
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawWidgetsTab(Landroid/graphics/Canvas;FZ)V

    return-void

    .line 367
    :cond_7
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawLookTab(Landroid/graphics/Canvas;FZ)V

    return-void
.end method

.method private drawStatusCard(Landroid/graphics/Canvas;FZ)V
    .locals 16

    move-object/from16 v0, p0

    .line 272
    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v3

    .line 273
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->card(Z)I

    move-result v5

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v6

    const/high16 v4, 0x41b00000    # 22.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 274
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 275
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v1

    .line 278
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 279
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 280
    iget v1, v3, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41c00000    # 24.0f

    add-float/2addr v1, v2

    iget v4, v3, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42080000    # 34.0f

    add-float/2addr v4, v5

    const/high16 v5, 0x40900000    # 4.5f

    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual {v7, v1, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 281
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v1, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x42180000    # 38.0f

    add-float v10, v1, v4

    iget v1, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42200000    # 40.0f

    add-float v11, v1, v4

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v13

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v14

    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v9, "\u8f66\u51b5\u79bb\u7ebf"

    const/high16 v12, 0x41800000    # 16.0f

    invoke-static/range {v7 .. v15}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 282
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v1, v3, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x41a00000    # 20.0f

    add-float v9, v1, v5

    iget v1, v3, Landroid/graphics/RectF;->right:F

    sub-float v10, v1, v5

    iget v1, v3, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42680000    # 58.0f

    add-float v11, v1, v5

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v12

    invoke-static/range {v7 .. v12}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 283
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v1, v3, Landroid/graphics/RectF;->left:F

    add-float v10, v1, v2

    iget v1, v3, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42a40000    # 82.0f

    add-float v11, v1, v2

    const/high16 v12, 0x41880000    # 17.0f

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v13

    const/4 v9, 0x1

    invoke-static/range {v7 .. v13}, Lcom/vino/car3dwall/UiTheme;->dockIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFFI)V

    .line 284
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->sceneStatusText()Ljava/lang/String;

    move-result-object v9

    iget v1, v3, Landroid/graphics/RectF;->left:F

    add-float v10, v1, v4

    iget v1, v3, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42ae0000    # 87.0f

    add-float v11, v1, v2

    .line 285
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v13

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v14

    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v12, 0x41700000    # 15.0f

    .line 284
    invoke-static/range {v7 .. v15}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawSystemTab(Landroid/graphics/Canvas;FZ)V
    .locals 13

    .line 556
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v11

    .line 557
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41900000    # 18.0f

    add-float v5, v1, v3

    .line 558
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 557
    const-string v3, "\u5e27\u7387\u7b56\u7565"

    const/high16 v6, 0x41700000    # 15.0f

    move-object v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v1, 0x42080000    # 34.0f

    .line 559
    invoke-static {p2, v1}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v2

    const-string v1, "30 \u5e27"

    const-string v3, "60 \u5e27"

    const-string v4, "\u81ea\u52a8"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v1, Lcom/vino/car3dwall/Desk;->fpsMode:I

    move-object v0, p0

    move-object v1, p1

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSegmented(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Ljava/lang/String;IZ)V

    .line 560
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v0, v11, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42cc0000    # 102.0f

    add-float v4, v0, v2

    .line 561
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 560
    const-string v2, "\u96e8\u96ea\u7c92\u5b50"

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x42ec0000    # 118.0f

    .line 562
    invoke-static {p2, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v2

    const-string v0, "\u6807\u51c6"

    const-string v1, "\u9ad8"

    const-string v3, "\u4f4e"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    move-object v0, p0

    move-object v1, p1

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSegmented(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Ljava/lang/String;IZ)V

    move v12, v5

    .line 563
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v0, v11, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x43340000    # 180.0f

    add-float v4, v0, v2

    .line 564
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 563
    const-string v2, "\u81ea\u52a8\uff1a\u4ea4\u4e92\u65f6 60fps\uff0c\u9759\u6b62\u65f6 30fps\uff1b\u7c92\u5b50\u6863\u4f4d\u5f71\u54cd GPU \u8d1f\u8f7d\u3002"

    const/high16 v5, 0x41500000    # 13.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 565
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->updateButton(F)Landroid/graphics/RectF;

    move-result-object v1

    const-string v2, "\u68c0\u67e5\u66f4\u65b0"

    invoke-direct {p0, p1, v1, v2, v12}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 566
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->diagnosticsButton(F)Landroid/graphics/RectF;

    move-result-object v1

    const-string v2, "\u8f66\u51b5\u8bca\u65ad"

    invoke-direct {p0, p1, v1, v2, v12}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 567
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v2, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v10, 0x41600000    # 14.0f

    sub-float v4, v2, v10

    .line 568
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 567
    const-string v2, "\u5c0f\u8fea\u684c\u9762 \u00b7 v0.1.6"

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 569
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->right:F

    iget v0, v11, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v0, v10

    .line 570
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    .line 569
    const-string v2, "com.kriszu"

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawTyres(Landroid/graphics/Canvas;F)V
    .locals 17

    move-object/from16 v0, p0

    .line 303
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 304
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v2, 0x43bc0000    # 376.0f

    const/high16 v3, 0x44020000    # 520.0f

    const/high16 v5, 0x41e00000    # 28.0f

    const/high16 v6, 0x43440000    # 196.0f

    invoke-direct {v4, v5, v6, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 305
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->card(Z)I

    move-result v6

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v7

    const/high16 v5, 0x41c00000    # 24.0f

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 306
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v2, v4, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41b00000    # 22.0f

    add-float v11, v2, v3

    iget v2, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42180000    # 38.0f

    add-float v12, v2, v5

    .line 307
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 306
    const-string v10, "\u80ce\u538b\u76d1\u6d4b"

    const/high16 v13, 0x41b00000    # 22.0f

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 308
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v2, v4, Landroid/graphics/RectF;->left:F

    add-float v11, v2, v3

    iget v2, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42800000    # 64.0f

    add-float v12, v2, v5

    .line 309
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 308
    const-string v10, "\u62d6\u52a8\u8f66\u8f86\u6216\u8f6e\u80ce\u67e5\u770b"

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 310
    const-string v2, "\u5de6\u540e"

    const-string v5, "\u53f3\u540e"

    const-string v6, "\u5de6\u524d"

    const-string v7, "\u53f3\u524d"

    filled-new-array {v6, v7, v2, v5}, [Ljava/lang/String;

    move-result-object v2

    .line 311
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x4

    if-ge v6, v7, :cond_7

    .line 313
    iget v7, v4, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x42a80000    # 84.0f

    add-float/2addr v7, v8

    int-to-float v8, v6

    const/high16 v9, 0x42580000    # 54.0f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    .line 314
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v10, v2, v6

    iget v8, v4, Landroid/graphics/RectF;->left:F

    add-float v11, v8, v3

    const/high16 v8, 0x41c00000    # 24.0f

    add-float v12, v7, v8

    .line 315
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v13, 0x41800000    # 16.0f

    move-object/from16 v8, p1

    .line 314
    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 317
    invoke-virtual {v5, v6}, Lcom/vino/car3dwall/CarState;->hasPressure(I)Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v5, v6}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_2

    .line 322
    :cond_0
    const-string v8, "\u6682\u65e0\u6570\u636e"

    :goto_1
    move-object v10, v8

    goto :goto_4

    .line 318
    :cond_1
    :goto_2
    invoke-virtual {v5, v6}, Lcom/vino/car3dwall/CarState;->hasPressure(I)Z

    move-result v8

    const-string v9, "--"

    if-eqz v8, :cond_2

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v10, v5, Lcom/vino/car3dwall/CarState;->pressure:[F

    aget v10, v10, v6

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%.1f bar"

    invoke-static {v8, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_2
    move-object v8, v9

    .line 319
    :goto_3
    invoke-virtual {v5, v6}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v10

    if-eqz v10, :cond_3

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v10, v5, Lcom/vino/car3dwall/CarState;->temperature:[F

    aget v10, v10, v6

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%.0f\u00b0C"

    invoke-static {v9, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 320
    :cond_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "  \u00b7  "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    .line 324
    :goto_4
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v8, v4, Landroid/graphics/RectF;->right:F

    sub-float v11, v8, v3

    .line 325
    invoke-virtual {v5, v6}, Lcom/vino/car3dwall/CarState;->hasPressure(I)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {v5, v6}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_5

    :cond_4
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v8

    goto :goto_6

    :cond_5
    :goto_5
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v8

    :goto_6
    move v14, v8

    .line 326
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v13, 0x41800000    # 16.0f

    move-object/from16 v8, p1

    .line 324
    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/4 v8, 0x3

    if-ge v6, v8, :cond_6

    .line 327
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v8, v4, Landroid/graphics/RectF;->left:F

    add-float v10, v8, v3

    iget v8, v4, Landroid/graphics/RectF;->right:F

    sub-float v11, v8, v3

    const/high16 v8, 0x42280000    # 42.0f

    add-float v12, v7, v8

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v13

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v13}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method private drawUploadPage(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Reports;ZF)V
    .locals 19

    move-object/from16 v0, p0

    .line 806
    invoke-virtual/range {p2 .. p2}, Lcom/vino/car3dwall/Reports;->preparedArchive()Lcom/vino/car3dwall/Journal$Archive;

    move-result-object v1

    .line 807
    invoke-virtual/range {p2 .. p2}, Lcom/vino/car3dwall/Reports;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object v2

    iput-object v2, v0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    .line 808
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    if-nez v1, :cond_0

    const-string v2, "\u6b63\u5728\u6574\u7406\u65e5\u5fd7\u2026"

    goto :goto_0

    :cond_0
    const-string v2, "\u4e0a\u4f20\u672c\u673a\u8bca\u65ad\u65e5\u5fd7\uff1f"

    :goto_0
    move-object v5, v2

    .line 809
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v9

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v10

    const/high16 v6, 0x435e0000    # 222.0f

    const/high16 v7, 0x43240000    # 164.0f

    const/high16 v8, 0x41b80000    # 23.0f

    move-object/from16 v3, p1

    .line 808
    invoke-static/range {v3 .. v10}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    if-eqz v1, :cond_1

    .line 811
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 812
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v17

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v18

    .line 811
    const-string v13, "\u5305\u542b\u8bbe\u5907\u3001\u6027\u80fd\u3001\u6388\u6743\u72b6\u6001\u53ca\u9519\u8bef\u8bb0\u5f55"

    const/high16 v14, 0x435e0000    # 222.0f

    const/high16 v15, 0x43580000    # 216.0f

    const/high16 v16, 0x41800000    # 16.0f

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v18}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 813
    iget-object v1, v1, Lcom/vino/car3dwall/Journal$Archive;->gzip:[B

    array-length v1, v1

    add-int/lit16 v1, v1, 0x3ff

    div-int/lit16 v1, v1, 0x400

    .line 814
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6700\u8fd1\u4e24\u5c0f\u65f6\u4f7f\u7528\u8bb0\u5f55  \u00b7  \u538b\u7f29\u540e\u7ea6 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " KB"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 815
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v17

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v18

    const/high16 v15, 0x43820000    # 260.0f

    const/high16 v16, 0x41700000    # 15.0f

    .line 814
    invoke-static/range {v11 .. v18}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 817
    :cond_1
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v13, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v15

    const/16 v16, 0x0

    const/high16 v14, 0x41800000    # 16.0f

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v16}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 818
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    sget-object v1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    .line 819
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v17

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v18

    .line 818
    const-string v13, "\u53d6\u6d88"

    const/high16 v16, 0x41880000    # 17.0f

    invoke-static/range {v11 .. v18}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 820
    sget-object v2, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz v1, :cond_2

    const-string v3, "\u786e\u8ba4\u4e0a\u4f20"

    goto :goto_1

    :cond_2
    const-string v3, "\u51c6\u5907\u4e2d"

    :goto_1
    if-eqz v1, :cond_3

    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    move/from16 v5, p3

    move v4, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    return-void
.end method

.method private drawWidgetsTab(Landroid/graphics/Canvas;FZ)V
    .locals 30

    move-object/from16 v0, p0

    move/from16 v6, p2

    .line 514
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v1

    .line 515
    const-string v2, "\u8f66\u51b5\u4e0e\u573a\u666f\u72b6\u6001"

    const-string v3, "\u5e95\u90e8 Dock"

    const-string v4, "\u65f6\u949f"

    const-string v5, "\u65e5\u671f"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 516
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->showClock:Z

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v4, v4, Lcom/vino/car3dwall/Desk;->showDate:Z

    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v5, Lcom/vino/car3dwall/Desk;->showStatus:Z

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v7, v7, Lcom/vino/car3dwall/Desk;->showDock:Z

    const/4 v8, 0x4

    new-array v9, v8, [Z

    const/4 v10, 0x0

    aput-boolean v3, v9, v10

    const/4 v11, 0x1

    aput-boolean v4, v9, v11

    const/4 v3, 0x2

    aput-boolean v5, v9, v3

    const/4 v3, 0x3

    aput-boolean v7, v9, v3

    move v3, v10

    :goto_0
    const/high16 v7, 0x40a00000    # 5.0f

    if-ge v3, v8, :cond_0

    .line 518
    invoke-static {v6, v3}, Lcom/vino/car3dwall/HudLayout;->widgetRow(FI)Landroid/graphics/RectF;

    move-result-object v4

    .line 519
    iget-object v13, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v14, v2, v3

    iget v15, v4, Landroid/graphics/RectF;->left:F

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float v16, v4, v7

    .line 520
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v18

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v19

    sget-object v20, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v17, 0x41800000    # 16.0f

    move-object/from16 v12, p1

    .line 519
    invoke-static/range {v12 .. v20}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 521
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v6, v3}, Lcom/vino/car3dwall/HudLayout;->widgetSwitch(FI)Landroid/graphics/RectF;

    move-result-object v5

    aget-boolean v7, v9, v3

    move/from16 v13, p3

    invoke-static {v12, v4, v5, v7, v13}, Lcom/vino/car3dwall/UiTheme;->toggle(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;ZZ)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    move-object/from16 v12, p1

    move/from16 v13, p3

    .line 523
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget v5, v1, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x43740000    # 244.0f

    add-float v25, v5, v8

    invoke-static {v13}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v26

    move-object/from16 v22, v2

    move/from16 v23, v3

    move/from16 v24, v4

    move-object/from16 v21, v12

    invoke-static/range {v21 .. v26}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 524
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x43840000    # 264.0f

    add-float v25, v1, v4

    .line 525
    invoke-static {v13}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v27

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v28

    sget-object v29, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 524
    const-string v23, "Dock \u6392\u5e8f"

    const/high16 v26, 0x41700000    # 15.0f

    move-object/from16 v21, p1

    move-object/from16 v22, v2

    move/from16 v24, v3

    invoke-static/range {v21 .. v29}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    move v8, v10

    .line 526
    :goto_1
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v1, v1

    if-ge v8, v1, :cond_3

    .line 527
    invoke-static {v6, v8}, Lcom/vino/car3dwall/HudLayout;->dockOrderRow(FI)Landroid/graphics/RectF;

    move-result-object v1

    .line 528
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v9, v8, 0x1

    sget-object v3, Lcom/vino/car3dwall/Desk;->DOCK_NAMES:[Ljava/lang/String;

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget v4, v4, v8

    aget-object v3, v3, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ".  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    iget v3, v1, Landroid/graphics/RectF;->left:F

    .line 529
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    add-float v25, v1, v7

    invoke-static {v13}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v27

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v28

    sget-object v29, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v26, 0x41700000    # 15.0f

    move-object/from16 v21, p1

    move-object/from16 v22, v2

    move/from16 v24, v3

    .line 528
    invoke-static/range {v21 .. v29}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 530
    invoke-static {v6, v8, v11}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    if-lez v8, :cond_1

    move v4, v11

    goto :goto_2

    :cond_1
    move v4, v10

    :goto_2
    const/4 v3, 0x1

    move-object/from16 v1, p1

    move v5, v13

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawArrowButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZZ)V

    .line 531
    invoke-static {v6, v8, v10}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v1, v1

    sub-int/2addr v1, v11

    if-ge v8, v1, :cond_2

    move v4, v11

    goto :goto_3

    :cond_2
    move v4, v10

    :goto_3
    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawArrowButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZZ)V

    move-object/from16 v0, p0

    move/from16 v13, p3

    move v8, v9

    goto :goto_1

    :cond_3
    return-void
.end method

.method static plate(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    const-string p1, "plate.png"

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 92
    :cond_0
    const-string v0, "green.png"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 93
    const-string v1, "letters.png"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 94
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 95
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 96
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/16 v2, 0x8

    .line 97
    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_2

    .line 99
    const-string v5, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743cABCDEFGHJKLMNPQRSTUVWXYZ0123456789"

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gez v5, :cond_1

    goto :goto_1

    .line 101
    :cond_1
    rem-int/lit8 v6, v5, 0x8

    mul-int/lit16 v6, v6, 0x80

    .line 102
    div-int/lit8 v5, v5, 0x8

    mul-int/lit16 v5, v5, 0xc8

    .line 103
    aget v7, v3, v4

    const/4 v8, 0x2

    mul-int/2addr v7, v8

    .line 104
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 105
    new-instance v8, Landroid/graphics/Rect;

    add-int/lit16 v10, v6, 0x80

    add-int/lit16 v11, v5, 0xc8

    invoke-direct {v8, v6, v5, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Landroid/graphics/Rect;

    add-int/lit8 v6, v7, -0x40

    add-int/lit8 v7, v7, 0x40

    const/16 v10, 0xf0

    const/16 v11, 0x28

    invoke-direct {v5, v6, v11, v7, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, p0, v8, v5, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 108
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1

    :array_0
    .array-data 4
        0x26
        0x5b
        0xb7
        0xeb
        0x11f
        0x153
        0x187
        0x1bb
    .end array-data
.end method

.method private renderLayer(III)V
    .locals 3

    .line 179
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_2

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 181
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    .line 182
    iput-object v1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    .line 184
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    if-nez v0, :cond_3

    .line 185
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    goto :goto_0

    .line 187
    :cond_3
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 189
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 190
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 191
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v0

    .line 192
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->vw(II)F

    move-result v1

    packed-switch p3, :pswitch_data_0

    .line 226
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 227
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawHome(Landroid/graphics/Canvas;F)V

    return-void

    .line 221
    :pswitch_0
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 222
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawPlateCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 217
    :pswitch_1
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 218
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawPaintCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 213
    :pswitch_2
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 214
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawDiagnosticsCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 209
    :pswitch_3
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 210
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawReportCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 206
    :pswitch_4
    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p3, p1, p2}, Lcom/vino/car3dwall/Hud;->drawAnnouncementLayer(Landroid/graphics/Canvas;II)V

    return-void

    .line 203
    :pswitch_5
    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p3, p1, p2}, Lcom/vino/car3dwall/Hud;->drawNoticeLayer(Landroid/graphics/Canvas;II)V

    return-void

    .line 199
    :pswitch_6
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 200
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawTyres(Landroid/graphics/Canvas;F)V

    return-void

    .line 195
    :pswitch_7
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 196
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawSettings(Landroid/graphics/Canvas;F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private resolveMode(Z)I
    .locals 2

    .line 166
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-nez v0, :cond_0

    const/4 p1, 0x3

    return p1

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v0, v0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-eqz v0, :cond_1

    const/4 p1, 0x4

    return p1

    .line 168
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-eq v0, v1, :cond_2

    const/4 p1, 0x5

    return p1

    .line 169
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_3

    const/4 p1, 0x6

    return p1

    .line 170
    :cond_3
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_4

    const/4 p1, 0x7

    return p1

    .line 171
    :cond_4
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v0, :cond_5

    const/16 p1, 0x8

    return p1

    .line 172
    :cond_5
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->open:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->reveal:F

    const v1, 0x3a83126f    # 0.001f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6

    goto :goto_0

    :cond_6
    if-eqz p1, :cond_7

    const/4 p1, 0x2

    return p1

    .line 174
    :cond_7
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    if-eqz p1, :cond_8

    const/16 p1, 0x9

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1

    :cond_9
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private thumb(IZ)Landroid/graphics/Bitmap;
    .locals 5

    mul-int/lit8 v0, p1, 0x2

    add-int/2addr v0, p2

    .line 1073
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    return-object v1

    .line 1074
    :cond_0
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 1076
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 1077
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1078
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    invoke-virtual {v3, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1079
    :try_start_1
    invoke-static {v3, p2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v3, :cond_1

    .line 1080
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1082
    :cond_1
    :goto_0
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v3, v2

    const/16 v4, 0x1e0

    if-gt v3, v4, :cond_4

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v3, v2

    const/16 v4, 0x10e

    if-le v3, v4, :cond_2

    goto :goto_2

    .line 1085
    :cond_2
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1086
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1087
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1088
    :try_start_3
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    invoke-static {p1, p2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v2, v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_6

    .line 1089
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v1

    if-eqz p1, :cond_3

    .line 1087
    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :cond_4
    :goto_2
    mul-int/lit8 v2, v2, 0x2

    goto :goto_0

    :catchall_2
    move-exception p1

    if-eqz v3, :cond_5

    .line 1078
    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 1091
    :catch_0
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    aput-object p2, p1, v0

    .line 1093
    :cond_6
    :goto_4
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    aget-object p1, p1, v0

    return-object p1
.end method

.method private truncate(Ljava/lang/String;FFLandroid/graphics/Typeface;)Ljava/lang/String;
    .locals 2

    .line 1065
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    .line 1066
    invoke-virtual {v0, p4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1067
    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    if-nez p1, :cond_0

    .line 1068
    const-string p1, ""

    :cond_0
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p1, v0, p2, p3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private weekDay(I)Ljava/lang/String;
    .locals 7

    .line 267
    const-string v5, "\u5468\u4e94"

    const-string v6, "\u5468\u516d"

    const-string v0, "\u5468\u65e5"

    const-string v1, "\u5468\u4e00"

    const-string v2, "\u5468\u4e8c"

    const-string v3, "\u5468\u4e09"

    const-string v4, "\u5468\u56db"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    add-int/lit8 p1, p1, -0x1

    const/4 v1, 0x6

    .line 268
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget-object p1, v0, p1

    return-object p1
.end method


# virtual methods
.method close()V
    .locals 5

    .line 74
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->close()V

    .line 75
    iget v0, p0, Lcom/vino/car3dwall/Hud;->tex:I

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 76
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    array-length v1, v0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    if-eqz v4, :cond_1

    .line 81
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 83
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->platePreviews:[Landroid/graphics/Bitmap;

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    if-eqz v3, :cond_3

    .line 84
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method draw(IIZZ)V
    .locals 5

    .line 125
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 126
    :try_start_0
    invoke-direct {p0, p4}, Lcom/vino/car3dwall/Hud;->resolveMode(Z)I

    move-result p4

    .line 127
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v1, v1, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    :cond_0
    const/16 v1, 0x9

    if-ne p4, v1, :cond_1

    .line 132
    iput v1, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 133
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget p1, p1, Lcom/vino/car3dwall/Desk;->revision:I

    iput p1, p0, Lcom/vino/car3dwall/Hud;->revision:I

    .line 134
    monitor-exit v0

    return-void

    .line 136
    :cond_1
    iget v1, p0, Lcom/vino/car3dwall/Hud;->tex:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 137
    iget v1, p0, Lcom/vino/car3dwall/Hud;->mode:I

    const/4 v3, 0x0

    if-ne v1, p4, :cond_2

    iget v1, p0, Lcom/vino/car3dwall/Hud;->revision:I

    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->revision:I

    if-ne v1, v4, :cond_2

    iget-boolean v1, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    if-ne v1, p3, :cond_2

    iget v1, p0, Lcom/vino/car3dwall/Hud;->viewW:I

    if-ne v1, p1, :cond_2

    iget v1, p0, Lcom/vino/car3dwall/Hud;->viewH:I

    if-eq v1, p2, :cond_4

    .line 140
    :cond_2
    iput p1, p0, Lcom/vino/car3dwall/Hud;->viewW:I

    .line 141
    iput p2, p0, Lcom/vino/car3dwall/Hud;->viewH:I

    .line 142
    iput p4, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 143
    iget-object p4, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget p4, p4, Lcom/vino/car3dwall/Desk;->revision:I

    iput p4, p0, Lcom/vino/car3dwall/Hud;->revision:I

    .line 144
    iput-boolean p3, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    const/4 p3, 0x0

    .line 145
    iput-object p3, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    .line 146
    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean p3, p3, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-nez p3, :cond_3

    const/4 p3, 0x3

    .line 147
    iput p3, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 149
    :cond_3
    iget p3, p0, Lcom/vino/car3dwall/Hud;->mode:I

    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Hud;->renderLayer(III)V

    .line 150
    iget p1, p0, Lcom/vino/car3dwall/Hud;->tex:I

    invoke-static {v2, p1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 151
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-static {v2, v3, p1, v3}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 153
    :cond_4
    iget p1, p0, Lcom/vino/car3dwall/Hud;->mode:I

    const/4 p2, 0x1

    const/4 p3, 0x0

    const/high16 p4, 0x3f800000    # 1.0f

    if-ne p1, p2, :cond_5

    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget p1, p1, Lcom/vino/car3dwall/Desk;->reveal:F

    invoke-static {p4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    goto :goto_0

    :cond_5
    move p1, p4

    :goto_0
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_6

    .line 154
    monitor-exit v0

    return-void

    .line 155
    :cond_6
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v1}, Lcom/vino/car3dwall/GL$Program;->use()V

    const/16 v1, 0xbe2

    .line 156
    invoke-static {v1}, Landroid/opengl/GLES30;->glEnable(I)V

    const/16 v2, 0x303

    .line 157
    invoke-static {p2, v2}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 158
    iget-object p2, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v2, "rect"

    invoke-virtual {p2, v2}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2, p3, p3, p4, p4}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 159
    iget-object p2, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string p3, "opacity"

    invoke-virtual {p2, p3, p1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    const/4 p1, 0x5

    const/4 p2, 0x4

    .line 160
    invoke-static {p1, v3, p2}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 161
    invoke-static {v1}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 162
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method presented(J)V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-nez v0, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v0, v0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-eqz v0, :cond_1

    .line 115
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->reported:Lcom/vino/car3dwall/Notice;

    if-eq v0, v1, :cond_1

    .line 116
    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->reported:Lcom/vino/car3dwall/Notice;

    .line 117
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/Announcements;->presented(Lcom/vino/car3dwall/Notice;)V

    .line 119
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->reveal:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 120
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/UploadConfirmation;->presented(J)V

    :cond_2
    :goto_0
    return-void
.end method
