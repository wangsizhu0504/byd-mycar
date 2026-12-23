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

.field private displayFps:I

.field private final gl:Lcom/vino/car3dwall/GL$Program;

.field private lastFpsUpdateMs:J

.field private lastFrameMs:J

.field private lastRenderedFps:I

.field private layer:Landroid/graphics/Bitmap;

.field loading:Lcom/vino/car3dwall/VehicleEntry;

.field private measuredFps:F

.field private mode:I

.field private final p:Landroid/graphics/Paint;

.field private final platePreviews:[Landroid/graphics/Bitmap;

.field private reported:Lcom/vino/car3dwall/Notice;

.field private revision:I

.field private final tex:I

.field private final thumbs:[Landroid/graphics/Bitmap;

.field private final tp:Landroid/graphics/Paint;

.field private final tyreCache:[Ljava/lang/String;

.field private final tyreH:[I

.field private final tyreTex:[I

.field private final tyreW:[I

.field private viewH:I

.field private viewW:I

.field private viewer:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    .line 45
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

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    const/4 v0, 0x6

    .line 54
    new-array v1, v0, [Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    .line 55
    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->platePreviews:[Landroid/graphics/Bitmap;

    const/4 v0, 0x4

    .line 56
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    .line 57
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/vino/car3dwall/Hud;->tyreW:[I

    .line 58
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/vino/car3dwall/Hud;->tyreH:[I

    .line 59
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->tyreCache:[Ljava/lang/String;

    const/4 v0, -0x1

    .line 64
    iput v0, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 65
    iput v0, p0, Lcom/vino/car3dwall/Hud;->revision:I

    const/high16 v1, 0x42700000    # 60.0f

    .line 69
    iput v1, p0, Lcom/vino/car3dwall/Hud;->measuredFps:F

    const/16 v1, 0x3c

    .line 70
    iput v1, p0, Lcom/vino/car3dwall/Hud;->displayFps:I

    .line 71
    iput v0, p0, Lcom/vino/car3dwall/Hud;->lastRenderedFps:I

    .line 77
    iput-object p1, p0, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    .line 78
    iput-object p2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    .line 79
    new-instance p2, Lcom/vino/car3dwall/GL$Program;

    const-string v0, "hud"

    invoke-direct {p2, p1, v0, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const/4 p1, 0x0

    .line 80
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

.method private clamp(FFF)F
    .locals 0

    .line 406
    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private drawAnnouncementLayer(Landroid/graphics/Canvas;II)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 866
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-nez v4, :cond_0

    goto :goto_0

    .line 867
    :cond_0
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v10, v4, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    .line 868
    iget-object v11, v10, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-nez v11, :cond_1

    :goto_0
    return-void

    .line 870
    :cond_1
    iget-boolean v4, v0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v10, v2, v3, v4}, Lcom/vino/car3dwall/Announcements;->scale(IIZ)F

    move-result v4

    .line 871
    iget-boolean v5, v0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v10, v2, v3, v5}, Lcom/vino/car3dwall/Announcements;->top(IIZ)F

    move-result v3

    .line 872
    invoke-virtual {v10}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result v5

    int-to-float v12, v5

    .line 873
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    int-to-float v2, v2

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v2, v13

    const/high16 v5, 0x43840000    # 264.0f

    mul-float/2addr v5, v4

    sub-float/2addr v2, v5

    .line 874
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 875
    invoke-virtual {v1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 876
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v2, Lcom/vino/car3dwall/Desk;->night:Z

    .line 877
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v2, 0x44040000    # 528.0f

    const/4 v14, 0x0

    invoke-direct {v3, v14, v14, v2, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 878
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41d00000    # 26.0f

    const/4 v6, 0x1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move v15, v5

    .line 879
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v15}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v7

    .line 880
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/high16 v1, 0x43d20000    # 420.0f

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v3

    const-string v4, ""

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {v0, v4, v1, v5, v3}, Lcom/vino/car3dwall/Hud;->truncate(Ljava/lang/String;FFLandroid/graphics/Typeface;)Ljava/lang/String;

    move-result-object v3

    .line 881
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

    .line 880
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 882
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 883
    sget-object v7, Lcom/vino/car3dwall/Announcements;->CLOSE:Landroid/graphics/RectF;

    .line 884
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

    .line 885
    invoke-static {v15}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41900000    # 18.0f

    move-object/from16 v1, p1

    .line 884
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 886
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 887
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 888
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 889
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 890
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v15}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 891
    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 892
    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    sub-float v4, v1, v3

    sub-float v5, v2, v3

    add-float/2addr v1, v3

    add-float/2addr v3, v2

    .line 893
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v2, v5

    move v5, v3

    move v3, v2

    move v2, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 894
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v1, v4

    move v4, v2

    move v2, v1

    move v1, v5

    move v5, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 897
    iget-object v2, v10, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 898
    iget-object v2, v10, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    .line 899
    sget-object v4, Lcom/vino/car3dwall/Announcements;->IMAGE:Landroid/graphics/RectF;

    .line 900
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

    .line 901
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v5

    .line 902
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v5

    .line 903
    new-instance v5, Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    mul-float/2addr v6, v13

    sub-float/2addr v8, v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    mul-float/2addr v7, v13

    sub-float/2addr v9, v7

    .line 904
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    add-float/2addr v13, v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v4, v7

    invoke-direct {v5, v8, v9, v13, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 905
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 906
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/4 v4, 0x0

    .line 907
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/16 v2, 0x11e

    goto :goto_1

    :cond_2
    const/16 v2, 0x4c

    .line 912
    :goto_1
    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v3}, Landroid/text/TextPaint;-><init>(I)V

    .line 913
    invoke-static {v15}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v7, 0x41880000    # 17.0f

    .line 914
    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 915
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 916
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x1d8

    const/4 v8, 0x0

    move-object/from16 v9, p2

    invoke-static {v9, v8, v5, v4, v6}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    const/high16 v5, 0x40800000    # 4.0f

    const/high16 v6, 0x3f800000    # 1.0f

    .line 917
    invoke-virtual {v4, v5, v6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v4

    float-to-int v5, v12

    .line 918
    iget-object v8, v11, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-nez v8, :cond_3

    const/16 v8, 0x18

    goto :goto_2

    :cond_3
    const/16 v8, 0x5a

    :goto_2
    sub-int/2addr v5, v8

    sub-int v8, v5, v2

    .line 919
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 920
    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v8

    sub-int/2addr v8, v3

    int-to-float v8, v8

    invoke-static {v14, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iput v8, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    .line 921
    iget v8, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    iget v9, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    iput v8, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    .line 922
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    int-to-float v2, v2

    int-to-float v5, v5

    const/high16 v8, 0x41e00000    # 28.0f

    const/high16 v9, 0x43fa0000    # 500.0f

    .line 923
    invoke-virtual {v1, v8, v2, v9, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 924
    iget v5, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    sub-float v5, v2, v5

    invoke-virtual {v1, v8, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 925
    invoke-virtual {v4, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 926
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 927
    iget v5, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    cmpl-float v5, v5, v14

    if-lez v5, :cond_4

    mul-int v5, v3, v3

    int-to-float v5, v5

    .line 928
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

    .line 929
    iget v5, v10, Lcom/vino/car3dwall/Announcements;->scroll:F

    mul-float/2addr v3, v5

    iget v5, v10, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    div-float/2addr v3, v5

    add-float/2addr v2, v3

    .line 930
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v5, v3

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v6, 0x44000000    # 512.0f

    add-float/2addr v4, v2

    const v10, 0x43fe8000    # 509.0f

    invoke-direct {v3, v10, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v2, v5

    .line 931
    invoke-static {v15}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x3fc00000    # 1.5f

    .line 930
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 933
    :cond_4
    iget-object v1, v11, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 934
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v1, 0x42940000    # 74.0f

    sub-float v1, v12, v1

    sub-float v12, v12, v16

    invoke-direct {v2, v8, v1, v9, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 935
    iget-object v1, v11, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    const/high16 v3, 0x43b40000    # 360.0f

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-direct {v0, v1, v3, v7, v4}, Lcom/vino/car3dwall/Hud;->truncate(Ljava/lang/String;FFLandroid/graphics/Typeface;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    move-object/from16 v1, p1

    move v5, v15

    .line 936
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 938
    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawArrowButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZZ)V
    .locals 13

    .line 776
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41200000    # 10.0f

    move-object v0, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 777
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 778
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 779
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 780
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 781
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 782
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

    .line 783
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    .line 784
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

    .line 786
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

    .line 787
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

    .line 789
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

    .line 790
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

    .line 1430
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

    .line 1431
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, v0

    .line 1432
    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v0

    .line 1433
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    .line 1434
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v2

    mul-float/2addr v4, v3

    .line 1435
    new-instance v3, Landroid/graphics/Rect;

    float-to-int v5, v0

    float-to-int v6, v4

    add-float/2addr v0, v1

    float-to-int v0, v0

    add-float/2addr v4, v2

    float-to-int v1, v4

    invoke-direct {v3, v5, v6, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1436
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1437
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1438
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v3, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V
    .locals 7

    .line 1109
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1110
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p5}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1111
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1112
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1113
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1114
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1115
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

    .line 1117
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1118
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

    .line 1206
    iget-object v2, v9, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    const/4 v10, 0x0

    .line 1207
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

    .line 1208
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1209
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

    .line 1210
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v12, 0x41e00000    # 28.0f

    const/high16 v4, 0x430c0000    # 140.0f

    const/high16 v13, 0x43d00000    # 416.0f

    const/high16 v6, 0x43720000    # 242.0f

    invoke-direct {v3, v12, v4, v13, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v1, v3, v8, v8, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1211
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

    .line 1212
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v12, v4, v13, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v8, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1213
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

    .line 1214
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v4, 0x43840000    # 264.0f

    const/high16 v7, 0x43920000    # 292.0f

    invoke-direct {v3, v12, v4, v13, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, 0x41600000    # 14.0f

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v4, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1215
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1216
    aget v3, v2, v11

    const/high16 v4, 0x43c20000    # 388.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v12

    .line 1217
    aget v5, v2, v5

    const/high16 v7, 0x42cc0000    # 102.0f

    mul-float/2addr v5, v7

    sub-float/2addr v6, v5

    .line 1218
    aget v2, v2, v10

    mul-float/2addr v2, v4

    const/high16 v4, 0x43b40000    # 360.0f

    div-float/2addr v2, v4

    add-float/2addr v2, v12

    .line 1219
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1220
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1221
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, -0x5a000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1222
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v1, v3, v6, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1223
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v7, 0x438b0000    # 278.0f

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v1, v2, v7, v14, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1224
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1225
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v8, 0x40200000    # 2.5f

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1226
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1227
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v14, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1228
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1229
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

    .line 1230
    invoke-virtual {v9}, Lcom/vino/car3dwall/Paints$Editor;->hex()Ljava/lang/String;

    move-result-object v15

    move v7, v10

    :goto_0
    const/4 v1, 0x6

    const/high16 v2, 0x43b20000    # 356.0f

    const/high16 v3, 0x439d0000    # 314.0f

    if-ge v7, v1, :cond_3

    .line 1232
    iget v1, v9, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    if-ne v7, v1, :cond_0

    move v8, v11

    goto :goto_1

    :cond_0
    move v8, v10

    .line 1233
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

    .line 1234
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

    .line 1235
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

    .line 1236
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

    .line 1235
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    move/from16 v7, v16

    goto :goto_0

    :cond_3
    move-object/from16 v1, p1

    .line 1238
    new-instance v4, Landroid/graphics/RectF;

    const v5, 0x43a68000    # 333.0f

    invoke-direct {v4, v5, v3, v13, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1239
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1240
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget-object v3, v9, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget v3, v3, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const/high16 v5, -0x1000000

    or-int/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1241
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v14, v14, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1242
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

    .line 1244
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

    .line 1246
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41400000    # 12.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1247
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v9, v10, 0x1

    const-string v1, "0123456789ABCDEF"

    invoke-virtual {v1, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 1248
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v6, 0x41900000    # 18.0f

    move-object v3, v1

    move-object/from16 v1, p1

    .line 1247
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

    .line 1063
    invoke-static {v1, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v1

    .line 1064
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 1065
    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    move-object/from16 v3, p1

    invoke-virtual {v3, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1066
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v8, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 1067
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x43de0000    # 444.0f

    invoke-direct {v5, v1, v1, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v6, 0x41d00000    # 26.0f

    move v7, v8

    const/4 v8, 0x1

    invoke-static/range {v3 .. v8}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move v12, v7

    .line 1068
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1069
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1070
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1071
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1072
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1073
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x42300000    # 44.0f

    .line 1074
    iget-object v8, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x42180000    # 38.0f

    const/high16 v5, 0x42180000    # 38.0f

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v7, 0x42480000    # 50.0f

    .line 1075
    iget-object v8, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v5, 0x42300000    # 44.0f

    const/high16 v6, 0x42180000    # 38.0f

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1076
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

    .line 1077
    invoke-direct/range {v3 .. v8}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    .line 1078
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 1079
    const-string v2, "\u8f66\u51b5\u8ba2\u9605"

    const-string v3, "\u6709\u6548\u5b57\u6bb5"

    const-string v4, "UiPlus \u5bbf\u4e3b"

    const-string v5, "\u53ea\u8bfb\u6388\u6743"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 1080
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

    .line 1081
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v3, 0x43d30000    # 422.0f

    const v4, 0x43a88000    # 337.0f

    const/high16 v6, 0x41b00000    # 22.0f

    const/high16 v7, 0x42a60000    # 83.0f

    invoke-direct {v5, v6, v7, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1082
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

    .line 1085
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

    .line 1086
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

    .line 1087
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

    .line 1089
    :cond_1
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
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

    .line 1096
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v0, 0x43d20000    # 420.0f

    const v1, 0x43e08000    # 449.0f

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x43c50000    # 394.0f

    invoke-direct {v5, v2, v3, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const-string v6, "\u4e0a\u4f20\u65e5\u5fd7"

    const/4 v7, 0x1

    move-object v3, p0

    move v8, v12

    invoke-direct/range {v3 .. v8}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 1098
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawDock(Landroid/graphics/Canvas;FZ)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 528
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    .line 529
    invoke-static {v1, v2}, Lcom/vino/car3dwall/HudLayout;->dock(FI)Landroid/graphics/RectF;

    move-result-object v5

    .line 530
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41f00000    # 30.0f

    const/4 v8, 0x0

    move-object/from16 v3, p1

    move/from16 v7, p3

    invoke-static/range {v3 .. v8}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_5

    .line 532
    invoke-static {v1, v2, v4}, Lcom/vino/car3dwall/HudLayout;->dockItem(FII)Landroid/graphics/RectF;

    move-result-object v6

    .line 533
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v7, v7, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget v7, v7, v4

    if-nez v7, :cond_0

    const/4 v8, 0x1

    goto :goto_1

    :cond_0
    move v8, v3

    :goto_1
    add-int/lit8 v9, v2, -0x1

    if-ne v4, v9, :cond_1

    .line 536
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 537
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 538
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 539
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 540
    iget v9, v6, Landroid/graphics/RectF;->left:F

    const/high16 v10, 0x40a00000    # 5.0f

    sub-float/2addr v9, v10

    iget v11, v5, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x41800000    # 16.0f

    add-float/2addr v11, v12

    iget v13, v6, Landroid/graphics/RectF;->left:F

    sub-float/2addr v13, v10

    iget v10, v5, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v10, v12

    iget-object v14, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v12, v13

    move v13, v10

    move v10, v9

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 542
    :cond_1
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    iget v9, v6, Landroid/graphics/RectF;->top:F

    const/high16 v11, 0x41b80000    # 23.0f

    add-float v13, v9, v11

    if-eqz v8, :cond_2

    .line 543
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v9

    goto :goto_2

    :cond_2
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v9

    :goto_2
    move v15, v9

    const/high16 v14, 0x41a80000    # 21.0f

    move-object/from16 v9, p1

    move v11, v7

    .line 542
    invoke-static/range {v9 .. v15}, Lcom/vino/car3dwall/UiTheme;->dockIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFFI)V

    .line 544
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v7, Lcom/vino/car3dwall/Desk;->DOCK_NAMES:[Ljava/lang/String;

    aget-object v11, v7, v11

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    const/high16 v7, 0x41500000    # 13.0f

    sub-float v13, v6, v7

    if-eqz v8, :cond_3

    .line 545
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    goto :goto_3

    :cond_3
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    :goto_3
    move v15, v6

    if-eqz v8, :cond_4

    .line 546
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v6

    goto :goto_4

    :cond_4
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v6

    :goto_4
    move-object/from16 v16, v6

    const/high16 v14, 0x41480000    # 12.5f

    move-object/from16 v9, p1

    .line 544
    invoke-static/range {v9 .. v16}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method private drawHome(Landroid/graphics/Canvas;F)V
    .locals 11

    .line 273
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v9, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 274
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawTopTelemetry(Landroid/graphics/Canvas;FZ)V

    .line 275
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showDate:Z

    if-eqz v1, :cond_3

    .line 276
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    .line 277
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v1, :cond_1

    .line 278
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/16 v2, 0xb

    .line 279
    invoke-virtual {v10, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xc

    invoke-virtual {v10, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 278
    const-string v3, "%02d:%02d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 280
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 281
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->display()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x42280000    # 42.0f

    const/high16 v4, 0x43420000    # 194.0f

    const/high16 v5, 0x42b00000    # 88.0f

    move-object v0, p1

    .line 280
    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->textNumeric(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 283
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showDate:Z

    if-eqz v0, :cond_3

    .line 284
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const/4 v1, 0x7

    .line 285
    invoke-virtual {v10, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/vino/car3dwall/Hud;->weekDay(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v10, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    .line 286
    invoke-virtual {v10, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 284
    const-string v2, "%s \u00b7 %d\u6708%d\u65e5"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 287
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v0, :cond_2

    const/high16 v0, 0x43680000    # 232.0f

    goto :goto_0

    :cond_2
    const/high16 v0, 0x43200000    # 160.0f

    :goto_0
    move v4, v0

    .line 288
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x42380000    # 46.0f

    const/high16 v5, 0x41a00000    # 20.0f

    move-object v0, p1

    .line 287
    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 289
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v0, :cond_3

    .line 290
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Desk;->sceneStatusText()Ljava/lang/String;

    move-result-object v2

    .line 291
    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x42380000    # 46.0f

    const/high16 v4, 0x43820000    # 260.0f

    const/high16 v5, 0x41680000    # 14.5f

    move-object v0, p1

    .line 290
    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 295
    :cond_3
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showWeather:Z

    if-eqz v1, :cond_4

    .line 296
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawWeatherCard(Landroid/graphics/Canvas;FZ)V

    .line 298
    :cond_4
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showDock:Z

    if-eqz v1, :cond_5

    .line 299
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawMiniCard(Landroid/graphics/Canvas;FZ)V

    .line 300
    invoke-direct {p0, p1, p2, v9}, Lcom/vino/car3dwall/Hud;->drawDock(Landroid/graphics/Canvas;FZ)V

    return-void

    .line 302
    :cond_5
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->fallbackSettings(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 303
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->card(Z)I

    move-result v4

    invoke-static {v9}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v3, 0x41900000    # 18.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 304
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

    .line 694
    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v11

    .line 695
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

    .line 696
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41880000    # 17.0f

    move-object/from16 v1, p1

    .line 695
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 697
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

    .line 699
    invoke-static {v13, v12}, Lcom/vino/car3dwall/HudLayout;->swatchCell(FI)Landroid/graphics/RectF;

    move-result-object v1

    .line 700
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

    .line 701
    :goto_1
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->finish:I

    if-ne v4, v12, :cond_1

    move v7, v3

    goto :goto_2

    :cond_1
    const/4 v7, 0x0

    .line 702
    :goto_2
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    .line 703
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    if-eqz v2, :cond_2

    .line 704
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-nez v1, :cond_2

    .line 705
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v1, 0x41a00000    # 20.0f

    sub-float v4, v14, v1

    sub-float v5, v15, v1

    add-float v6, v14, v1

    add-float/2addr v1, v15

    invoke-direct {v3, v4, v5, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 706
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    .line 705
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 707
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 708
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 709
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 710
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/high16 v7, 0x41000000    # 8.0f

    sub-float v2, v14, v7

    add-float v4, v14, v7

    .line 711
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v5, v15

    move-object/from16 v1, p1

    move v3, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v3, v15, v7

    add-float v5, v15, v7

    .line 712
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v4, v14

    move v2, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_7

    .line 714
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

    .line 716
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v1, 0x41c00000    # 24.0f

    sub-float v4, v14, v1

    sub-float v5, v15, v1

    add-float v6, v14, v1

    add-float/2addr v1, v15

    invoke-direct {v3, v4, v5, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 717
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    const/high16 v4, 0x41c00000    # 24.0f

    move-object/from16 v1, p1

    .line 716
    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    goto :goto_4

    :cond_4
    move-object/from16 v1, p1

    .line 719
    :goto_4
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 720
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    or-int v3, v16, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 721
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v1, v14, v15, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 722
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

    .line 725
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

    .line 729
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 730
    invoke-static {v13}, Lcom/vino/car3dwall/HudLayout;->customPaintButton(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 731
    const-string v3, "\u81ea\u5b9a\u4e49\u8f66\u6f06"

    invoke-direct {v0, v1, v2, v3, v10}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    goto :goto_8

    .line 733
    :cond_9
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget v3, v11, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x43520000    # 210.0f

    add-float/2addr v5, v3

    .line 734
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    .line 733
    const-string v3, "\u5f53\u524d\u8f66\u578b\u4f7f\u7528\u539f\u5382\u56fa\u5b9a\u8272"

    const/high16 v6, 0x41680000    # 14.5f

    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 736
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

    .line 737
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

    .line 738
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

    .line 739
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41880000    # 17.0f

    move-object/from16 v1, p1

    .line 738
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 740
    invoke-static {v13}, Lcom/vino/car3dwall/HudLayout;->plateEditButton(F)Landroid/graphics/RectF;

    move-result-object v2

    const-string v3, "\u66f4\u6362\u8f66\u724c"

    invoke-direct {v0, v1, v2, v3, v10}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 741
    invoke-static {v13}, Lcom/vino/car3dwall/HudLayout;->plateClearButton(F)Landroid/graphics/RectF;

    move-result-object v2

    const-string v3, "\u6e05\u9664\u8f66\u724c"

    invoke-direct {v0, v1, v2, v3, v10}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 742
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v4, v11, Landroid/graphics/RectF;->right:F

    iget v5, v11, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x43b30000    # 358.0f

    add-float/2addr v5, v6

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 743
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x43c20000    # 388.0f

    add-float v5, v1, v3

    .line 744
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 743
    const-string v3, "\u8f66\u578b \u00b7 "

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 745
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v3, v3, Lcom/vino/car3dwall/Desk;->theme:I

    aget-object v1, v1, v3

    sget-object v3, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->mode:I

    aget-object v3, v3, v4

    .line 746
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

    .line 747
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    .line 745
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 748
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x43e00000    # 448.0f

    add-float v5, v1, v3

    .line 749
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 748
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

    .line 1159
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v11, v1, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    const/4 v9, 0x0

    move v12, v9

    .line 1160
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    array-length v1, v1

    if-ge v12, v1, :cond_2

    .line 1161
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    aget-object v7, v1, v12

    .line 1162
    invoke-virtual {v11, v7}, Lcom/vino/car3dwall/PaintMaterial;->matches(Lcom/vino/car3dwall/PaintMaterial$Preset;)Z

    move-result v8

    .line 1163
    invoke-static {v12}, Lcom/vino/car3dwall/Paints$Editor;->presetCenter(I)F

    move-result v13

    .line 1164
    invoke-static {}, Lcom/vino/car3dwall/Paints$Editor;->presetWidth()F

    move-result v1

    .line 1165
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

    .line 1166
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

    .line 1167
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v7, Lcom/vino/car3dwall/PaintMaterial$Preset;->name:Ljava/lang/String;

    if-eqz v8, :cond_1

    .line 1168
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

    .line 1167
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_2
    move v12, v9

    .line 1170
    :goto_3
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    array-length v1, v1

    if-ge v12, v1, :cond_5

    .line 1171
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    aget-object v13, v1, v12

    .line 1172
    invoke-static {v12}, Lcom/vino/car3dwall/Paints$Editor;->sliderY(I)I

    move-result v1

    .line 1173
    invoke-virtual {v11, v13}, Lcom/vino/car3dwall/PaintMaterial;->value(Lcom/vino/car3dwall/PaintMaterial$Control;)I

    move-result v14

    .line 1174
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v13, Lcom/vino/car3dwall/PaintMaterial$Control;->label:Ljava/lang/String;

    int-to-float v15, v1

    const/high16 v1, 0x41f00000    # 30.0f

    sub-float v5, v15, v1

    .line 1175
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    .line 1174
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/16 v1, 0x64

    if-ne v14, v1, :cond_3

    .line 1176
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

    .line 1177
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1178
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x43d00000    # 416.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    .line 1177
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1179
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v13, Lcom/vino/car3dwall/PaintMaterial$Control;->low:Ljava/lang/String;

    const/high16 v1, 0x40800000    # 4.0f

    add-float v5, v15, v1

    .line 1180
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v6, 0x41600000    # 14.0f

    move-object/from16 v1, p1

    .line 1179
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1181
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v3, v13, Lcom/vino/car3dwall/PaintMaterial$Control;->high:Ljava/lang/String;

    .line 1182
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v4, 0x43d00000    # 416.0f

    .line 1181
    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 1183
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

    .line 1184
    invoke-virtual {v11, v13}, Lcom/vino/car3dwall/PaintMaterial;->fraction(Lcom/vino/car3dwall/PaintMaterial$Control;)F

    move-result v1

    const/high16 v2, 0x438a0000    # 276.0f

    mul-float/2addr v1, v2

    add-float v13, v1, v9

    cmpl-float v1, v13, v9

    if-lez v1, :cond_4

    .line 1187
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

    .line 1189
    :goto_5
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1190
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41300000    # 11.0f

    .line 1191
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v15, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1192
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 1193
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v15, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_3

    :cond_5
    move-object/from16 v1, p1

    .line 1195
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v4, 0x43700000    # 240.0f

    const/high16 v9, 0x43d50000    # 426.0f

    const v11, 0x43ed8000    # 475.0f

    invoke-direct {v3, v2, v9, v4, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1196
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

    .line 1197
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

    .line 1198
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

    .line 1197
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1199
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v1, 0x437a0000    # 250.0f

    const/high16 v2, 0x43d00000    # 416.0f

    invoke-direct {v3, v1, v9, v2, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1200
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1201
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 1202
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    .line 1201
    const-string v3, "\u91cd\u7f6e\u6750\u8d28"

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private drawMiniArrow(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZ)V
    .locals 7

    .line 446
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 447
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p4}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 448
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 449
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 450
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const v1, 0x3ff33333    # 1.9f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 451
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 452
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 453
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p4}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 454
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    .line 455
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    if-eqz p3, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/high16 p2, -0x40800000    # -1.0f

    :goto_0
    const/high16 p3, 0x40400000    # 3.0f

    mul-float/2addr p3, p2

    sub-float v1, p4, p3

    const/high16 p3, 0x40a00000    # 5.0f

    move v4, v2

    sub-float v2, v4, p3

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p2, v0

    add-float v3, p4, p2

    .line 457
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, v4, p3

    .line 458
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v6, v3

    move v3, v1

    move v1, v6

    move v6, v4

    move v4, v2

    move v2, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawMiniCard(Landroid/graphics/Canvas;FZ)V
    .locals 10

    .line 411
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->miniCard(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 412
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41b00000    # 22.0f

    const/4 v5, 0x0

    move-object v0, p1

    move v4, p3

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move-object v9, v2

    .line 413
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->miniThumb(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 414
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 415
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const/high16 v3, 0x41800000    # 16.0f

    .line 416
    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 417
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 418
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-direct {p0, v1, p3}, Lcom/vino/car3dwall/Hud;->thumb(IZ)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 420
    invoke-direct {p0, p1, v1, v2}, Lcom/vino/car3dwall/Hud;->drawCenterCrop(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    goto :goto_0

    .line 422
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 423
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 424
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 426
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 427
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    .line 428
    iget v0, v9, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x42ec0000    # 118.0f

    add-float v3, v0, v1

    .line 429
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v0, v9, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x41e00000    # 28.0f

    add-float v4, v0, v2

    .line 430
    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 429
    const-string v2, "\u5f53\u524d\u58c1\u7eb8"

    const/high16 v5, 0x41380000    # 11.5f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 431
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v0, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v2, v2, Lcom/vino/car3dwall/Desk;->theme:I

    aget-object v2, v0, v2

    iget v0, v9, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42580000    # 54.0f

    add-float/2addr v4, v0

    .line 432
    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v5, 0x41900000    # 18.0f

    move-object v0, p1

    .line 431
    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 433
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    if-eqz p3, :cond_1

    const-string v0, "\u591c\u95f4"

    goto :goto_1

    :cond_1
    const-string v0, "\u767d\u5929"

    :goto_1
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->hd:Z

    if-eqz v2, :cond_2

    const-string v2, "\u9ad8\u6e05"

    goto :goto_2

    :cond_2
    const-string v2, "\u5e73\u8861"

    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v0, v9, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42940000    # 74.0f

    add-float/2addr v4, v0

    .line 434
    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v5, 0x41480000    # 12.5f

    move-object v0, p1

    .line 433
    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 435
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->miniPrev(F)Landroid/graphics/RectF;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2, p3}, Lcom/vino/car3dwall/Hud;->drawMiniArrow(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZ)V

    .line 436
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->miniCenter(F)Landroid/graphics/RectF;

    move-result-object v1

    invoke-direct {p0, p1, v1, p3}, Lcom/vino/car3dwall/Hud;->drawMiniDayNight(Landroid/graphics/Canvas;Landroid/graphics/RectF;Z)V

    .line 437
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->miniNext(F)Landroid/graphics/RectF;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, v2, p3}, Lcom/vino/car3dwall/Hud;->drawMiniArrow(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZ)V

    .line 438
    new-instance v2, Landroid/graphics/RectF;

    iget v1, v9, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41200000    # 10.0f

    add-float/2addr v1, v3

    iget v4, v9, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v3

    iget v3, v9, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x41400000    # 12.0f

    sub-float/2addr v3, v5

    iget v5, v9, Landroid/graphics/RectF;->bottom:F

    const/high16 v6, 0x40e00000    # 7.0f

    sub-float/2addr v5, v6

    invoke-direct {v2, v1, v4, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 439
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 440
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->theme:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 441
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->left:F

    iget v5, v2, Landroid/graphics/RectF;->top:F

    iget v6, v2, Landroid/graphics/RectF;->left:F

    .line 442
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v7

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    iget v0, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v3, v4, v5, v6, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->highlight(Z)I

    move-result v4

    const/4 v5, 0x0

    move-object v2, v3

    const/high16 v3, 0x3fc00000    # 1.5f

    move-object v0, p1

    .line 441
    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    return-void
.end method

.method private drawMiniDayNight(Landroid/graphics/Canvas;Landroid/graphics/RectF;Z)V
    .locals 10

    .line 462
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 463
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 464
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 465
    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v9

    if-eqz p3, :cond_0

    .line 468
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    const/high16 v8, 0x41100000    # 9.0f

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v9}, Lcom/vino/car3dwall/Hud;->drawSunIcon(Landroid/graphics/Canvas;FFFI)V

    return-void

    :cond_0
    move-object v4, p0

    move-object v5, p1

    .line 471
    iget-object p1, v4, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 472
    iget-object p1, v4, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 473
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/high16 v1, 0x40e00000    # 7.0f

    iget-object v2, v4, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 474
    iget-object p1, v4, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 475
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    const/high16 p3, 0x40600000    # 3.5f

    add-float/2addr p1, p3

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    const/high16 p3, 0x40200000    # 2.5f

    sub-float/2addr p2, p3

    const/high16 p3, 0x40c00000    # 6.0f

    iget-object v0, v4, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawNoticeLayer(Landroid/graphics/Canvas;II)V
    .locals 11

    .line 839
    iget-boolean v4, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {p2, p3, v4}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v4

    .line 840
    iget-boolean v5, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {p2, p3, v5}, Lcom/vino/car3dwall/Desk;->noticeTop(IIZ)F

    move-result v3

    .line 841
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v2, p2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    const/high16 v5, 0x43940000    # 296.0f

    mul-float/2addr v5, v4

    sub-float/2addr v2, v5

    .line 842
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 843
    invoke-virtual {p1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 844
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v2, Lcom/vino/car3dwall/Desk;->night:Z

    .line 845
    new-instance v3, Landroid/graphics/RectF;

    const v2, 0x4413c000    # 591.0f

    const v4, 0x43a38000    # 327.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v6, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 846
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41e00000    # 28.0f

    const/4 v6, 0x1

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move v10, v5

    .line 847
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

    .line 848
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 849
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->warn(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 848
    const-string v3, "\u4ec5\u9650\u505c\u8f66\u65f6\u4f7f\u7528\uff0c\u9a7e\u9a76\u8fc7\u7a0b\u4e2d\u8bf7\u52ff\u4f7f\u7528"

    const/high16 v5, 0x42ac0000    # 86.0f

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 850
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 851
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 850
    const-string v3, "\u4ec5\u4f9b\u4e2a\u4eba\u4f53\u9a8c\uff0c\u8bf7\u52ff\u5546\u7528\u3002\u8f66\u51b5\u8bf7\u4ee5\u4eea\u8868\u4e3a\u51c6\u3002"

    const/high16 v5, 0x42f80000    # 124.0f

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 852
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 853
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 852
    const-string v3, "\u82e5\u51fa\u73b0\u95ee\u9898\uff0c\u8bf7\u505c\u7528\u672c\u8f6f\u4ef6\u3002"

    const/high16 v5, 0x43180000    # 152.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 854
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 855
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 854
    const-string v3, "\u8f66\u8f86\u6a21\u578b\u6765\u6e90\u516c\u5f00\u7f51\u7edc\uff0c\u5982\u6709\u4fb5\u6743\uff0c\u8bf7\u8054\u7cfb\u5220\u9664"

    const/high16 v5, 0x43340000    # 180.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 856
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x43480000    # 200.0f

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v6

    const/high16 v3, 0x42080000    # 34.0f

    const v4, 0x440b8000    # 558.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 857
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 858
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 857
    const-string v3, "\u4ec5\u8bfb\u53d6\u5df2\u6388\u6743\u8f66\u51b5\uff0c\u4e0d\u63a7\u5236\u8f66\u8f86\u3002"

    const/high16 v4, 0x42080000    # 34.0f

    const/high16 v5, 0x43600000    # 224.0f

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 859
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 860
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 859
    const-string v3, "\u540c\u610f\u540e\u5c06\u8054\u7f51\u83b7\u53d6\u516c\u544a\u5e76\u4e0a\u62a5\u90e8\u5206\u4f7f\u7528\u65e5\u5fd7\uff0c\u8bca\u65ad\u65e5\u5fd7\u9700\u53e6\u884c\u786e\u8ba4\u3002"

    const/high16 v5, 0x43760000    # 246.0f

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 861
    sget-object v2, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    const-string v3, "\u6211\u540c\u610f"

    const/4 v4, 0x1

    move-object v0, p0

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 862
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawPaintCard(Landroid/graphics/Canvas;F)V
    .locals 12

    const/high16 v2, 0x440c0000    # 560.0f

    .line 1122
    invoke-static {p2, v2}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v3

    .line 1123
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1124
    iget v4, v3, Landroid/graphics/RectF;->left:F

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1125
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v3, Lcom/vino/car3dwall/Desk;->night:Z

    .line 1126
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v10, v3, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 1127
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v4, v3

    new-instance v3, Landroid/graphics/RectF;

    const/4 v6, 0x0

    const/high16 v7, 0x43de0000    # 444.0f

    invoke-direct {v3, v6, v6, v7, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v2, v4

    const/high16 v4, 0x41d00000    # 26.0f

    const/4 v6, 0x1

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move v11, v5

    .line 1128
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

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

    move v5, v11

    .line 1129
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    .line 1130
    new-instance v2, Landroid/graphics/RectF;

    const v0, 0x43b08000    # 353.0f

    const/high16 v1, 0x42840000    # 66.0f

    const/high16 v3, 0x43450000    # 197.0f

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1131
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41600000    # 14.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1132
    new-instance v2, Landroid/graphics/RectF;

    iget-boolean v0, v10, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    const v1, 0x43898000    # 275.0f

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/high16 v0, 0x43480000    # 200.0f

    :goto_0
    iget-boolean v3, v10, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    if-eqz v3, :cond_1

    const/high16 v1, 0x43af0000    # 350.0f

    :cond_1
    const/high16 v3, 0x427c0000    # 63.0f

    const/high16 v4, 0x41c80000    # 25.0f

    invoke-direct {v2, v0, v4, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1133
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41400000    # 12.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1134
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1135
    iget-boolean v0, v10, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    if-eqz v0, :cond_2

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    :goto_1
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1134
    const-string v2, "\u767d\u5929"

    const/high16 v3, 0x436d0000    # 237.0f

    const/high16 v4, 0x42340000    # 45.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1136
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1137
    iget-boolean v0, v10, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    if-eqz v0, :cond_3

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_2

    :cond_3
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    :goto_2
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1136
    const-string v2, "\u591c\u95f4"

    const v3, 0x439c8000    # 313.0f

    const/high16 v4, 0x42340000    # 45.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1138
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v0, 0x43d00000    # 416.0f

    const/high16 v1, 0x42fc0000    # 126.0f

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v4, 0x429c0000    # 78.0f

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1139
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1140
    iget-boolean v0, v10, Lcom/vino/car3dwall/Paints$Editor;->material:Z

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

    .line 1141
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41400000    # 12.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1142
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1143
    iget-boolean v0, v10, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_5

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    goto :goto_4

    :cond_5
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    :goto_4
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1142
    const-string v2, "\u989c\u8272"

    const/high16 v3, 0x42fc0000    # 126.0f

    const/high16 v4, 0x42ce0000    # 103.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1144
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1145
    iget-boolean v0, v10, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_6

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_5

    :cond_6
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v0

    :goto_5
    move v6, v0

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1144
    const-string v2, "\u6750\u8d28"

    const/high16 v3, 0x439f0000    # 318.0f

    const/high16 v4, 0x42ce0000    # 103.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1146
    iget-boolean v1, v10, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v1, :cond_7

    .line 1147
    invoke-direct {p0, p1, v10, v11}, Lcom/vino/car3dwall/Hud;->drawMaterialEditor(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Paints$Editor;Z)V

    goto :goto_6

    .line 1149
    :cond_7
    invoke-direct {p0, p1, v10, v11}, Lcom/vino/car3dwall/Hud;->drawColorEditor(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Paints$Editor;Z)V

    .line 1151
    :goto_6
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1152
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 1153
    invoke-static {v11}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1152
    const-string v2, "\u53d6\u6d88"

    const/high16 v5, 0x41840000    # 16.5f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1154
    sget-object v2, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    const-string v3, "\u4fdd\u5b58\u8f66\u6f06"

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 1155
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawPlateCard(Landroid/graphics/Canvas;F)V
    .locals 14

    const/high16 v1, 0x440c0000    # 560.0f

    move/from16 v2, p2

    .line 1253
    invoke-static {v2, v1}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v2

    .line 1254
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1255
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1256
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v2, Lcom/vino/car3dwall/Desk;->night:Z

    move v8, v5

    .line 1257
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/high16 v3, 0x43de0000    # 444.0f

    invoke-direct {v6, v2, v2, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v7, 0x41d00000    # 26.0f

    const/4 v9, 0x1

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move v1, v8

    .line 1258
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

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

    const/high16 v2, 0x43c20000    # 388.0f

    move-object v0, p0

    move v5, v1

    move-object v1, p1

    .line 1259
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    move v1, v5

    .line 1260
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

    .line 1262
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

    .line 1263
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->cursor:I

    if-ne v12, v4, :cond_1

    goto :goto_2

    :cond_1
    move v13, v3

    .line 1264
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

    .line 1265
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v12, v4, :cond_4

    .line 1266
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v4, v12, 0x1

    invoke-virtual {v2, v12, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    if-eqz v13, :cond_3

    .line 1267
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

    .line 1266
    invoke-static/range {v4 .. v11}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    :cond_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 1270
    :cond_5
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Desk;->keys()Ljava/lang/String;

    move-result-object v2

    move v10, v3

    .line 1271
    :goto_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v10, v4, :cond_7

    .line 1272
    rem-int/lit8 v4, v10, 0x7

    .line 1273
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

    .line 1277
    :cond_6
    new-instance v7, Landroid/graphics/RectF;

    const/high16 v8, 0x424c0000    # 51.0f

    add-float/2addr v8, v4

    invoke-direct {v7, v4, v5, v8, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1278
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->card(Z)I

    move-result v8

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v9

    move-object v6, v7

    const/high16 v7, 0x41200000    # 10.0f

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1279
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v12, v10, 0x1

    invoke-virtual {v2, v10, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    .line 1280
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v10

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v11

    const/high16 v9, 0x41980000    # 19.0f

    move-object v6, v4

    move-object v4, p1

    .line 1279
    invoke-static/range {v4 .. v11}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    move v10, v12

    goto :goto_5

    .line 1282
    :cond_7
    :goto_6
    sget-object v6, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    .line 1283
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v8

    const/4 v9, 0x0

    const/high16 v7, 0x41800000    # 16.0f

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1284
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    .line 1285
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v10

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v11

    .line 1284
    const-string v6, "\u53d6\u6d88"

    const/high16 v9, 0x41880000    # 17.0f

    invoke-static/range {v4 .. v11}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1286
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

    .line 1287
    :goto_7
    sget-object v2, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    const-string v3, "\u5b8c\u6210"

    move-object v0, p0

    move v5, v1

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 1288
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V
    .locals 14

    .line 829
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

    .line 830
    iget-object v7, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    if-eqz p4, :cond_1

    .line 831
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

    .line 830
    invoke-static/range {v6 .. v13}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private drawReportCard(Landroid/graphics/Canvas;F)V
    .locals 14

    move-object v1, p1

    const/high16 v7, 0x43ee0000    # 476.0f

    move/from16 v2, p2

    .line 943
    invoke-static {v2, v7}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v2

    .line 944
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 945
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 946
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v2, Lcom/vino/car3dwall/Desk;->night:Z

    .line 947
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RectF;

    const/4 v4, 0x0

    const/high16 v6, 0x43de0000    # 444.0f

    invoke-direct {v3, v4, v4, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, 0x41d00000    # 26.0f

    const/4 v6, 0x1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v2, 0x43c20000    # 388.0f

    move-object v0, p0

    .line 948
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawCloseIcon(Landroid/graphics/Canvas;FFFZ)V

    move-object v0, v1

    move v8, v5

    .line 949
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v9, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    .line 950
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v1, :cond_0

    iget-object v1, v9, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {v1}, Lcom/vino/car3dwall/Reports;->awaitingUpload(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 951
    invoke-direct {p0, p1, v9, v8, v7}, Lcom/vino/car3dwall/Hud;->drawUploadPage(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Reports;ZF)V

    .line 952
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 959
    :cond_0
    iget-object v1, v9, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {v1}, Lcom/vino/car3dwall/Desk;->splitReport(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result v10

    .line 960
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    xor-int/lit8 v1, v1, 0x1

    .line 961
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

    .line 1005
    const-string v2, "\u8bf7\u7a0d\u5019"

    goto/16 :goto_4

    .line 1002
    :pswitch_0
    const-string v2, "\u6b63\u5728\u4e0a\u4f20\u2026"

    goto/16 :goto_4

    .line 998
    :pswitch_1
    const-string v2, "\u6b63\u5728\u6574\u7406\u65e5\u5fd7\u2026"

    goto/16 :goto_4

    .line 991
    :pswitch_2
    iget-object v5, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    .line 994
    const-string v2, "\u4e0a\u4f20\u6210\u529f"

    const-string v1, "\u8bca\u65ad\u7f16\u53f7"

    const/4 v3, 0x0

    move-object v12, v1

    move v1, v3

    goto :goto_3

    .line 985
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

    .line 981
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

    .line 977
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

    .line 973
    :pswitch_6
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u53ef\u7528\u7248\u672c  v"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 975
    const-string v3, "\u53d1\u73b0\u65b0\u7248\u672c"

    const-string v4, "\u524d\u5f80\u4e0b\u8f7d"

    move-object v12, v2

    move-object v2, v3

    :goto_3
    move-object v11, v4

    move-object v13, v5

    goto :goto_6

    .line 968
    :pswitch_7
    iget-object v2, v9, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5c0f\u8fea\u684c\u9762  "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 970
    const-string v3, "\u5df2\u662f\u6700\u65b0\u7248\u672c"

    move-object v12, v2

    move-object v2, v3

    move-object v13, v5

    goto :goto_5

    .line 965
    :pswitch_8
    const-string v2, "\u6b63\u5728\u68c0\u67e5\u66f4\u65b0\u2026"

    :goto_4
    move-object v12, v5

    move-object v13, v12

    :goto_5
    move-object v11, v6

    :goto_6
    if-eqz v1, :cond_5

    .line 1009
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x42d80000    # 108.0f

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1010
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1011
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

    .line 1013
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

    .line 1014
    new-instance v2, Landroid/graphics/RectF;

    const v0, 0x43bd8000    # 379.0f

    const v1, 0x43818000    # 259.0f

    const/high16 v3, 0x42820000    # 65.0f

    const/high16 v4, 0x43550000    # 213.0f

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1015
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v3, 0x41600000    # 14.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1016
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 1017
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1016
    const-string v2, "\u9879\u76ee\u4e3b\u9875\uff1abyd-mycar"

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1018
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x438a0000    # 276.0f

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v5

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v3, 0x43d00000    # 416.0f

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 1019
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1020
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1019
    const-string v2, "\u8f66\u8f86\u6a21\u578b\u6765\u6e90\u516c\u5f00\u7f51\u7edc\uff0c\u5982\u6709\u4fb5\u6743\uff0c\u8bf7\u8054\u7cfb\u5220\u9664\u3002"

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x439f0000    # 318.0f

    const/high16 v5, 0x41680000    # 14.5f

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    goto/16 :goto_9

    .line 1022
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

    .line 1023
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 1024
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

    .line 1026
    :cond_6
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1027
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

    .line 1028
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1029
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

    .line 1028
    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    :cond_9
    :goto_9
    if-eqz v10, :cond_a

    .line 1033
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1034
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sget-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 1035
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    .line 1034
    const-string v2, "\u53d6\u6d88"

    const/high16 v5, 0x41880000    # 17.0f

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1036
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

    .line 1038
    sget-object v2, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawPrimaryButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZZ)V

    .line 1040
    :goto_a
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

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

.method private drawRestorePill(Landroid/graphics/Canvas;F)V
    .locals 17

    move-object/from16 v0, p0

    .line 310
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 311
    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/HudLayout;->restorePill(F)Landroid/graphics/RectF;

    move-result-object v4

    .line 312
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v6

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v7

    const/high16 v5, 0x41980000    # 19.0f

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 313
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v2, v4, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41c80000    # 25.0f

    add-float v11, v2, v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    const/high16 v13, 0x41800000    # 16.0f

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v14

    const/4 v10, 0x5

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v14}, Lcom/vino/car3dwall/UiTheme;->dockIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IFFFI)V

    .line 314
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v2, v4, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x422c0000    # 43.0f

    add-float v11, v2, v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    add-float v12, v2, v3

    .line 315
    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 314
    const-string v10, "\u663e\u793a\u684c\u9762\u7ec4\u4ef6"

    const/high16 v13, 0x41680000    # 14.5f

    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawSceneTab(Landroid/graphics/Canvas;FZ)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v10, p2

    .line 622
    invoke-static {v10}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v11

    .line 623
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41600000    # 14.0f

    add-float v5, v1, v3

    .line 624
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 623
    const-string v3, "\u52a8\u6001\u58c1\u7eb8"

    const/high16 v6, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/4 v12, 0x0

    move v9, v12

    .line 625
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v13, 0x1

    if-ge v9, v1, :cond_5

    .line 626
    invoke-static {v10, v9}, Lcom/vino/car3dwall/HudLayout;->wallpaperCard(FI)Landroid/graphics/RectF;

    move-result-object v3

    .line 627
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    if-ne v1, v9, :cond_0

    goto :goto_1

    :cond_0
    move v13, v12

    .line 628
    :goto_1
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41a00000    # 20.0f

    const/4 v6, 0x0

    move-object/from16 v1, p1

    move/from16 v5, p3

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move v14, v5

    .line 629
    invoke-direct {v0, v9, v14}, Lcom/vino/car3dwall/Hud;->thumb(IZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 630
    new-instance v4, Landroid/graphics/RectF;

    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget v6, v3, Landroid/graphics/RectF;->top:F

    iget v7, v3, Landroid/graphics/RectF;->right:F

    iget v8, v3, Landroid/graphics/RectF;->top:F

    const/high16 v15, 0x42d80000    # 108.0f

    add-float/2addr v8, v15

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 631
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 632
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 633
    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-virtual {v5, v3, v7, v7, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 634
    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    if-eqz v2, :cond_1

    .line 636
    invoke-direct {v0, v1, v2, v4}, Lcom/vino/car3dwall/Hud;->drawCenterCrop(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    goto :goto_2

    .line 638
    :cond_1
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 639
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 640
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 642
    :goto_2
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 643
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz v14, :cond_2

    const/high16 v5, 0x66000000

    goto :goto_3

    :cond_2
    const v5, 0x33ffffff

    :goto_3
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 644
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 645
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 646
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    move-object v15, v3

    .line 647
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    aget-object v3, v1, v9

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget v1, v15, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41900000    # 18.0f

    sub-float v5, v1, v5

    if-eqz v13, :cond_3

    .line 648
    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v1

    goto :goto_4

    :cond_3
    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v1

    :goto_4
    move v7, v1

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    const/high16 v6, 0x41680000    # 14.5f

    move-object/from16 v1, p1

    .line 647
    invoke-static/range {v1 .. v8}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    if-eqz v13, :cond_4

    .line 650
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v5

    const v6, 0x4019999a    # 2.4f

    const/high16 v4, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    move-object v3, v15

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    .line 651
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 652
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 653
    iget v2, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41880000    # 17.0f

    sub-float/2addr v2, v4

    iget v5, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v4

    const/high16 v6, 0x41300000    # 11.0f

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 654
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v5, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v4

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v3

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->accentInk(Z)I

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    move v3, v5

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static/range {v1 .. v7}, Lcom/vino/car3dwall/UiTheme;->check(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFIF)V

    goto :goto_5

    :cond_4
    move-object v3, v15

    .line 656
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v4, 0x41a00000    # 20.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->outline(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FIF)V

    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    :cond_5
    move/from16 v14, p3

    .line 659
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x435c0000    # 220.0f

    add-float v5, v1, v3

    .line 660
    invoke-static {v14}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 659
    const-string v3, "\u663c\u591c\u6a21\u5f0f"

    const/high16 v6, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v1, 0x43680000    # 232.0f

    .line 661
    invoke-static {v10, v1}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v2

    sget-object v3, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v1, Lcom/vino/car3dwall/Desk;->mode:I

    move-object/from16 v1, p1

    move v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSegmented(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Ljava/lang/String;IZ)V

    move-object v9, v0

    .line 662
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v0, v11, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x439b0000    # 310.0f

    add-float v4, v0, v2

    .line 663
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 662
    const-string v2, "\u6e32\u67d3\u753b\u8d28"

    const/high16 v5, 0x41700000    # 15.0f

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x43a10000    # 322.0f

    .line 664
    invoke-static {v10, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v2

    const-string v0, "\u9ad8\u6e05"

    const-string v1, "\u5e73\u8861"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    .line 665
    iget-object v0, v9, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->hd:Z

    xor-int/lit8 v4, v0, 0x1

    move-object/from16 v1, p1

    move/from16 v5, p3

    move-object v0, v9

    .line 664
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSegmented(Landroid/graphics/Canvas;Landroid/graphics/RectF;[Ljava/lang/String;IZ)V

    .line 666
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v0, v11, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x43cb0000    # 406.0f

    add-float v4, v0, v2

    .line 667
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 666
    const-string v2, "\u5e73\u8861\u6a21\u5f0f\u7701\u7535\uff1b\u9ad8\u6e05\u6a21\u5f0f\u542f\u7528\u8d85\u91c7\u6837\u3002"

    const/high16 v5, 0x41580000    # 13.5f

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 668
    invoke-static {v10}, Lcom/vino/car3dwall/HudLayout;->applyWallpaper(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 669
    iget-object v0, v9, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    if-eqz v0, :cond_6

    move v12, v13

    .line 670
    :cond_6
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    if-eqz v12, :cond_7

    .line 671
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

    .line 670
    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 672
    iget-object v1, v9, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    if-eqz v12, :cond_8

    const-string v0, "\u8bbe\u4e3a\u52a8\u6001\u58c1\u7eb8"

    goto :goto_7

    :cond_8
    const-string v0, "\u5df2\u4f5c\u4e3a\u52a8\u6001\u58c1\u7eb8\u8fd0\u884c"

    .line 673
    :goto_7
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    if-eqz v12, :cond_9

    .line 674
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

    .line 672
    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    return-void
.end method

.method private drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V
    .locals 16

    move-object/from16 v0, p0

    .line 813
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v6

    const/high16 v4, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 814
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v1, v3, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41800000    # 16.0f

    add-float v10, v1, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x40b00000    # 5.5f

    add-float v11, v1, v2

    .line 815
    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v13

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v14

    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v12, 0x41800000    # 16.0f

    move-object/from16 v7, p1

    move-object/from16 v9, p3

    .line 814
    invoke-static/range {v7 .. v15}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 816
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 817
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 818
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 819
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 820
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 821
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p4 .. p4}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 822
    iget v1, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41c00000    # 24.0f

    sub-float/2addr v1, v4

    .line 823
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    const/high16 v3, 0x40800000    # 4.0f

    sub-float v8, v1, v3

    const/high16 v3, 0x40c00000    # 6.0f

    sub-float v9, v11, v3

    add-float v10, v1, v2

    .line 824
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, v11, v3

    .line 825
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

    .line 1103
    new-instance v2, Landroid/graphics/RectF;

    add-float/2addr p4, p2

    add-float/2addr p5, p3

    invoke-direct {v2, p2, p3, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1104
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41700000    # 15.0f

    const/4 v5, 0x0

    move-object v0, p1

    move v4, p7

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1105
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

    .line 678
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v5

    const/4 v6, 0x0

    const/high16 v4, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 679
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v1

    array-length v2, v7

    int-to-float v2, v2

    div-float/2addr v1, v2

    if-ltz v8, :cond_0

    .line 680
    array-length v2, v7

    if-ge v8, v2, :cond_0

    .line 681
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

    .line 683
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v13

    const/4 v14, 0x0

    const/high16 v12, 0x41400000    # 12.0f

    move-object/from16 v9, p1

    invoke-static/range {v9 .. v14}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    :cond_0
    const/4 v2, 0x0

    .line 685
    :goto_0
    array-length v4, v7

    if-ge v2, v4, :cond_3

    .line 686
    iget v4, v3, Landroid/graphics/RectF;->left:F

    int-to-float v5, v2

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float v12, v4, v5

    .line 687
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v11, v7, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    if-ne v2, v8, :cond_1

    .line 688
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v4

    goto :goto_1

    :cond_1
    invoke-static/range {p5 .. p5}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v4

    :goto_1
    move v15, v4

    if-ne v2, v8, :cond_2

    .line 689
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

    .line 687
    invoke-static/range {v9 .. v16}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private drawSettings(Landroid/graphics/Canvas;F)V
    .locals 13

    .line 575
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v6, v0, Lcom/vino/car3dwall/Desk;->night:Z

    .line 576
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 577
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v6}, Lcom/vino/car3dwall/UiTheme;->scrim(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x44340000    # 720.0f

    .line 578
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    move v3, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v9, v3

    .line 579
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 580
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41f00000    # 30.0f

    const/4 v5, 0x1

    move v4, v6

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move v10, v4

    .line 581
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v0, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41c00000    # 24.0f

    add-float/2addr v3, v0

    iget v0, v2, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42400000    # 48.0f

    add-float v4, v0, v2

    .line 582
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 581
    const-string v2, "\u58c1\u7eb8\u4e0e\u684c\u9762"

    const/high16 v5, 0x41c80000    # 25.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 583
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->closeRect(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 584
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 585
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 586
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 587
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 588
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 589
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 590
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    .line 591
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    sub-float v3, v0, v2

    move v4, v2

    sub-float v2, v1, v4

    add-float/2addr v0, v4

    add-float/2addr v4, v1

    .line 592
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v1, v3

    move v3, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 593
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v0, v3

    move v3, v1

    move v1, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 594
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

    .line 596
    invoke-static {p2, v12}, Lcom/vino/car3dwall/HudLayout;->tabRect(FI)Landroid/graphics/RectF;

    move-result-object v2

    .line 597
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->tab:I

    if-ne v1, v12, :cond_0

    move v6, v0

    goto :goto_1

    :cond_0
    move v6, v11

    :goto_1
    if-eqz v6, :cond_1

    .line 599
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->selected(Z)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 601
    :cond_1
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    move-object v0, v2

    aget-object v2, v8, v12

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    if-eqz v6, :cond_2

    .line 602
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v0

    goto :goto_2

    :cond_2
    invoke-static {v10}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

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

    .line 601
    invoke-static/range {v0 .. v7}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 604
    :cond_4
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v2, v2, Lcom/vino/car3dwall/Desk;->tab:I

    if-eq v2, v0, :cond_7

    const/4 v0, 0x2

    if-eq v2, v0, :cond_6

    const/4 v0, 0x3

    if-eq v2, v0, :cond_5

    .line 616
    invoke-direct {p0, p1, p2, v10}, Lcom/vino/car3dwall/Hud;->drawSceneTab(Landroid/graphics/Canvas;FZ)V

    return-void

    .line 612
    :cond_5
    invoke-direct {p0, p1, p2, v10}, Lcom/vino/car3dwall/Hud;->drawSystemTab(Landroid/graphics/Canvas;FZ)V

    return-void

    .line 609
    :cond_6
    invoke-direct {p0, p1, p2, v10}, Lcom/vino/car3dwall/Hud;->drawWidgetsTab(Landroid/graphics/Canvas;FZ)V

    return-void

    .line 606
    :cond_7
    invoke-direct {p0, p1, p2, v10}, Lcom/vino/car3dwall/Hud;->drawLookTab(Landroid/graphics/Canvas;FZ)V

    return-void
.end method

.method private drawSnowIcon(Landroid/graphics/Canvas;FFFI)V
    .locals 9

    .line 513
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 514
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 515
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const v1, 0x400ccccd    # 2.2f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 516
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 517
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p5, 0x0

    :goto_0
    const/4 v0, 0x3

    if-ge p5, v0, :cond_0

    int-to-double v2, p5

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    div-double/2addr v2, v4

    .line 520
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr v0, p4

    .line 521
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, p4

    sub-float v4, p2, v0

    sub-float v5, p3, v2

    add-float v6, p2, v0

    add-float v7, p3, v2

    .line 522
    iget-object v8, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_0
    move-object v3, p1

    .line 524
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, p2, p3, v1, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawSunIcon(Landroid/graphics/Canvas;FFFI)V
    .locals 10

    .line 497
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 498
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 499
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const v1, 0x400ccccd    # 2.2f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 500
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 501
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    const p5, 0x3f0ccccd    # 0.55f

    mul-float/2addr p5, p4

    .line 502
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p5, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 p5, 0x0

    :goto_0
    const/16 v0, 0x8

    if-ge p5, v0, :cond_0

    int-to-double v0, p5

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    div-double/2addr v0, v2

    .line 505
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 506
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v2, p4

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v3, v2, v1

    add-float v5, p2, v3

    mul-float/2addr v0, p4

    mul-float/2addr v1, v0

    add-float v6, p3, v1

    const v1, 0x3f9c28f6    # 1.22f

    mul-float/2addr v2, v1

    add-float v7, p2, v2

    mul-float/2addr v0, v1

    add-float v8, p3, v0

    .line 507
    iget-object v9, p0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private drawSystemTab(Landroid/graphics/Canvas;FZ)V
    .locals 13

    .line 795
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v11

    .line 796
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v4, v11, Landroid/graphics/RectF;->left:F

    iget v1, v11, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41900000    # 18.0f

    add-float v5, v1, v3

    .line 797
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v7

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v8

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 796
    const-string v3, "\u5e27\u7387\u7b56\u7565"

    const/high16 v6, 0x41700000    # 15.0f

    move-object v1, p1

    invoke-static/range {v1 .. v9}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v1, 0x42080000    # 34.0f

    .line 798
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

    .line 799
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v0, v11, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42cc0000    # 102.0f

    add-float v4, v0, v2

    .line 800
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 799
    const-string v2, "\u96e8\u96ea\u7c92\u5b50"

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    const/high16 v0, 0x42ec0000    # 118.0f

    .line 801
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

    .line 802
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v0, v11, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x43340000    # 180.0f

    add-float v4, v0, v2

    .line 803
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 802
    const-string v2, "\u81ea\u52a8\uff1a\u4ea4\u4e92\u65f6 60fps\uff0c\u9759\u6b62\u65f6 30fps\uff1b\u7c92\u5b50\u6863\u4f4d\u5f71\u54cd GPU \u8d1f\u8f7d\u3002"

    const/high16 v5, 0x41500000    # 13.0f

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 804
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->updateButton(F)Landroid/graphics/RectF;

    move-result-object v1

    const-string v2, "\u68c0\u67e5\u66f4\u65b0"

    invoke-direct {p0, p1, v1, v2, v12}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 805
    invoke-static {p2}, Lcom/vino/car3dwall/HudLayout;->diagnosticsButton(F)Landroid/graphics/RectF;

    move-result-object v1

    const-string v2, "\u8f66\u51b5\u8bca\u65ad"

    invoke-direct {p0, p1, v1, v2, v12}, Lcom/vino/car3dwall/Hud;->drawSecondaryAction(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 806
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->left:F

    iget v2, v11, Landroid/graphics/RectF;->bottom:F

    const/high16 v10, 0x41600000    # 14.0f

    sub-float v4, v2, v10

    .line 807
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 806
    const-string v2, "\u5c0f\u8fea\u684c\u9762 \u00b7 v0.1.6"

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 808
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v11, Landroid/graphics/RectF;->right:F

    iget v0, v11, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v0, v10

    .line 809
    invoke-static {v12}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v6

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v7

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    .line 808
    const-string v2, "com.kriszu"

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawTopTelemetry(Landroid/graphics/Canvas;FZ)V
    .locals 29

    move-object/from16 v0, p0

    .line 324
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 325
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v8

    .line 327
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->showStatus:Z

    const/high16 v11, 0x42200000    # 40.0f

    const/high16 v12, 0x41c00000    # 24.0f

    if-eqz v2, :cond_0

    .line 328
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    new-instance v15, Landroid/graphics/RectF;

    const/high16 v2, 0x42e00000    # 112.0f

    const/high16 v3, 0x42440000    # 49.0f

    invoke-direct {v15, v11, v12, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 331
    iget-object v14, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v17

    const/16 v18, 0x0

    const/high16 v16, 0x41500000    # 13.0f

    move-object/from16 v13, p1

    invoke-static/range {v13 .. v18}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 332
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const/high16 v7, 0x41480000    # 12.5f

    .line 333
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v9

    .line 332
    const-string v4, "\u79bb\u7ebf"

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v9}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 334
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->display()Landroid/graphics/Typeface;

    move-result-object v9

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v4, "\u79bb\u7ebf"

    const/high16 v5, 0x42200000    # 40.0f

    const/high16 v6, 0x42a60000    # 83.0f

    const/high16 v7, 0x42000000    # 32.0f

    invoke-static/range {v2 .. v10}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 336
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 339
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v25

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v26

    sget-object v27, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 338
    const-string v21, "\u672a\u8fde\u63a5\u8f66\u8f86"

    const/high16 v22, 0x42200000    # 40.0f

    const/high16 v23, 0x42ce0000    # 103.0f

    const/high16 v24, 0x41480000    # 12.5f

    move-object/from16 v19, p1

    move-object/from16 v20, v2

    invoke-static/range {v19 .. v27}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    :cond_0
    const/4 v2, 0x0

    const/4 v8, 0x0

    move v3, v2

    move v4, v3

    move v6, v4

    move v5, v8

    move v7, v5

    :goto_0
    const/4 v9, 0x4

    if-ge v3, v9, :cond_3

    .line 347
    invoke-virtual {v1, v3}, Lcom/vino/car3dwall/CarState;->hasPressure(I)Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object v9, v1, Lcom/vino/car3dwall/CarState;->pressure:[F

    aget v9, v9, v3

    add-float/2addr v5, v9

    add-int/lit8 v4, v4, 0x1

    .line 348
    :cond_1
    invoke-virtual {v1, v3}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v9

    if-eqz v9, :cond_2

    iget-object v9, v1, Lcom/vino/car3dwall/CarState;->temperature:[F

    aget v9, v9, v3

    add-float/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-lez v4, :cond_4

    int-to-float v1, v4

    div-float/2addr v5, v1

    goto :goto_1

    :cond_4
    move v5, v8

    :goto_1
    if-lez v6, :cond_5

    int-to-float v1, v6

    div-float/2addr v7, v1

    goto :goto_2

    :cond_5
    move v7, v8

    .line 352
    :goto_2
    const-string v1, "30 \u5e27"

    const-string v3, "60 \u5e27"

    const-string v10, "\u81ea\u52a8"

    filled-new-array {v10, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 353
    const-string v3, "\u6807\u51c6"

    const-string v10, "\u9ad8"

    const-string v13, "\u4f4e"

    filled-new-array {v13, v3, v10}, [Ljava/lang/String;

    move-result-object v3

    .line 354
    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v10, v10, Lcom/vino/car3dwall/Desk;->fpsMode:I

    const/4 v13, 0x2

    invoke-static {v13, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 355
    iget-object v14, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v14, v14, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 357
    const-string v15, "--"

    move/from16 v16, v2

    if-lez v4, :cond_6

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v17

    filled-new-array/range {v17 .. v17}, [Ljava/lang/Object;

    move-result-object v11

    move/from16 v17, v12

    const-string v12, "%.1f bar"

    invoke-static {v2, v12, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_6
    move/from16 v17, v12

    move-object v2, v15

    :goto_3
    if-lez v6, :cond_7

    .line 358
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    const-string v15, "%.0f\u00b0C"

    invoke-static {v11, v15, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    :cond_7
    iget v11, v0, Lcom/vino/car3dwall/Hud;->displayFps:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " fps"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 360
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v12, v12, Lcom/vino/car3dwall/Desk;->hd:Z

    if-eqz v12, :cond_8

    const-string v12, "\u9ad8\u6e05"

    goto :goto_4

    :cond_8
    const-string v12, "\u5e73\u8861"

    :goto_4
    filled-new-array {v2, v15, v11, v12}, [Ljava/lang/String;

    move-result-object v11

    .line 363
    const-string v2, " \u8f6e"

    if-lez v4, :cond_9

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "\u80ce\u538b \u00b7 "

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_5

    :cond_9
    const-string v12, "\u80ce\u538b \u00b7 \u6682\u65e0"

    :goto_5
    if-lez v6, :cond_a

    .line 364
    new-instance v15, Ljava/lang/StringBuilder;

    move/from16 v19, v13

    const-string v13, "\u80ce\u6e29 \u00b7 "

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :cond_a
    move/from16 v19, v13

    const-string v2, "\u80ce\u6e29 \u00b7 \u6682\u65e0"

    :goto_6
    aget-object v1, v1, v10

    aget-object v3, v3, v14

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u7c92\u5b50"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "\u5b9e\u65f6\u5e27\u7387"

    filled-new-array {v12, v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    if-lez v4, :cond_b

    .line 369
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->good(Z)I

    move-result v2

    goto :goto_7

    :cond_b
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v2

    :goto_7
    if-lez v6, :cond_c

    .line 370
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->good(Z)I

    move-result v3

    goto :goto_8

    :cond_c
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v3

    .line 371
    :goto_8
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v10

    .line 372
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v12

    filled-new-array {v2, v3, v10, v12}, [I

    move-result-object v10

    const/high16 v12, 0x3f800000    # 1.0f

    if-lez v4, :cond_d

    const v2, 0x3fe66666    # 1.8f

    sub-float/2addr v5, v2

    const v2, 0x3fb33333    # 1.4f

    div-float/2addr v5, v2

    const v2, 0x3e19999a    # 0.15f

    .line 375
    invoke-direct {v0, v5, v2, v12}, Lcom/vino/car3dwall/Hud;->clamp(FFF)F

    move-result v2

    goto :goto_9

    :cond_d
    move v2, v8

    :goto_9
    const/high16 v3, 0x42700000    # 60.0f

    if-lez v6, :cond_e

    div-float/2addr v7, v3

    const v4, 0x3d4ccccd    # 0.05f

    .line 376
    invoke-direct {v0, v7, v4, v12}, Lcom/vino/car3dwall/Hud;->clamp(FFF)F

    move-result v4

    goto :goto_a

    :cond_e
    move v4, v8

    :goto_a
    iget v5, v0, Lcom/vino/car3dwall/Hud;->displayFps:I

    int-to-float v5, v5

    div-float/2addr v5, v3

    .line 377
    invoke-direct {v0, v5, v8, v12}, Lcom/vino/car3dwall/Hud;->clamp(FFF)F

    move-result v3

    .line 378
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v5, Lcom/vino/car3dwall/Desk;->hd:Z

    if-eqz v5, :cond_f

    move v5, v12

    goto :goto_b

    :cond_f
    const v5, 0x3f3851ec    # 0.72f

    :goto_b
    new-array v13, v9, [F

    aput v2, v13, v16

    const/4 v2, 0x1

    aput v4, v13, v2

    aput v3, v13, v19

    const/4 v2, 0x3

    aput v5, v13, v2

    .line 380
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->showStatus:Z

    if-eqz v2, :cond_10

    const/high16 v2, 0x436c0000    # 236.0f

    move/from16 v18, v2

    goto :goto_c

    :cond_10
    const/high16 v18, 0x42200000    # 40.0f

    .line 381
    :goto_c
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->showWeather:Z

    if-eqz v2, :cond_11

    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41800000    # 16.0f

    goto :goto_d

    :cond_11
    const/high16 v2, 0x42000000    # 32.0f

    sub-float v2, p2, v2

    const/high16 v3, 0x41600000    # 14.0f

    :goto_d
    sub-float/2addr v2, v3

    sub-float v2, v2, v18

    const/high16 v3, 0x40800000    # 4.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x42a00000    # 80.0f

    .line 382
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v14

    move/from16 v15, v16

    :goto_e
    if-ge v15, v9, :cond_15

    int-to-float v2, v15

    mul-float/2addr v2, v14

    add-float v22, v18, v2

    if-lez v15, :cond_12

    .line 386
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 387
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 388
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 389
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41100000    # 9.0f

    sub-float v3, v22, v2

    const/high16 v6, 0x42b00000    # 88.0f

    .line 390
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41f00000    # 30.0f

    move v5, v3

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 392
    :cond_12
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v21, v11, v15

    const/high16 v3, 0x42fa0000    # 125.0f

    cmpl-float v3, v14, v3

    if-ltz v3, :cond_13

    const/high16 v3, 0x41b80000    # 23.0f

    goto :goto_f

    :cond_13
    const/high16 v3, 0x41a00000    # 20.0f

    :goto_f
    move/from16 v24, v3

    aget v25, v10, v15

    .line 393
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->display()Landroid/graphics/Typeface;

    move-result-object v26

    sget-object v27, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v23, 0x42680000    # 58.0f

    move-object/from16 v19, p1

    move-object/from16 v20, v2

    .line 392
    invoke-static/range {v19 .. v27}, Lcom/vino/car3dwall/UiTheme;->textNumeric(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    move/from16 v2, v22

    .line 394
    new-instance v4, Landroid/graphics/RectF;

    add-float v22, v2, v14

    sub-float v3, v22, v17

    const/high16 v5, 0x428a0000    # 69.0f

    const/high16 v6, 0x42940000    # 74.0f

    invoke-direct {v4, v2, v5, v3, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 395
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    move v7, v6

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v6

    move/from16 v16, v7

    const/4 v7, 0x0

    move/from16 v19, v5

    const/high16 v5, 0x40200000    # 2.5f

    move/from16 v28, v8

    move/from16 v9, v16

    move/from16 v12, v19

    move v8, v2

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 396
    aget v2, v13, v15

    cmpl-float v2, v2, v28

    if-lez v2, :cond_14

    .line 397
    new-instance v4, Landroid/graphics/RectF;

    sub-float v2, v14, v17

    aget v3, v13, v15

    mul-float/2addr v2, v3

    add-float/2addr v2, v8

    invoke-direct {v4, v8, v12, v2, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 398
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    aget v6, v10, v15

    const/4 v7, 0x0

    const/high16 v5, 0x40200000    # 2.5f

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 400
    :cond_14
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v21, v1, v15

    .line 401
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v25

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v26

    sget-object v27, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v23, 0x42ba0000    # 93.0f

    const/high16 v24, 0x41380000    # 11.5f

    move-object/from16 v19, p1

    move-object/from16 v20, v2

    move/from16 v22, v8

    .line 400
    invoke-static/range {v19 .. v27}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    add-int/lit8 v15, v15, 0x1

    move/from16 v8, v28

    const/4 v9, 0x4

    const/high16 v12, 0x3f800000    # 1.0f

    goto/16 :goto_e

    :cond_15
    return-void
.end method

.method private drawTyreOverlays(II)V
    .locals 13

    .line 1296
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->tyreLabelCount:I

    if-gtz v0, :cond_0

    goto/16 :goto_2

    .line 1299
    :cond_0
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v0

    const/16 v1, 0xbe2

    .line 1300
    invoke-static {v1}, Landroid/opengl/GLES30;->glEnable(I)V

    const/16 v2, 0x303

    const/4 v3, 0x1

    .line 1301
    invoke-static {v3, v2}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 1302
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v2}, Lcom/vino/car3dwall/GL$Program;->use()V

    const/4 v2, 0x0

    move v3, v2

    .line 1303
    :goto_0
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v4, v4, Lcom/vino/car3dwall/Desk;->tyreLabelCount:I

    if-ge v3, v4, :cond_5

    const/4 v4, 0x4

    if-ge v3, v4, :cond_5

    .line 1304
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->tyreVisible:[Z

    aget-boolean v5, v5, v3

    if-nez v5, :cond_1

    goto/16 :goto_1

    .line 1305
    :cond_1
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->tyreWheel:[I

    aget v5, v5, v3

    if-ltz v5, :cond_4

    const/4 v6, 0x3

    if-le v5, v6, :cond_2

    goto :goto_1

    .line 1307
    :cond_2
    invoke-direct {p0, v5}, Lcom/vino/car3dwall/Hud;->tyreLabelText(I)Ljava/lang/String;

    move-result-object v5

    .line 1308
    invoke-direct {p0, v3, v5, v0}, Lcom/vino/car3dwall/Hud;->ensureTyreTexture(ILjava/lang/String;F)V

    .line 1309
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    aget v5, v5, v3

    if-nez v5, :cond_3

    goto :goto_1

    .line 1310
    :cond_3
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->tyreW:[I

    aget v5, v5, v3

    .line 1311
    iget-object v6, p0, Lcom/vino/car3dwall/Hud;->tyreH:[I

    aget v6, v6, v3

    .line 1312
    iget-object v7, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v7, v7, Lcom/vino/car3dwall/Desk;->tyreX:[F

    aget v7, v7, v3

    int-to-float v8, v5

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v9, v8

    sub-float/2addr v7, v9

    .line 1313
    iget-object v9, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v9, v9, Lcom/vino/car3dwall/Desk;->tyreY:[F

    aget v9, v9, v3

    int-to-float v10, v6

    const/high16 v11, 0x40c00000    # 6.0f

    mul-float v12, v0, v11

    sub-float v12, v10, v12

    sub-float/2addr v9, v12

    sub-int v5, p1, v5

    int-to-float v5, v5

    sub-float/2addr v5, v11

    .line 1314
    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v11, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    sub-int v6, p2, v6

    int-to-float v6, v6

    sub-float/2addr v6, v11

    .line 1315
    invoke-static {v6, v9}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 1316
    iget-object v7, p0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    aget v7, v7, v3

    const/16 v9, 0xde1

    invoke-static {v9, v7}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 1317
    iget-object v7, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v9, "rect"

    invoke-virtual {v7, v9}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v7

    int-to-float v9, p1

    div-float/2addr v5, v9

    int-to-float v11, p2

    div-float/2addr v6, v11

    div-float/2addr v8, v9

    div-float/2addr v10, v11

    invoke-static {v7, v5, v6, v8, v10}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 1318
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v6, "opacity"

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v5, v6, v7}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    const/4 v5, 0x5

    .line 1319
    invoke-static {v5, v2, v4}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1321
    :cond_5
    invoke-static {v1}, Landroid/opengl/GLES30;->glDisable(I)V

    :cond_6
    :goto_2
    return-void
.end method

.method private drawTyres(Landroid/graphics/Canvas;F)V
    .locals 17

    move-object/from16 v0, p0

    .line 551
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v6, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 552
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v1, 0x43c00000    # 384.0f

    const/high16 v2, 0x43a50000    # 330.0f

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v5, 0x43440000    # 196.0f

    invoke-direct {v4, v3, v5, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 553
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v7, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    .line 554
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v1, v4, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41b00000    # 22.0f

    add-float v11, v1, v2

    iget v1, v4, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x42180000    # 38.0f

    add-float v12, v1, v3

    .line 555
    invoke-static {v6}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 554
    const-string v10, "\u80ce\u538b\u76d1\u6d4b"

    const/high16 v13, 0x41a00000    # 20.0f

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 557
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    if-nez v1, :cond_0

    .line 558
    const-string v1, "\u80ce\u538b\u6807\u6ce8\u5df2\u5173\u95ed\uff0c\u53ef\u5728\u201c\u7ec4\u4ef6\u201d\u4e2d\u91cd\u65b0\u5f00\u542f\u3002"

    goto :goto_0

    .line 559
    :cond_0
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 562
    const-string v1, "\u7b49\u5f85\u8bfb\u53d6\u80ce\u538b\uff1b\u6570\u503c\u5c06\u76f4\u63a5\u663e\u793a\u5728\u8f6e\u80ce\u4e0a\u3002"

    :goto_0
    move-object v10, v1

    .line 564
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v1, v4, Landroid/graphics/RectF;->left:F

    add-float v11, v1, v2

    iget v1, v4, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x428c0000    # 70.0f

    add-float v12, v1, v3

    .line 565
    invoke-static {v6}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v13, 0x41680000    # 14.5f

    move-object/from16 v8, p1

    .line 564
    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 566
    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v1, v4, Landroid/graphics/RectF;->left:F

    add-float v11, v1, v2

    iget v1, v4, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42c40000    # 98.0f

    add-float v12, v1, v2

    .line 567
    invoke-static {v6}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v15

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 566
    const-string v10, "\u62d6\u52a8\u8f66\u8f86\u65cb\u8f6c\u53ef\u67e5\u770b\u53e6\u4e00\u4fa7\u8f6e\u80ce"

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static/range {v8 .. v16}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawUploadPage(Landroid/graphics/Canvas;Lcom/vino/car3dwall/Reports;ZF)V
    .locals 19

    move-object/from16 v0, p0

    .line 1044
    invoke-virtual/range {p2 .. p2}, Lcom/vino/car3dwall/Reports;->preparedArchive()Lcom/vino/car3dwall/Journal$Archive;

    move-result-object v1

    .line 1045
    invoke-virtual/range {p2 .. p2}, Lcom/vino/car3dwall/Reports;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object v2

    iput-object v2, v0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    .line 1046
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    if-nez v1, :cond_0

    const-string v2, "\u6b63\u5728\u6574\u7406\u65e5\u5fd7\u2026"

    goto :goto_0

    :cond_0
    const-string v2, "\u4e0a\u4f20\u672c\u673a\u8bca\u65ad\u65e5\u5fd7\uff1f"

    :goto_0
    move-object v5, v2

    .line 1047
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v9

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v10

    const/high16 v6, 0x435e0000    # 222.0f

    const/high16 v7, 0x43240000    # 164.0f

    const/high16 v8, 0x41b80000    # 23.0f

    move-object/from16 v3, p1

    .line 1046
    invoke-static/range {v3 .. v10}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    if-eqz v1, :cond_1

    .line 1049
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    .line 1050
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v17

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v18

    .line 1049
    const-string v13, "\u5305\u542b\u8bbe\u5907\u3001\u6027\u80fd\u3001\u6388\u6743\u72b6\u6001\u53ca\u9519\u8bef\u8bb0\u5f55"

    const/high16 v14, 0x435e0000    # 222.0f

    const/high16 v15, 0x43580000    # 216.0f

    const/high16 v16, 0x41800000    # 16.0f

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v18}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1051
    iget-object v1, v1, Lcom/vino/car3dwall/Journal$Archive;->gzip:[B

    array-length v1, v1

    add-int/lit16 v1, v1, 0x3ff

    div-int/lit16 v1, v1, 0x400

    .line 1052
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6700\u8fd1\u4e24\u5c0f\u65f6\u4f7f\u7528\u8bb0\u5f55  \u00b7  \u538b\u7f29\u540e\u7ea6 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " KB"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1053
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v17

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v18

    const/high16 v15, 0x43820000    # 260.0f

    const/high16 v16, 0x41700000    # 15.0f

    .line 1052
    invoke-static/range {v11 .. v18}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1055
    :cond_1
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    sget-object v13, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->track(Z)I

    move-result v15

    const/16 v16, 0x0

    const/high16 v14, 0x41800000    # 16.0f

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v16}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    .line 1056
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    sget-object v1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    .line 1057
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v17

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v18

    .line 1056
    const-string v13, "\u53d6\u6d88"

    const/high16 v16, 0x41880000    # 17.0f

    invoke-static/range {v11 .. v18}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1058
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

.method private drawWeatherCard(Landroid/graphics/Canvas;FZ)V
    .locals 16

    move-object/from16 v0, p0

    .line 481
    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v3

    .line 482
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41b00000    # 22.0f

    const/4 v6, 0x0

    move-object/from16 v1, p1

    move/from16 v5, p3

    invoke-static/range {v1 .. v6}, Lcom/vino/car3dwall/UiTheme;->glass(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V

    move-object v6, v3

    .line 483
    iget v1, v6, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42180000    # 38.0f

    add-float/2addr v2, v1

    .line 484
    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    sub-float v3, v1, v3

    .line 485
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_0

    const/high16 v4, 0x41700000    # 15.0f

    .line 486
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v5

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSnowIcon(Landroid/graphics/Canvas;FFFI)V

    goto :goto_1

    .line 488
    :cond_0
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->warn(Z)I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v1

    :goto_0
    move v5, v1

    const/high16 v4, 0x41600000    # 14.0f

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawSunIcon(Landroid/graphics/Canvas;FFFI)V

    .line 490
    :goto_1
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->weatherTitle()Ljava/lang/String;

    move-result-object v9

    iget v1, v6, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42880000    # 68.0f

    add-float v10, v1, v2

    iget v1, v6, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x421c0000    # 39.0f

    add-float v11, v1, v3

    .line 491
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v13

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v14

    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v12, 0x41a00000    # 20.0f

    move-object/from16 v7, p1

    .line 490
    invoke-static/range {v7 .. v15}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 492
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->sceneStatusText()Ljava/lang/String;

    move-result-object v9

    iget v1, v6, Landroid/graphics/RectF;->left:F

    add-float v10, v1, v2

    iget v1, v6, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x427c0000    # 63.0f

    add-float v11, v1, v2

    .line 493
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v13

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v14

    sget-object v15, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v12, 0x41480000    # 12.5f

    .line 492
    invoke-static/range {v7 .. v15}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawWidgetsTab(Landroid/graphics/Canvas;FZ)V
    .locals 32

    move-object/from16 v0, p0

    move/from16 v6, p2

    .line 753
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->content(F)Landroid/graphics/RectF;

    move-result-object v1

    .line 754
    const-string v11, "\u5e95\u90e8 Dock"

    const-string v12, "\u80ce\u538b\u6807\u6ce8\uff08\u663e\u793a\u5728\u8f6e\u80ce\u4e0a\uff09"

    const-string v7, "\u65f6\u949f"

    const-string v8, "\u65e5\u671f"

    const-string v9, "\u8f66\u51b5\u72b6\u6001"

    const-string v10, "\u53f3\u4e0a\u89d2\u5929\u6c14"

    filled-new-array/range {v7 .. v12}, [Ljava/lang/String;

    move-result-object v2

    .line 755
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->showClock:Z

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v4, v4, Lcom/vino/car3dwall/Desk;->showDate:Z

    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v5, Lcom/vino/car3dwall/Desk;->showStatus:Z

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v7, v7, Lcom/vino/car3dwall/Desk;->showWeather:Z

    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v8, v8, Lcom/vino/car3dwall/Desk;->showDock:Z

    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v9, v9, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    const/4 v10, 0x6

    new-array v11, v10, [Z

    const/4 v12, 0x0

    aput-boolean v3, v11, v12

    const/4 v13, 0x1

    aput-boolean v4, v11, v13

    const/4 v3, 0x2

    aput-boolean v5, v11, v3

    const/4 v3, 0x3

    aput-boolean v7, v11, v3

    const/4 v3, 0x4

    aput-boolean v8, v11, v3

    const/4 v3, 0x5

    aput-boolean v9, v11, v3

    move v3, v12

    :goto_0
    const/high16 v7, 0x40a00000    # 5.0f

    if-ge v3, v10, :cond_0

    .line 757
    invoke-static {v6, v3}, Lcom/vino/car3dwall/HudLayout;->widgetRow(FI)Landroid/graphics/RectF;

    move-result-object v4

    .line 758
    iget-object v15, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    aget-object v16, v2, v3

    iget v5, v4, Landroid/graphics/RectF;->left:F

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float v18, v4, v7

    .line 759
    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v20

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v21

    sget-object v22, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v19, 0x41800000    # 16.0f

    move-object/from16 v14, p1

    move/from16 v17, v5

    .line 758
    invoke-static/range {v14 .. v22}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 760
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    invoke-static {v6, v3}, Lcom/vino/car3dwall/HudLayout;->widgetSwitch(FI)Landroid/graphics/RectF;

    move-result-object v5

    aget-boolean v7, v11, v3

    move/from16 v8, p3

    invoke-static {v14, v4, v5, v7, v8}, Lcom/vino/car3dwall/UiTheme;->toggle(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;ZZ)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    move-object/from16 v14, p1

    move/from16 v8, p3

    .line 762
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->p:Landroid/graphics/Paint;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget v5, v1, Landroid/graphics/RectF;->top:F

    const/high16 v9, 0x43920000    # 292.0f

    add-float v27, v5, v9

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->divider(Z)I

    move-result v28

    move-object/from16 v24, v2

    move/from16 v25, v3

    move/from16 v26, v4

    move-object/from16 v23, v14

    invoke-static/range {v23 .. v28}, Lcom/vino/car3dwall/UiTheme;->divider(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFI)V

    .line 763
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x439c0000    # 312.0f

    add-float v27, v1, v4

    .line 764
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->muted(Z)I

    move-result v29

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v30

    sget-object v31, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    .line 763
    const-string v25, "Dock \u6392\u5e8f"

    const/high16 v28, 0x41700000    # 15.0f

    move-object/from16 v23, p1

    move-object/from16 v24, v2

    move/from16 v26, v3

    invoke-static/range {v23 .. v31}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    move v9, v12

    .line 765
    :goto_1
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v1, v1

    if-ge v9, v1, :cond_3

    .line 766
    invoke-static {v6, v9}, Lcom/vino/car3dwall/HudLayout;->dockOrderRow(FI)Landroid/graphics/RectF;

    move-result-object v1

    .line 767
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->tp:Landroid/graphics/Paint;

    add-int/lit8 v10, v9, 0x1

    sget-object v3, Lcom/vino/car3dwall/Desk;->DOCK_NAMES:[Ljava/lang/String;

    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget v4, v4, v9

    aget-object v3, v3, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ".  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    iget v3, v1, Landroid/graphics/RectF;->left:F

    .line 768
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    add-float v27, v1, v7

    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v29

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->regular()Landroid/graphics/Typeface;

    move-result-object v30

    sget-object v31, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v28, 0x41700000    # 15.0f

    move-object/from16 v23, p1

    move-object/from16 v24, v2

    move/from16 v26, v3

    .line 767
    invoke-static/range {v23 .. v31}, Lcom/vino/car3dwall/UiTheme;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;Landroid/graphics/Paint$Align;)V

    .line 769
    invoke-static {v6, v9, v13}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    if-lez v9, :cond_1

    move v4, v13

    goto :goto_2

    :cond_1
    move v4, v12

    :goto_2
    const/4 v3, 0x1

    move-object/from16 v1, p1

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawArrowButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZZ)V

    .line 770
    invoke-static {v6, v9, v12}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v1, v1

    sub-int/2addr v1, v13

    if-ge v9, v1, :cond_2

    move v4, v13

    goto :goto_3

    :cond_2
    move v4, v12

    :goto_3
    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->drawArrowButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;ZZZ)V

    move-object/from16 v0, p0

    move/from16 v8, p3

    move v9, v10

    goto :goto_1

    :cond_3
    return-void
.end method

.method private ensureTyreTexture(ILjava/lang/String;F)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v2, v2, p3

    .line 1342
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->night:Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1343
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->tyreCache:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    aget v3, v3, p1

    if-eqz v3, :cond_0

    return-void

    .line 1346
    :cond_0
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->night:Z

    const/high16 v4, 0x41680000    # 14.5f

    mul-float v10, p3, v4

    .line 1348
    new-instance v4, Landroid/text/TextPaint;

    const/4 v13, 0x1

    invoke-direct {v4, v13}, Landroid/text/TextPaint;-><init>(I)V

    .line 1349
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1350
    invoke-virtual {v4, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    const/high16 v5, 0x42080000    # 34.0f

    mul-float v14, p3, v5

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, p3

    const/high16 v6, 0x43820000    # 260.0f

    mul-float v6, v6, p3

    .line 1355
    invoke-virtual {v4, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    cmpl-float v7, v7, v6

    if-lez v7, :cond_1

    .line 1356
    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v7

    invoke-direct {v0, v1, v6, v10, v7}, Lcom/vino/car3dwall/Hud;->truncate(Ljava/lang/String;FFLandroid/graphics/Typeface;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    move-object v7, v1

    const/high16 v1, 0x42fc0000    # 126.0f

    mul-float v1, v1, p3

    .line 1358
    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v1, v4

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float v4, v4, p3

    add-float/2addr v4, v14

    float-to-double v4, v4

    .line 1359
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 1360
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v15

    .line 1361
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v15}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1362
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v13}, Landroid/graphics/Paint;-><init>(I)V

    .line 1363
    new-instance v8, Landroid/graphics/RectF;

    int-to-float v9, v1

    const/4 v11, 0x0

    invoke-direct {v8, v11, v11, v9, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float v19, v14, v11

    .line 1364
    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v20

    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->cardStroke(Z)I

    move-result v21

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v8

    invoke-static/range {v16 .. v21}, Lcom/vino/car3dwall/UiTheme;->card(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FII)V

    mul-float v8, v9, v11

    .line 1365
    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->ink(Z)I

    move-result v11

    invoke-static {}, Lcom/vino/car3dwall/UiTheme;->medium()Landroid/graphics/Typeface;

    move-result-object v12

    move/from16 v9, v19

    invoke-static/range {v5 .. v12}, Lcom/vino/car3dwall/UiTheme;->centered(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/Typeface;)V

    .line 1366
    invoke-static {v6}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1367
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v5, 0x3fe66666    # 1.8f

    mul-float v5, v5, p3

    const/high16 v7, 0x3fc00000    # 1.5f

    .line 1368
    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1369
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1370
    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v5

    const/16 v7, 0xcc

    invoke-direct {v0, v5, v7}, Lcom/vino/car3dwall/Hud;->blendAlpha(II)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v5, v4

    const/high16 v7, 0x40c00000    # 6.0f

    mul-float v7, v7, p3

    sub-float/2addr v5, v7

    const/high16 v7, 0x40800000    # 4.0f

    mul-float v7, v7, p3

    sub-float v18, v5, v7

    move/from16 v17, v8

    move-object/from16 v19, v16

    move/from16 v16, v14

    move-object/from16 v14, v19

    move-object/from16 v19, v6

    move-object v6, v15

    move v15, v8

    .line 1373
    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v8, v19

    .line 1374
    invoke-static {v8}, Lcom/vino/car3dwall/UiTheme;->reset(Landroid/graphics/Paint;)V

    .line 1375
    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->accent(Z)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1376
    invoke-virtual {v14, v15, v5, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1377
    invoke-static {v3}, Lcom/vino/car3dwall/UiTheme;->cardElevated(Z)I

    move-result v3

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3fcccccd    # 1.6f

    mul-float v3, v3, p3

    .line 1378
    invoke-virtual {v14, v15, v5, v3, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1379
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    aget v3, v3, p1

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    .line 1380
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-static {v13, v3, v5}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 1382
    :cond_2
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    invoke-static {v6, v5, v5}, Lcom/vino/car3dwall/GL;->bitmap(Landroid/graphics/Bitmap;ZZ)I

    move-result v5

    aput v5, v3, p1

    .line 1383
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->tyreW:[I

    aput v1, v3, p1

    .line 1384
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->tyreH:[I

    aput v4, v1, p1

    .line 1385
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->tyreCache:[Ljava/lang/String;

    aput-object v2, v1, p1

    return-void
.end method

.method static plate(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    const-string p1, "plate.png"

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 109
    :cond_0
    const-string v0, "green.png"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 110
    const-string v1, "letters.png"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 111
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 112
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 113
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/16 v2, 0x8

    .line 114
    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_2

    .line 116
    const-string v5, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743cABCDEFGHJKLMNPQRSTUVWXYZ0123456789"

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gez v5, :cond_1

    goto :goto_1

    .line 118
    :cond_1
    rem-int/lit8 v6, v5, 0x8

    mul-int/lit16 v6, v6, 0x80

    .line 119
    div-int/lit8 v5, v5, 0x8

    mul-int/lit16 v5, v5, 0xc8

    .line 120
    aget v7, v3, v4

    const/4 v8, 0x2

    mul-int/2addr v7, v8

    .line 121
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 122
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

    .line 125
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

    .line 211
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

    .line 212
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 213
    :cond_1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    .line 214
    iput-object v1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    .line 216
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    if-nez v0, :cond_3

    .line 217
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    goto :goto_0

    .line 219
    :cond_3
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 221
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 222
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 223
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v0

    .line 224
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->vw(II)F

    move-result v1

    packed-switch p3, :pswitch_data_0

    .line 262
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 263
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawHome(Landroid/graphics/Canvas;F)V

    return-void

    .line 257
    :pswitch_0
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 258
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawRestorePill(Landroid/graphics/Canvas;F)V

    return-void

    .line 253
    :pswitch_1
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 254
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawPlateCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 249
    :pswitch_2
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 250
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawPaintCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 245
    :pswitch_3
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 246
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawDiagnosticsCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 241
    :pswitch_4
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 242
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawReportCard(Landroid/graphics/Canvas;F)V

    return-void

    .line 238
    :pswitch_5
    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p3, p1, p2}, Lcom/vino/car3dwall/Hud;->drawAnnouncementLayer(Landroid/graphics/Canvas;II)V

    return-void

    .line 235
    :pswitch_6
    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p3, p1, p2}, Lcom/vino/car3dwall/Hud;->drawNoticeLayer(Landroid/graphics/Canvas;II)V

    return-void

    .line 231
    :pswitch_7
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 232
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawTyres(Landroid/graphics/Canvas;F)V

    return-void

    .line 227
    :pswitch_8
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 228
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v1}, Lcom/vino/car3dwall/Hud;->drawSettings(Landroid/graphics/Canvas;F)V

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

.method private resolveMode(Z)I
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-nez v0, :cond_0

    const/4 p1, 0x3

    return p1

    .line 199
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

    .line 200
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

    .line 201
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_3

    const/4 p1, 0x6

    return p1

    .line 202
    :cond_3
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_4

    const/4 p1, 0x7

    return p1

    .line 203
    :cond_4
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v0, :cond_5

    const/16 p1, 0x8

    return p1

    .line 204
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

    .line 206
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

    .line 1405
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    return-object v1

    .line 1406
    :cond_0
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 1408
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 1409
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1410
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    invoke-virtual {v3, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1411
    :try_start_1
    invoke-static {v3, p2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v3, :cond_1

    .line 1412
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1414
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

    .line 1417
    :cond_2
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1418
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1419
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1420
    :try_start_3
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    invoke-static {p1, p2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, v2, v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_6

    .line 1421
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v1

    if-eqz p1, :cond_3

    .line 1419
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

    .line 1410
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

    .line 1423
    :catch_0
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    aput-object p2, p1, v0

    .line 1425
    :cond_6
    :goto_4
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    aget-object p1, p1, v0

    return-object p1
.end method

.method private truncate(Ljava/lang/String;FFLandroid/graphics/Typeface;)Ljava/lang/String;
    .locals 2

    .line 1397
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    .line 1398
    invoke-virtual {v0, p4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1399
    invoke-virtual {v0, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    if-nez p1, :cond_0

    .line 1400
    const-string p1, ""

    :cond_0
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {p1, v0, p2, p3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private tyreLabelText(I)Ljava/lang/String;
    .locals 5

    .line 1325
    const-string v0, "\u5de6\u540e"

    const-string v1, "\u53f3\u540e"

    const-string v2, "\u5de6\u524d"

    const-string v3, "\u53f3\u524d"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 1326
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 1328
    invoke-virtual {v1, p1}, Lcom/vino/car3dwall/CarState;->hasPressure(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1329
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v3, v1, Lcom/vino/car3dwall/CarState;->pressure:[F

    aget v3, v3, p1

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.1f bar"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1330
    invoke-virtual {v1, p1}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1331
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v1, v1, Lcom/vino/car3dwall/CarState;->temperature:[F

    aget v1, v1, p1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, " \u00b7 %.0f\u00b0C"

    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1333
    :cond_0
    invoke-virtual {v1, p1}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1334
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v1, v1, Lcom/vino/car3dwall/CarState;->temperature:[F

    aget v1, v1, p1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "%.0f\u00b0C"

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1336
    :cond_1
    const-string v2, "\u6682\u65e0\u80ce\u538b"

    .line 1338
    :cond_2
    :goto_0
    aget-object p1, v0, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "  "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private weekDay(I)Ljava/lang/String;
    .locals 7

    .line 319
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

    .line 320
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
    .locals 7

    .line 84
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->close()V

    .line 85
    iget v0, p0, Lcom/vino/car3dwall/Hud;->tex:I

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 86
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 88
    iput-object v3, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->thumbs:[Landroid/graphics/Bitmap;

    array-length v4, v0

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v0, v5

    if-eqz v6, :cond_1

    .line 91
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 93
    :cond_2
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->platePreviews:[Landroid/graphics/Bitmap;

    array-length v4, v0

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_4

    aget-object v6, v0, v5

    if-eqz v6, :cond_3

    .line 94
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    move v0, v2

    .line 96
    :goto_2
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    array-length v5, v4

    if-ge v0, v5, :cond_6

    .line 97
    aget v4, v4, v0

    if-eqz v4, :cond_5

    .line 98
    filled-new-array {v4}, [I

    move-result-object v4

    invoke-static {v1, v4, v2}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 99
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->tyreTex:[I

    aput v2, v4, v0

    .line 101
    :cond_5
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->tyreCache:[Ljava/lang/String;

    aput-object v3, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method

.method draw(IIZZ)V
    .locals 11

    .line 142
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    monitor-enter v0

    .line 143
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 144
    iget-wide v3, p0, Lcom/vino/car3dwall/Hud;->lastFrameMs:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    const/high16 v8, 0x3f800000    # 1.0f

    if-lez v7, :cond_0

    sub-long v3, v1, v3

    cmp-long v7, v3, v5

    if-lez v7, :cond_0

    const-wide/16 v9, 0xfa

    cmp-long v7, v3, v9

    if-gez v7, :cond_0

    const/high16 v7, 0x447a0000    # 1000.0f

    long-to-float v3, v3

    div-float/2addr v7, v3

    .line 148
    iget v3, p0, Lcom/vino/car3dwall/Hud;->measuredFps:F

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v3, v4

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v7, v4

    add-float/2addr v3, v7

    iput v3, p0, Lcom/vino/car3dwall/Hud;->measuredFps:F

    const/high16 v4, 0x42f00000    # 120.0f

    .line 149
    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v8, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, p0, Lcom/vino/car3dwall/Hud;->measuredFps:F

    .line 152
    :cond_0
    iput-wide v1, p0, Lcom/vino/car3dwall/Hud;->lastFrameMs:J

    .line 153
    iget-wide v3, p0, Lcom/vino/car3dwall/Hud;->lastFpsUpdateMs:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_1

    iput-wide v1, p0, Lcom/vino/car3dwall/Hud;->lastFpsUpdateMs:J

    .line 154
    :cond_1
    iget-wide v3, p0, Lcom/vino/car3dwall/Hud;->lastFpsUpdateMs:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x3e8

    cmp-long v3, v3, v5

    const/4 v4, 0x1

    if-ltz v3, :cond_2

    .line 155
    iget v3, p0, Lcom/vino/car3dwall/Hud;->measuredFps:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v5, 0x78

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/vino/car3dwall/Hud;->displayFps:I

    .line 156
    iput-wide v1, p0, Lcom/vino/car3dwall/Hud;->lastFpsUpdateMs:J

    .line 158
    :cond_2
    invoke-direct {p0, p4}, Lcom/vino/car3dwall/Hud;->resolveMode(Z)I

    move-result p4

    .line 159
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v1, v1, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    .line 163
    :cond_3
    iget v1, p0, Lcom/vino/car3dwall/Hud;->tex:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/4 v1, 0x0

    if-nez p4, :cond_4

    .line 164
    iget v3, p0, Lcom/vino/car3dwall/Hud;->displayFps:I

    iget v5, p0, Lcom/vino/car3dwall/Hud;->lastRenderedFps:I

    if-eq v3, v5, :cond_4

    move v3, v4

    goto :goto_0

    :cond_4
    move v3, v1

    .line 165
    :goto_0
    iget v5, p0, Lcom/vino/car3dwall/Hud;->mode:I

    if-ne v5, p4, :cond_5

    iget v5, p0, Lcom/vino/car3dwall/Hud;->revision:I

    iget-object v6, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v6, v6, Lcom/vino/car3dwall/Desk;->revision:I

    if-ne v5, v6, :cond_5

    iget-boolean v5, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    if-ne v5, p3, :cond_5

    iget v5, p0, Lcom/vino/car3dwall/Hud;->viewW:I

    if-ne v5, p1, :cond_5

    iget v5, p0, Lcom/vino/car3dwall/Hud;->viewH:I

    if-ne v5, p2, :cond_5

    if-eqz v3, :cond_8

    .line 168
    :cond_5
    iput p1, p0, Lcom/vino/car3dwall/Hud;->viewW:I

    .line 169
    iput p2, p0, Lcom/vino/car3dwall/Hud;->viewH:I

    .line 170
    iput p4, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 171
    iget-object p4, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget p4, p4, Lcom/vino/car3dwall/Desk;->revision:I

    iput p4, p0, Lcom/vino/car3dwall/Hud;->revision:I

    .line 172
    iput-boolean p3, p0, Lcom/vino/car3dwall/Hud;->viewer:Z

    const/4 p3, 0x0

    .line 173
    iput-object p3, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    .line 174
    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean p3, p3, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-nez p3, :cond_6

    const/4 p3, 0x3

    .line 175
    iput p3, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 177
    :cond_6
    iget p3, p0, Lcom/vino/car3dwall/Hud;->mode:I

    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Hud;->renderLayer(III)V

    .line 178
    iget p3, p0, Lcom/vino/car3dwall/Hud;->mode:I

    if-nez p3, :cond_7

    iget p3, p0, Lcom/vino/car3dwall/Hud;->displayFps:I

    iput p3, p0, Lcom/vino/car3dwall/Hud;->lastRenderedFps:I

    .line 179
    :cond_7
    iget p3, p0, Lcom/vino/car3dwall/Hud;->tex:I

    invoke-static {v2, p3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 180
    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-static {v2, v1, p3, v1}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 182
    :cond_8
    iget p3, p0, Lcom/vino/car3dwall/Hud;->mode:I

    const/4 p4, 0x0

    if-ne p3, v4, :cond_9

    iget-object p3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget p3, p3, Lcom/vino/car3dwall/Desk;->reveal:F

    invoke-static {v8, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-static {p4, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    goto :goto_1

    :cond_9
    move p3, v8

    :goto_1
    const v2, 0x3a83126f    # 0.001f

    cmpg-float v2, p3, v2

    if-gtz v2, :cond_a

    .line 183
    monitor-exit v0

    return-void

    .line 184
    :cond_a
    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v2}, Lcom/vino/car3dwall/GL$Program;->use()V

    const/16 v2, 0xbe2

    .line 185
    invoke-static {v2}, Landroid/opengl/GLES30;->glEnable(I)V

    const/16 v3, 0x303

    .line 186
    invoke-static {v4, v3}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 187
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v4, "rect"

    invoke-virtual {v3, v4}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3, p4, p4, v8, v8}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 188
    iget-object p4, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v3, "opacity"

    invoke-virtual {p4, v3, p3}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    const/4 p3, 0x5

    const/4 p4, 0x4

    .line 189
    invoke-static {p3, v1, p4}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 190
    invoke-static {v2}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 191
    iget p3, p0, Lcom/vino/car3dwall/Hud;->mode:I

    if-eqz p3, :cond_b

    const/4 p4, 0x2

    if-ne p3, p4, :cond_c

    .line 192
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Hud;->drawTyreOverlays(II)V

    .line 194
    :cond_c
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

    .line 130
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-nez v0, :cond_0

    goto :goto_0

    .line 131
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v0, v0, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-eqz v0, :cond_1

    .line 132
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->reported:Lcom/vino/car3dwall/Notice;

    if-eq v0, v1, :cond_1

    .line 133
    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->reported:Lcom/vino/car3dwall/Notice;

    .line 134
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/Announcements;->presented(Lcom/vino/car3dwall/Notice;)V

    .line 136
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->reveal:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 137
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/UploadConfirmation;->presented(J)V

    :cond_2
    :goto_0
    return-void
.end method
