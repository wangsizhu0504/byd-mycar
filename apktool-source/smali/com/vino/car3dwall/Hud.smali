.class final Lcom/vino/car3dwall/Hud;
.super Ljava/lang/Object;
.source "Hud.java"


# static fields
.field private static final CLOCK_LEFT:I = 0x22

.field private static final DOW:[Ljava/lang/String;

.field private static final GLYPHS:Ljava/lang/String; = "0123456789ADEFHIMNORSTUW:/"

.field private static final HUES:[I

.field private static final LIGHT:Landroid/graphics/Typeface;

.field private static final MEDIUM:Landroid/graphics/Typeface;

.field private static final WHITE:I = -0x70401

.field private static final WIDTH:[I


# instance fields
.field private accent:I

.field private announcement:Lcom/vino/car3dwall/Notice;

.field private final assets:Landroid/content/res/AssetManager;

.field private c:Landroid/graphics/Canvas;

.field private confirmation:Lcom/vino/car3dwall/UploadConfirmation;

.field private final d:Lcom/vino/car3dwall/Desk;

.field private fg:I

.field private final gl:Lcom/vino/car3dwall/GL$Program;

.field private final glyph:Landroid/graphics/Bitmap;

.field private final ink:Landroid/graphics/Paint;

.field private layer:Landroid/graphics/Bitmap;

.field loading:Lcom/vino/car3dwall/VehicleEntry;

.field private mode:I

.field private muted:I

.field private onPrimary:I

.field private final previews:[Landroid/graphics/Bitmap;

.field private primary:I

.field private reported:Lcom/vino/car3dwall/Notice;

.field private revision:I

.field private selected:I

.field private final sliders:I

.field private final tex:I

.field private track:I

.field private viewH:I

.field private viewW:I

.field private viewer:Z


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/16 v0, 0x1a

    .line 14
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/vino/car3dwall/Hud;->WIDTH:[I

    .line 15
    const-string v6, "FRI"

    const-string v7, "SAT"

    const-string v1, "SUN"

    const-string v2, "MON"

    const-string v3, "TUE"

    const-string v4, "WED"

    const-string v5, "THU"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Hud;->DOW:[Ljava/lang/String;

    .line 18
    const-string v0, "sans-serif-light"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Hud;->LIGHT:Landroid/graphics/Typeface;

    const-string v0, "sans-serif-medium"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Hud;->MEDIUM:Landroid/graphics/Typeface;

    const/4 v0, 0x7

    .line 306
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/vino/car3dwall/Hud;->HUES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x3e
        0x1a
        0x3d
        0x3d
        0x44
        0x3d
        0x3e
        0x3d
        0x3e
        0x3e
        0x54
        0x4c
        0x3d
        0x3c
        0x4b
        0x2
        0x5e
        0x4c
        0x56
        0x47
        0x43
        0x4c
        0x4b
        0x73
        0x15
        0x22
    .end array-data

    :array_1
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

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 21
    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->previews:[Landroid/graphics/Bitmap;

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 30
    iput v0, p0, Lcom/vino/car3dwall/Hud;->revision:I

    iput v0, p0, Lcom/vino/car3dwall/Hud;->mode:I

    .line 35
    iput-object p2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iput-object p1, p0, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    .line 36
    new-instance p2, Lcom/vino/car3dwall/GL$Program;

    const-string v0, "hud"

    invoke-direct {p2, p1, v0, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const/4 p2, 0x0

    .line 37
    invoke-static {p2}, Lcom/vino/car3dwall/GL;->texture(Z)I

    move-result p2

    iput p2, p0, Lcom/vino/car3dwall/Hud;->tex:I

    .line 38
    const-string p2, "clock.png"

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 39
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/vino/car3dwall/Hud;->glyph:Landroid/graphics/Bitmap;

    .line 40
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 41
    invoke-static {}, Lcom/vino/car3dwall/Hud;->makeSliders()I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Hud;->sliders:I

    return-void
.end method

.method private announcement(Lcom/vino/car3dwall/Announcements;)V
    .locals 17

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 397
    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result v9

    int-to-float v4, v9

    .line 398
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_0

    const v0, -0xeaddcb

    goto :goto_0

    :cond_0
    const v0, -0xa0704

    :goto_0
    move v6, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x44040000    # 528.0f

    const/high16 v5, 0x41d00000    # 26.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 399
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-object v0, v0, Lcom/vino/car3dwall/Notice;->level:Ljava/lang/String;

    const-string v1, "info"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, v7, Lcom/vino/car3dwall/Hud;->accent:I

    :goto_1
    move v5, v0

    goto :goto_2

    :cond_1
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_2

    const/16 v0, -0x2c66

    goto :goto_1

    :cond_2
    const v0, -0x6cb600

    goto :goto_1

    .line 400
    :goto_2
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Hud;->MEDIUM:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 401
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v1, 0x41b80000    # 23.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 402
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-object v0, v0, Lcom/vino/car3dwall/Notice;->title:Ljava/lang/String;

    new-instance v1, Landroid/text/TextPaint;

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Notice;->forced:Z

    if-eqz v2, :cond_3

    const/high16 v2, 0x43eb0000    # 470.0f

    goto :goto_3

    :cond_3
    const v2, 0x43d48000    # 425.0f

    :goto_3
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v1, v2, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 403
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41b80000    # 23.0f

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v3, 0x42240000    # 41.0f

    move-object/from16 v0, p0

    .line 402
    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 404
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 405
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Notice;->forced:Z

    const/high16 v10, 0x40000000    # 2.0f

    if-nez v0, :cond_4

    const/high16 v5, 0x41900000    # 18.0f

    .line 406
    iget v6, v7, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v1, 0x43eb0000    # 470.0f

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x42100000    # 36.0f

    const/high16 v4, 0x42100000    # 36.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 407
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget v1, v7, Lcom/vino/car3dwall/Hud;->muted:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 408
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v5, 0x42340000    # 45.0f

    iget-object v6, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v2, 0x43f10000    # 482.0f

    const/high16 v3, 0x42040000    # 33.0f

    const/high16 v4, 0x43f70000    # 494.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v11, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v15, 0x42340000    # 45.0f

    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v12, 0x43f70000    # 494.0f

    const/high16 v13, 0x42040000    # 33.0f

    const/high16 v14, 0x43f10000    # 482.0f

    move-object/from16 v16, v0

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 411
    :cond_4
    iget-object v0, v8, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    .line 412
    iget-object v0, v8, Lcom/vino/car3dwall/Announcements;->image:Landroid/graphics/Bitmap;

    .line 413
    sget-object v1, Lcom/vino/car3dwall/Announcements;->IMAGE:Landroid/graphics/RectF;

    .line 414
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 415
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    div-float/2addr v2, v10

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    div-float/2addr v3, v10

    .line 416
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x43840000    # 264.0f

    sub-float v6, v5, v2

    const/high16 v10, 0x432e0000    # 174.0f

    sub-float v11, v10, v3

    add-float/2addr v2, v5

    add-float/2addr v3, v10

    invoke-direct {v4, v6, v11, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/16 v0, 0x11e

    goto :goto_4

    :cond_5
    const/16 v0, 0x4c

    .line 419
    :goto_4
    new-instance v10, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v10, v1}, Landroid/text/TextPaint;-><init>(I)V

    .line 420
    iget v1, v7, Lcom/vino/car3dwall/Hud;->fg:I

    invoke-virtual {v10, v1}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v11, 0x41900000    # 18.0f

    invoke-virtual {v10, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 421
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-object v1, v1, Lcom/vino/car3dwall/Notice;->body:Ljava/lang/String;

    .line 422
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x1d8

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v10, v3}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x3f800000    # 1.0f

    .line 423
    invoke-virtual {v1, v2, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v1

    .line 424
    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-object v2, v2, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-nez v2, :cond_6

    const/16 v2, 0x18

    goto :goto_5

    :cond_6
    const/16 v2, 0x5a

    :goto_5
    sub-int v2, v9, v2

    .line 425
    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v3

    sub-int v5, v2, v0

    sub-int/2addr v3, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    iput v3, v8, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    .line 426
    iget v3, v8, Lcom/vino/car3dwall/Announcements;->scroll:F

    iget v4, v8, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, v8, Lcom/vino/car3dwall/Announcements;->scroll:F

    .line 427
    iget-object v3, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    iget-object v3, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/16 v4, 0x1c

    const/16 v6, 0x1f4

    invoke-virtual {v3, v4, v0, v6, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 428
    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    int-to-float v0, v0

    iget v3, v8, Lcom/vino/car3dwall/Announcements;->scroll:F

    sub-float v3, v0, v3

    const/high16 v12, 0x41e00000    # 28.0f

    invoke-virtual {v2, v12, v3}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v1, v2}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 429
    iget v2, v8, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7

    int-to-float v2, v5

    mul-float v3, v2, v2

    .line 430
    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v4, v3, v1

    sub-float/2addr v2, v4

    .line 431
    iget v1, v8, Lcom/vino/car3dwall/Announcements;->scroll:F

    mul-float/2addr v2, v1

    iget v1, v8, Lcom/vino/car3dwall/Announcements;->maxScroll:F

    div-float/2addr v2, v1

    add-float/2addr v2, v0

    const/high16 v5, 0x3fc00000    # 1.5f

    iget v6, v7, Lcom/vino/car3dwall/Hud;->muted:I

    const v1, 0x43fe8000    # 509.0f

    const/high16 v3, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 433
    :cond_7
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-object v0, v0, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 434
    invoke-virtual {v10, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 435
    new-instance v0, Landroid/graphics/RectF;

    add-int/lit8 v1, v9, -0x4a

    int-to-float v1, v1

    add-int/lit8 v9, v9, -0x16

    int-to-float v2, v9

    const/high16 v3, 0x43fa0000    # 500.0f

    invoke-direct {v0, v12, v1, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    iget-object v1, v1, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    const/high16 v2, 0x43d70000    # 430.0f

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v10, v2, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 436
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 435
    invoke-direct {v7, v0, v1}, Lcom/vino/car3dwall/Hud;->primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method private box(FFFFFI)V
    .locals 9

    .line 229
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 230
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-float v4, p1, p3

    add-float v5, p2, p4

    iget-object v8, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move v2, p1

    move v3, p2

    move v6, p5

    move v7, p5

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private center(Ljava/lang/String;FFFI)V
    .locals 7

    .line 226
    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    return-void
.end method

.method private clock()V
    .locals 14

    .line 165
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x7

    .line 166
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 167
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v3, v3, Lcom/vino/car3dwall/Desk;->theme:I

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->night:Z

    if-nez v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    if-eqz v3, :cond_1

    const v5, -0xe9d0b7

    goto :goto_1

    :cond_1
    const v5, -0x70401

    :goto_1
    move v11, v5

    .line 169
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 170
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/16 v6, 0xb

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0xc

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%02d:%02d"

    invoke-static {v5, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x3f8f5c29    # 1.12f

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {p0, v5, v7, v6}, Lcom/vino/car3dwall/Hud;->line(Ljava/lang/String;FF)F

    .line 171
    sget-object v5, Lcom/vino/car3dwall/Hud;->DOW:[Ljava/lang/String;

    aget-object v5, v5, v1

    const/high16 v6, 0x43160000    # 150.0f

    const v8, 0x3f666666    # 0.9f

    invoke-direct {p0, v5, v6, v8}, Lcom/vino/car3dwall/Hud;->line(Ljava/lang/String;FF)F

    move-result v5

    .line 172
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x2

    invoke-virtual {v0, v13}, Ljava/util/Calendar;->get(I)I

    move-result v8

    add-int/2addr v8, v2

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x5

    invoke-virtual {v0, v8}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v6, 0x43890000    # 274.0f

    const v8, 0x3f6147ae    # 0.88f

    invoke-direct {p0, v0, v6, v8}, Lcom/vino/car3dwall/Hud;->line(Ljava/lang/String;FF)F

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "\u5468"

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "\u65e5\u4e00\u4e8c\u4e09\u56db\u4e94\u516d"

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-float v8, v5, v7

    const/high16 v10, 0x42180000    # 38.0f

    sget-object v12, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v9, 0x43320000    # 178.0f

    move-object v6, p0

    move-object v7, v0

    invoke-direct/range {v6 .. v12}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 175
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 176
    new-instance v1, Landroid/graphics/BlurMaskFilter;

    const/high16 v5, 0x40e00000    # 7.0f

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v1, v5, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 177
    new-array v1, v13, [I

    .line 178
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v5, v0, v1}, Landroid/graphics/Bitmap;->extractAlpha(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;

    move-result-object v5

    const/4 v6, 0x0

    .line 179
    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    if-eqz v3, :cond_2

    const v3, 0x60f5fbff

    goto :goto_2

    :cond_2
    const v3, -0x2ffbebd4

    .line 180
    :goto_2
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 181
    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->DST_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 182
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    aget v4, v1, v4

    int-to-float v4, v4

    aget v1, v1, v2

    add-int/2addr v1, v13

    int-to-float v1, v1

    invoke-virtual {v3, v5, v4, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 183
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method private colorEditor(Lcom/vino/car3dwall/Paints$Editor;)V
    .locals 32

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 353
    iget-object v9, v8, Lcom/vino/car3dwall/Paints$Editor;->hsv:[F

    const/4 v10, 0x0

    .line 354
    aget v0, v9, v10

    const/4 v1, 0x3

    new-array v1, v1, [F

    aput v0, v1, v10

    const/4 v11, 0x1

    const/high16 v12, 0x3f800000    # 1.0f

    aput v12, v1, v11

    const/4 v13, 0x2

    aput v12, v1, v13

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v20

    .line 355
    iget-object v0, v8, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget v0, v0, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const/high16 v1, -0x1000000

    or-int v22, v0, v1

    .line 358
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const/16 v19, -0x1

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v15, 0x41e00000    # 28.0f

    const/16 v16, 0x0

    const/high16 v17, 0x43d00000    # 416.0f

    const/16 v18, 0x0

    move-object v14, v1

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/16 v0, 0x8c

    int-to-float v15, v0

    const/16 v0, 0x66

    int-to-float v14, v0

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x70401

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v3, 0x43c20000    # 388.0f

    move-object/from16 v0, p0

    move v2, v15

    move v4, v14

    .line 359
    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 360
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const/16 v2, 0xf2

    int-to-float v6, v2

    const/high16 v20, -0x1000000

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    move/from16 v23, v14

    move-object v14, v1

    move v3, v15

    move v15, v2

    move/from16 v16, v3

    move/from16 v18, v6

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v14, -0x70401

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v4, 0x43c20000    # 388.0f

    move-object/from16 v0, p0

    move v2, v3

    move v3, v4

    move/from16 v4, v23

    move v15, v6

    move v6, v14

    .line 361
    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 362
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    sget-object v29, Lcom/vino/car3dwall/Hud;->HUES:[I

    const/16 v30, 0x0

    sget-object v31, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v25, 0x41e00000    # 28.0f

    const/16 v26, 0x0

    const/high16 v27, 0x43d00000    # 416.0f

    const/16 v28, 0x0

    move-object/from16 v24, v1

    invoke-direct/range {v24 .. v31}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0x70401

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v2, 0x43840000    # 264.0f

    const/high16 v3, 0x43c20000    # 388.0f

    const/high16 v4, 0x41e00000    # 28.0f

    move-object/from16 v0, p0

    .line 363
    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 364
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 365
    aget v0, v9, v11

    const/high16 v1, 0x43c20000    # 388.0f

    mul-float/2addr v0, v1

    const/high16 v2, 0x41e00000    # 28.0f

    add-float/2addr v0, v2

    aget v3, v9, v13

    mul-float v14, v23, v3

    sub-float v6, v15, v14

    aget v3, v9, v10

    mul-float/2addr v3, v1

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v3, v1

    add-float/2addr v3, v2

    .line 366
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 367
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v2, -0x5af4ecde

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 368
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {v1, v0, v6, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v5, 0x438b0000    # 278.0f

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v1, v3, v5, v9, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 369
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v2, 0x40266666    # 2.6f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 370
    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v6, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v1, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v3, v5, v9, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 371
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 372
    invoke-virtual/range {p1 .. p1}, Lcom/vino/car3dwall/Paints$Editor;->hex()Ljava/lang/String;

    move-result-object v9

    const/high16 v4, 0x41b00000    # 22.0f

    .line 373
    iget v5, v7, Lcom/vino/car3dwall/Hud;->muted:I

    const-string v1, "#"

    const/high16 v2, 0x421c0000    # 39.0f

    const v3, 0x43a78000    # 335.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    move v13, v10

    :goto_0
    const/4 v0, 0x6

    if-ge v13, v0, :cond_3

    .line 375
    iget v0, v8, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    if-ne v13, v0, :cond_0

    move v14, v11

    goto :goto_1

    :cond_0
    move v14, v10

    :goto_1
    mul-int/lit8 v15, v13, 0x2c

    add-int/lit8 v0, v15, 0x3a

    int-to-float v1, v0

    if-eqz v14, :cond_1

    .line 376
    iget v0, v7, Lcom/vino/car3dwall/Hud;->primary:I

    goto :goto_2

    :cond_1
    iget v0, v7, Lcom/vino/car3dwall/Hud;->track:I

    :goto_2
    move v6, v0

    const/high16 v2, 0x439d0000    # 314.0f

    const/high16 v3, 0x42200000    # 40.0f

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v5, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    add-int/lit8 v6, v13, 0x1

    .line 377
    invoke-virtual {v9, v13, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v15, v15, 0x4e

    int-to-float v2, v15

    if-eqz v14, :cond_2

    iget v0, v7, Lcom/vino/car3dwall/Hud;->onPrimary:I

    goto :goto_3

    :cond_2
    iget v0, v7, Lcom/vino/car3dwall/Hud;->fg:I

    :goto_3
    move v5, v0

    const v3, 0x43a78000    # 335.0f

    const/high16 v4, 0x41a80000    # 21.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    move v13, v6

    goto :goto_0

    :cond_3
    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v5, 0x41400000    # 12.0f

    const v1, 0x43a68000    # 333.0f

    const/high16 v2, 0x439d0000    # 314.0f

    const/high16 v3, 0x42a60000    # 83.0f

    move-object/from16 v0, p0

    move/from16 v6, v22

    .line 379
    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 380
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v6, 0x55586470

    const v1, 0x43a68000    # 333.0f

    move-object/from16 v0, p0

    .line 381
    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 382
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_4
    const/16 v0, 0x10

    if-ge v10, v0, :cond_4

    .line 384
    rem-int/lit8 v0, v10, 0x8

    mul-int/lit8 v0, v0, 0x31

    add-int/lit8 v8, v0, 0x31

    div-int/lit8 v1, v10, 0x8

    mul-int/lit8 v1, v1, 0x35

    add-int/lit16 v9, v1, 0x189

    add-int/lit8 v0, v0, 0x1c

    int-to-float v2, v0

    add-int/lit16 v1, v1, 0x172

    int-to-float v3, v1

    const/high16 v5, 0x41400000    # 12.0f

    .line 385
    iget v6, v7, Lcom/vino/car3dwall/Hud;->selected:I

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v11, 0x42380000    # 46.0f

    move-object/from16 v0, p0

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v11

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    add-int/lit8 v6, v10, 0x1

    .line 386
    const-string v0, "0123456789ABCDEF"

    invoke-virtual {v0, v10, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    int-to-float v2, v8

    int-to-float v3, v9

    const/high16 v4, 0x41980000    # 19.0f

    iget v5, v7, Lcom/vino/car3dwall/Hud;->fg:I

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    move v10, v6

    goto :goto_4

    :cond_4
    return-void
.end method

.method private diagnostics(Lcom/vino/car3dwall/CarState;)V
    .locals 15

    move-object v7, p0

    move-object/from16 v8, p1

    .line 595
    const-string v0, "\u8f66\u51b5\u8ba2\u9605"

    const-string v1, "\u6709\u6548\u5b57\u6bb5"

    const-string v2, "UiPlus \u5bbf\u4e3b"

    const-string v3, "\u53ea\u8bfb\u6388\u6743"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v9

    .line 596
    iget-object v0, v8, Lcom/vino/car3dwall/CarState;->host:Ljava/lang/String;

    iget-object v1, v8, Lcom/vino/car3dwall/CarState;->access:Ljava/lang/String;

    iget-object v2, v8, Lcom/vino/car3dwall/CarState;->stream:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v8, Lcom/vino/car3dwall/CarState;->count:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/vino/car3dwall/Readings;->count()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v10

    const/high16 v5, 0x41900000    # 18.0f

    .line 598
    iget v6, v7, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v1, 0x41b00000    # 22.0f

    const/high16 v2, 0x42a60000    # 83.0f

    const/high16 v3, 0x43c80000    # 400.0f

    const/high16 v4, 0x437e0000    # 254.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    const/4 v0, 0x0

    move v11, v0

    :cond_0
    :goto_0
    const/4 v12, 0x4

    if-ge v11, v12, :cond_2

    mul-int/lit8 v13, v11, 0x3e

    add-int/lit8 v0, v13, 0x6f

    .line 601
    aget-object v1, v9, v11

    int-to-float v14, v0

    iget v5, v7, Lcom/vino/car3dwall/Hud;->muted:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x42200000    # 40.0f

    const/high16 v4, 0x41880000    # 17.0f

    move-object v0, p0

    move v3, v14

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 602
    aget-object v1, v10, v11

    iget v5, v7, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x43c90000    # 402.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    add-int/lit8 v11, v11, 0x1

    if-ge v11, v12, :cond_0

    add-int/lit16 v13, v13, 0x8e

    int-to-float v2, v13

    .line 603
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_1

    const v0, 0x24ffffff

    goto :goto_1

    :cond_1
    const v0, 0x1910243a

    :goto_1
    move v6, v0

    const/high16 v1, 0x42200000    # 40.0f

    const/high16 v3, 0x43b50000    # 362.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    goto :goto_0

    .line 605
    :cond_2
    iget-boolean v8, v8, Lcom/vino/car3dwall/CarState;->canRequest:Z

    if-eqz v8, :cond_3

    const/16 v0, 0x76

    goto :goto_2

    :cond_3
    const/16 v0, 0xba

    :goto_2
    int-to-float v9, v0

    const/high16 v5, 0x41700000    # 15.0f

    .line 607
    iget v6, v7, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v1, 0x41c00000    # 24.0f

    const/high16 v2, 0x43c50000    # 394.0f

    const/high16 v4, 0x425c0000    # 55.0f

    move-object v0, p0

    move v3, v9

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v9, v0

    const/high16 v0, 0x41c00000    # 24.0f

    add-float v2, v9, v0

    const/high16 v4, 0x41800000    # 16.0f

    .line 608
    iget v5, v7, Lcom/vino/car3dwall/Hud;->fg:I

    const-string v1, "\u91cd\u65b0\u68c0\u6d4b"

    const v3, 0x43d28000    # 421.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    if-eqz v8, :cond_4

    const/high16 v0, 0x43180000    # 152.0f

    goto :goto_3

    :cond_4
    const/high16 v0, 0x435e0000    # 222.0f

    :goto_3
    move v1, v0

    if-eqz v8, :cond_5

    const/high16 v0, 0x42ec0000    # 118.0f

    goto :goto_4

    :cond_5
    const/high16 v0, 0x43460000    # 198.0f

    :goto_4
    move v3, v0

    if-eqz v8, :cond_6

    .line 609
    iget v0, v7, Lcom/vino/car3dwall/Hud;->track:I

    goto :goto_5

    :cond_6
    iget v0, v7, Lcom/vino/car3dwall/Hud;->primary:I

    :goto_5
    move v6, v0

    const/high16 v2, 0x43c50000    # 394.0f

    const/high16 v4, 0x425c0000    # 55.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    if-eqz v8, :cond_7

    const/high16 v0, 0x43530000    # 211.0f

    goto :goto_6

    :cond_7
    const v0, 0x43a08000    # 321.0f

    :goto_6
    move v2, v0

    if-eqz v8, :cond_8

    .line 610
    iget v0, v7, Lcom/vino/car3dwall/Hud;->fg:I

    goto :goto_7

    :cond_8
    iget v0, v7, Lcom/vino/car3dwall/Hud;->onPrimary:I

    :goto_7
    move v5, v0

    const-string v1, "\u4e0a\u4f20\u65e5\u5fd7"

    const v3, 0x43d28000    # 421.0f

    const/high16 v4, 0x41800000    # 16.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    if-eqz v8, :cond_9

    const/high16 v5, 0x41700000    # 15.0f

    .line 612
    iget v6, v7, Lcom/vino/car3dwall/Hud;->primary:I

    const/high16 v1, 0x438c0000    # 280.0f

    const/high16 v2, 0x43c50000    # 394.0f

    const/high16 v3, 0x430c0000    # 140.0f

    const/high16 v4, 0x425c0000    # 55.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 613
    iget v5, v7, Lcom/vino/car3dwall/Hud;->onPrimary:I

    const-string v1, "\u6388\u6743\u8bfb\u53d6\u8f66\u51b5"

    const/high16 v2, 0x43af0000    # 350.0f

    const v3, 0x43d28000    # 421.0f

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    :cond_9
    return-void
.end method

.method private footerAction(Ljava/lang/String;I)V
    .locals 10

    const/16 v0, 0x18c

    int-to-float v3, v0

    int-to-float v0, p2

    .line 587
    iget v6, p0, Lcom/vino/car3dwall/Hud;->accent:I

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v5, 0x41800000    # 16.0f

    move-object v1, p0

    move-object v2, p1

    move v4, v0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 588
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v1, 0x3fd9999a    # 1.7f

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 589
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/16 p1, 0x199

    int-to-float p1, p1

    add-int/lit8 v1, p2, -0x5

    int-to-float v6, v1

    const/16 v1, 0x19e

    int-to-float v1, v1

    iget-object v9, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move v5, p1

    move v7, v1

    move v8, v0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 590
    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 p2, p2, 0x5

    int-to-float v8, p2

    iget-object v9, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move v5, v1

    move v6, v0

    move v7, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 591
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method private keyboard()V
    .locals 13

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_2

    mul-int/lit8 v2, v1, 0x31

    add-int/lit8 v3, v2, 0x1b

    int-to-float v5, v3

    .line 688
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v3, v3, Lcom/vino/car3dwall/Desk;->cursor:I

    if-ne v1, v3, :cond_0

    iget v3, p0, Lcom/vino/car3dwall/Hud;->primary:I

    goto :goto_1

    :cond_0
    iget v3, p0, Lcom/vino/car3dwall/Hud;->track:I

    :goto_1
    move v10, v3

    const/high16 v6, 0x42c60000    # 99.0f

    const/high16 v7, 0x42340000    # 45.0f

    const/high16 v8, 0x42500000    # 52.0f

    const/high16 v9, 0x41200000    # 10.0f

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 689
    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v3, v3, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/high16 v3, 0x42460000    # 49.5f

    int-to-float v2, v2

    add-float v7, v2, v3

    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v2, v2, Lcom/vino/car3dwall/Desk;->cursor:I

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcom/vino/car3dwall/Hud;->onPrimary:I

    goto :goto_2

    :cond_1
    iget v1, p0, Lcom/vino/car3dwall/Hud;->fg:I

    :goto_2
    move v10, v1

    const/high16 v8, 0x42fa0000    # 125.0f

    const/high16 v9, 0x41b00000    # 22.0f

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    move v1, v4

    goto :goto_0

    .line 691
    :cond_2
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->keys()Ljava/lang/String;

    move-result-object v1

    move v2, v0

    .line 692
    :goto_3
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 693
    rem-int/lit8 v3, v2, 0x7

    mul-int/lit8 v3, v3, 0x39

    add-int/lit8 v3, v3, 0x18

    div-int/lit8 v4, v2, 0x7

    mul-int/lit8 v4, v4, 0x36

    add-int/lit16 v5, v4, 0xb9

    int-to-float v3, v3

    int-to-float v8, v5

    const/high16 v11, 0x41200000    # 10.0f

    .line 694
    iget v12, p0, Lcom/vino/car3dwall/Hud;->selected:I

    const/high16 v9, 0x424c0000    # 51.0f

    const/high16 v10, 0x423c0000    # 47.0f

    move-object v6, p0

    move v7, v3

    invoke-direct/range {v6 .. v12}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    add-int/lit8 v5, v2, 0x1

    .line 695
    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const/high16 v2, 0x41cc0000    # 25.5f

    add-float v8, v3, v2

    add-int/lit16 v4, v4, 0xd0

    int-to-float v9, v4

    const/high16 v10, 0x41a00000    # 20.0f

    iget v11, p0, Lcom/vino/car3dwall/Hud;->fg:I

    invoke-direct/range {v6 .. v11}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    move v2, v5

    goto :goto_3

    .line 697
    :cond_3
    sget-object v1, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    sget-object v2, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v3, v3, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_4

    const/4 v0, 0x1

    :cond_4
    const-string v3, "\u5b8c\u6210"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/vino/car3dwall/Hud;->pairedButtons(Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    return-void
.end method

.method private line(Ljava/lang/String;FF)F
    .locals 10

    const/4 v0, 0x0

    .line 156
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x37

    if-ne v1, v2, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    :goto_0
    int-to-float v1, v1

    mul-float/2addr v1, p3

    const/high16 v2, 0x42080000    # 34.0f

    sub-float/2addr v2, v1

    .line 157
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 158
    const-string v1, "0123456789ADEFHIMNORSTUW:/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    rem-int/lit8 v3, v1, 0xc

    mul-int/lit16 v3, v3, 0x80

    div-int/lit8 v4, v1, 0xc

    mul-int/lit16 v4, v4, 0x80

    .line 159
    iget-object v5, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v6, p0, Lcom/vino/car3dwall/Hud;->glyph:Landroid/graphics/Bitmap;

    new-instance v7, Landroid/graphics/Rect;

    add-int/lit16 v8, v3, 0x80

    add-int/lit16 v9, v4, 0x80

    invoke-direct {v7, v3, v4, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/RectF;

    const/high16 v4, 0x43000000    # 128.0f

    mul-float/2addr v4, p3

    add-float v8, v2, v4

    add-float/2addr v4, p2

    invoke-direct {v3, v2, p2, v8, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v5, v6, v7, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 160
    sget-object v3, Lcom/vino/car3dwall/Hud;->WIDTH:[I

    aget v1, v3, v1

    add-int/lit8 v1, v1, 0x14

    int-to-float v1, v1

    mul-float/2addr v1, p3

    add-float/2addr v2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return v2
.end method

.method private static makeSliders()I
    .locals 15

    const/16 v0, 0x58

    .line 44
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x70

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 45
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 46
    invoke-virtual {v7, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 47
    new-instance v8, Landroid/graphics/Paint;

    const/4 v9, 0x1

    invoke-direct {v8, v9}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v1, -0x1

    .line 48
    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 50
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const v1, 0x3fe66666    # 1.8f

    .line 51
    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3f0ccccd    # 0.55f

    const v2, -0x2ff6e2cc

    const v3, 0x3f99999a    # 1.2f

    const/4 v4, 0x0

    .line 52
    invoke-virtual {v8, v3, v4, v1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    const/4 v10, 0x0

    move v11, v10

    :goto_0
    const/4 v1, 0x2

    if-ge v11, v1, :cond_2

    if-nez v11, :cond_0

    const/high16 v1, 0x41000000    # 8.0f

    goto :goto_1

    :cond_0
    const/high16 v1, 0x41a00000    # 20.0f

    :goto_1
    move v12, v1

    if-nez v11, :cond_1

    const/high16 v1, 0x40900000    # 4.5f

    goto :goto_2

    :cond_1
    const/high16 v1, 0x418c0000    # 17.5f

    :goto_2
    move v13, v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v14, 0x40600000    # 3.5f

    sub-float v4, v12, v14

    move-object v1, v7

    move v3, v13

    move v5, v13

    move-object v6, v8

    .line 55
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 56
    invoke-virtual {v7, v12, v13, v14, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float v2, v12, v14

    const/high16 v4, 0x41d80000    # 27.0f

    .line 57
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 59
    :cond_2
    invoke-static {v0, v9, v10}, Lcom/vino/car3dwall/GL;->bitmap(Landroid/graphics/Bitmap;ZZ)I

    move-result v0

    return v0
.end method

.method private materialEditor(Lcom/vino/car3dwall/Paints$Editor;)V
    .locals 19

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 323
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v9, v0, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    const/4 v10, 0x0

    move v11, v10

    .line 324
    :goto_0
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    array-length v0, v0

    if-ge v11, v0, :cond_2

    .line 325
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    aget-object v12, v0, v11

    .line 326
    invoke-virtual {v9, v12}, Lcom/vino/car3dwall/PaintMaterial;->matches(Lcom/vino/car3dwall/PaintMaterial$Preset;)Z

    move-result v13

    .line 327
    invoke-static {v11}, Lcom/vino/car3dwall/Paints$Editor;->presetCenter(I)F

    move-result v14

    invoke-static {}, Lcom/vino/car3dwall/Paints$Editor;->presetWidth()F

    move-result v0

    const/high16 v15, 0x40000000    # 2.0f

    div-float v1, v0, v15

    sub-float v1, v14, v1

    add-float/2addr v1, v15

    const/16 v2, 0x8c

    int-to-float v6, v2

    const/high16 v2, 0x40800000    # 4.0f

    sub-float v3, v0, v2

    const/16 v0, 0x2e

    int-to-float v5, v0

    if-eqz v13, :cond_0

    .line 329
    iget v0, v7, Lcom/vino/car3dwall/Hud;->primary:I

    goto :goto_1

    :cond_0
    iget v0, v7, Lcom/vino/car3dwall/Hud;->selected:I

    :goto_1
    move/from16 v16, v0

    const/high16 v17, 0x41500000    # 13.0f

    move-object/from16 v0, p0

    move v2, v6

    move v4, v5

    move/from16 v18, v5

    move/from16 v5, v17

    move/from16 v17, v6

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 330
    iget-object v1, v12, Lcom/vino/car3dwall/PaintMaterial$Preset;->name:Ljava/lang/String;

    div-float v5, v18, v15

    add-float v3, v17, v5

    if-eqz v13, :cond_1

    iget v0, v7, Lcom/vino/car3dwall/Hud;->onPrimary:I

    goto :goto_2

    :cond_1
    iget v0, v7, Lcom/vino/car3dwall/Hud;->fg:I

    :goto_2
    move v5, v0

    const/high16 v4, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    move v2, v14

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 333
    :cond_2
    :goto_3
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    array-length v0, v0

    if-ge v10, v0, :cond_6

    .line 334
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial;->CONTROLS:[Lcom/vino/car3dwall/PaintMaterial$Control;

    aget-object v11, v0, v10

    .line 335
    invoke-static {v10}, Lcom/vino/car3dwall/Paints$Editor;->sliderY(I)I

    move-result v12

    invoke-virtual {v9, v11}, Lcom/vino/car3dwall/PaintMaterial;->value(Lcom/vino/car3dwall/PaintMaterial$Control;)I

    move-result v13

    .line 336
    iget-object v1, v11, Lcom/vino/car3dwall/PaintMaterial$Control;->label:Ljava/lang/String;

    add-int/lit8 v0, v12, -0x1e

    int-to-float v14, v0

    iget v5, v7, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v4, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    move v3, v14

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/16 v0, 0x64

    if-ne v13, v0, :cond_3

    .line 337
    const-string v0, "1.00"

    :goto_4
    move-object v1, v0

    goto :goto_6

    :cond_3
    const/16 v0, 0xa

    if-ge v13, v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0.0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_5
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 338
    :goto_6
    iget v5, v7, Lcom/vino/car3dwall/Hud;->accent:I

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x43d00000    # 416.0f

    const/high16 v4, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    move v3, v14

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 339
    iget-object v1, v11, Lcom/vino/car3dwall/PaintMaterial$Control;->low:Ljava/lang/String;

    int-to-float v13, v12

    iget v5, v7, Lcom/vino/car3dwall/Hud;->muted:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v4, 0x41700000    # 15.0f

    move v3, v13

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 340
    iget-object v1, v11, Lcom/vino/car3dwall/PaintMaterial$Control;->high:Ljava/lang/String;

    iget v5, v7, Lcom/vino/car3dwall/Hud;->muted:I

    sget-object v6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x43d00000    # 416.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/16 v0, 0x54

    int-to-float v14, v0

    .line 341
    invoke-virtual {v9, v11}, Lcom/vino/car3dwall/PaintMaterial;->fraction(Lcom/vino/car3dwall/PaintMaterial$Control;)F

    move-result v0

    const/16 v1, 0x114

    int-to-float v3, v1

    mul-float/2addr v0, v3

    add-float v11, v14, v0

    add-int/lit8 v12, v12, -0x3

    int-to-float v12, v12

    const/high16 v5, 0x40400000    # 3.0f

    .line 342
    iget v6, v7, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v4, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    move v1, v14

    move v2, v12

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    cmpl-float v0, v11, v14

    if-lez v0, :cond_5

    sub-float v3, v11, v14

    const/high16 v5, 0x40400000    # 3.0f

    .line 343
    iget v6, v7, Lcom/vino/car3dwall/Hud;->accent:I

    const/high16 v4, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    move v1, v14

    move v2, v12

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 344
    :cond_5
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget v1, v7, Lcom/vino/car3dwall/Hud;->accent:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v1, 0x41300000    # 11.0f

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v11, v13, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 345
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget v1, v7, Lcom/vino/car3dwall/Hud;->selected:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v1, 0x40c00000    # 6.0f

    iget-object v2, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v11, v13, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3

    .line 347
    :cond_6
    iget-boolean v0, v8, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v0, :cond_7

    iget v0, v7, Lcom/vino/car3dwall/Hud;->primary:I

    goto :goto_7

    :cond_7
    iget v0, v7, Lcom/vino/car3dwall/Hud;->track:I

    :goto_7
    move v6, v0

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v2, 0x43d50000    # 426.0f

    const/high16 v3, 0x43540000    # 212.0f

    const/high16 v4, 0x42440000    # 49.0f

    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 348
    iget-boolean v0, v8, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v0, :cond_8

    const-string v0, "\u677e\u5f00\u6062\u590d\u8349\u7a3f"

    goto :goto_8

    :cond_8
    const-string v0, "\u6309\u4f4f\u5bf9\u6bd4\u9ed8\u8ba4\u6750\u8d28"

    :goto_8
    move-object v1, v0

    iget-boolean v0, v8, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v0, :cond_9

    iget v0, v7, Lcom/vino/car3dwall/Hud;->onPrimary:I

    goto :goto_9

    :cond_9
    iget v0, v7, Lcom/vino/car3dwall/Hud;->accent:I

    :goto_9
    move v5, v0

    const/high16 v2, 0x43060000    # 134.0f

    const/high16 v3, 0x43e10000    # 450.0f

    const/high16 v4, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 349
    iget v6, v7, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v1, 0x437a0000    # 250.0f

    const/high16 v2, 0x43d50000    # 426.0f

    const/high16 v3, 0x43260000    # 166.0f

    const/high16 v4, 0x42440000    # 49.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    const/high16 v4, 0x41880000    # 17.0f

    .line 350
    iget v5, v7, Lcom/vino/car3dwall/Hud;->fg:I

    const-string v1, "\u91cd\u7f6e\u6750\u8d28"

    const v2, 0x43a68000    # 333.0f

    const/high16 v3, 0x43e10000    # 450.0f

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    return-void
.end method

.method private notice()V
    .locals 9

    const/16 v0, 0x24e

    int-to-float v7, v0

    const/16 v0, 0x146

    int-to-float v8, v0

    .line 442
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_0

    const v0, -0xeaddcb

    goto :goto_0

    :cond_0
    const v0, -0xa0704

    :goto_0
    move v6, v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v5, 0x41e00000    # 28.0f

    move-object v0, p0

    move v3, v7

    move v4, v8

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 443
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 444
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_1

    const v0, 0x42c8e6ff

    goto :goto_1

    :cond_1
    const v0, -0x40000001    # -1.9999999f

    :goto_1
    move v6, v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v5, 0x41e00000    # 28.0f

    move-object v0, p0

    move v3, v7

    move v4, v8

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 445
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 446
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Hud;->MEDIUM:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 447
    iget v5, p0, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v1, "\u514d\u8d23\u58f0\u660e"

    const/high16 v2, 0x42080000    # 34.0f

    const/high16 v3, 0x42200000    # 40.0f

    const/high16 v4, 0x41c00000    # 24.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 448
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_2

    const/16 v0, -0x2c66

    goto :goto_2

    :cond_2
    const v0, -0x74befa

    :goto_2
    move v5, v0

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v1, "\u4ec5\u9650\u505c\u8f66\u65f6\u4f7f\u7528\uff0c\u9a7e\u9a76\u8fc7\u7a0b\u4e2d\u8bf7\u52ff\u4f7f\u7528"

    const/high16 v2, 0x42080000    # 34.0f

    const/high16 v3, 0x42a20000    # 81.0f

    const/high16 v4, 0x41a80000    # 21.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 449
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 450
    iget v5, p0, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v1, "\u4ec5\u4f9b\u4e2a\u4eba\u4f53\u9a8c\uff0c\u8bf7\u52ff\u5546\u7528\u3002\u8f66\u51b5\u8bf7\u4ee5\u4eea\u8868\u4e3a\u51c6\u3002"

    const/high16 v3, 0x42ec0000    # 118.0f

    const/high16 v4, 0x41880000    # 17.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 451
    iget v5, p0, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v1, "\u82e5\u51fa\u73b0\u95ee\u9898\uff0c\u8bf7\u505c\u7528\u672c\u8f6f\u4ef6\u3002"

    const/high16 v3, 0x43120000    # 146.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 452
    iget v5, p0, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v1, "\u8f66\u8f86\u6a21\u578b\u6765\u6e90\u516c\u5f00\u7f51\u7edc\uff0c\u5982\u6709\u4fb5\u6743\uff0c\u8bf7\u8054\u7cfb\u5220\u9664"

    const/high16 v3, 0x432e0000    # 174.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/16 v0, 0x20c

    int-to-float v3, v0

    .line 453
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_3

    const v0, 0x24ffffff

    goto :goto_3

    :cond_3
    const v0, 0x1910243a

    :goto_3
    move v6, v0

    const/high16 v1, 0x42080000    # 34.0f

    const/high16 v2, 0x43400000    # 192.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 454
    iget v5, p0, Lcom/vino/car3dwall/Hud;->muted:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v1, "\u4ec5\u8bfb\u53d6\u5df2\u6388\u6743\u8f66\u51b5\uff0c\u4e0d\u63a7\u5236\u8f66\u8f86\u3002"

    const/high16 v2, 0x42080000    # 34.0f

    const/high16 v3, 0x43520000    # 210.0f

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 455
    iget v5, p0, Lcom/vino/car3dwall/Hud;->muted:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v1, "\u540c\u610f\u540e\u5c06\u8054\u7f51\u83b7\u53d6\u516c\u544a\u5e76\u4e0a\u62a5\u90e8\u5206\u4f7f\u7528\u65e5\u5fd7\uff0c\u8bca\u65ad\u65e5\u5fd7\u9700\u53e6\u884c\u786e\u8ba4\u3002"

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v4, 0x41700000    # 15.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 456
    sget-object v0, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    const-string v1, "\u6211\u540c\u610f"

    invoke-direct {p0, v0, v1}, Lcom/vino/car3dwall/Hud;->primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V

    return-void
.end method

.method private paintEditor()V
    .locals 15

    .line 308
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/high16 v6, 0x41700000    # 15.0f

    .line 310
    iget v7, p0, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v2, 0x43450000    # 197.0f

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x431c0000    # 156.0f

    const/high16 v5, 0x42300000    # 44.0f

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 311
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v1, :cond_0

    const v1, 0x43898000    # 275.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x43480000    # 200.0f

    :goto_0
    move v3, v1

    const/high16 v7, 0x41400000    # 12.0f

    iget v8, p0, Lcom/vino/car3dwall/Hud;->selected:I

    const/high16 v4, 0x41c80000    # 25.0f

    const/high16 v5, 0x42960000    # 75.0f

    const/high16 v6, 0x42180000    # 38.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 312
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/vino/car3dwall/Hud;->muted:I

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/vino/car3dwall/Hud;->accent:I

    :goto_1
    move v7, v1

    const-string v3, "\u767d\u5929"

    const/high16 v4, 0x436d0000    # 237.0f

    const/high16 v5, 0x42300000    # 44.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 313
    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/vino/car3dwall/Hud;->accent:I

    goto :goto_2

    :cond_2
    iget v1, p0, Lcom/vino/car3dwall/Hud;->muted:I

    :goto_2
    move v7, v1

    const-string v3, "\u591c\u95f4"

    const v4, 0x439c8000    # 313.0f

    const/high16 v5, 0x42300000    # 44.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    const/high16 v13, 0x41700000    # 15.0f

    .line 314
    iget v14, p0, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v9, 0x41e00000    # 28.0f

    const/high16 v10, 0x429c0000    # 78.0f

    const/high16 v11, 0x43c20000    # 388.0f

    const/high16 v12, 0x42400000    # 48.0f

    move-object v8, p0

    invoke-direct/range {v8 .. v14}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 315
    iget-boolean v1, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v1, :cond_3

    const/high16 v1, 0x435e0000    # 222.0f

    goto :goto_3

    :cond_3
    const/high16 v1, 0x41f80000    # 31.0f

    :goto_3
    move v3, v1

    const/high16 v7, 0x41400000    # 12.0f

    iget v8, p0, Lcom/vino/car3dwall/Hud;->selected:I

    const/high16 v4, 0x42a20000    # 81.0f

    const/high16 v5, 0x433f0000    # 191.0f

    const/high16 v6, 0x42280000    # 42.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 316
    iget-boolean v1, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v1, :cond_4

    iget v1, p0, Lcom/vino/car3dwall/Hud;->muted:I

    goto :goto_4

    :cond_4
    iget v1, p0, Lcom/vino/car3dwall/Hud;->accent:I

    :goto_4
    move v7, v1

    const-string v3, "\u989c\u8272"

    const/high16 v4, 0x42fc0000    # 126.0f

    const/high16 v5, 0x42cc0000    # 102.0f

    const/high16 v6, 0x41900000    # 18.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 317
    iget-boolean v1, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v1, :cond_5

    iget v1, p0, Lcom/vino/car3dwall/Hud;->accent:I

    goto :goto_5

    :cond_5
    iget v1, p0, Lcom/vino/car3dwall/Hud;->muted:I

    :goto_5
    move v7, v1

    const-string v3, "\u6750\u8d28"

    const/high16 v4, 0x439f0000    # 318.0f

    const/high16 v5, 0x42cc0000    # 102.0f

    const/high16 v6, 0x41900000    # 18.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 318
    iget-boolean v1, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v1, :cond_6

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Hud;->materialEditor(Lcom/vino/car3dwall/Paints$Editor;)V

    goto :goto_6

    .line 319
    :cond_6
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Hud;->colorEditor(Lcom/vino/car3dwall/Paints$Editor;)V

    .line 320
    :goto_6
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    sget-object v1, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    const-string v2, "\u4fdd\u5b58\u8f66\u6f06"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/vino/car3dwall/Hud;->pairedButtons(Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    return-void
.end method

.method private pairedButtons(Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/String;Z)V
    .locals 7

    .line 677
    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    iget v6, p0, Lcom/vino/car3dwall/Hud;->track:I

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 678
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x41880000    # 17.0f

    iget v5, p0, Lcom/vino/car3dwall/Hud;->fg:I

    const-string v1, "\u53d6\u6d88"

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    if-eqz p4, :cond_0

    .line 679
    invoke-direct {p0, p2, p3}, Lcom/vino/car3dwall/Hud;->primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V

    goto :goto_0

    .line 681
    :cond_0
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    iget v6, p0, Lcom/vino/car3dwall/Hud;->track:I

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 682
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x41880000    # 17.0f

    iget v5, p0, Lcom/vino/car3dwall/Hud;->muted:I

    move-object v1, p3

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    :goto_0
    return-void
.end method

.method private palette()V
    .locals 3

    .line 460
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_0

    const v1, -0x3b1b01

    goto :goto_0

    :cond_0
    const v1, -0xe8c4a0

    .line 461
    :goto_0
    iput v1, p0, Lcom/vino/car3dwall/Hud;->primary:I

    const v1, -0x70401

    if-eqz v0, :cond_1

    const v2, -0xefd4b8

    goto :goto_1

    :cond_1
    move v2, v1

    .line 462
    :goto_1
    iput v2, p0, Lcom/vino/car3dwall/Hud;->onPrimary:I

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const v1, -0xe8dccb

    .line 463
    :goto_2
    iput v1, p0, Lcom/vino/car3dwall/Hud;->fg:I

    if-eqz v0, :cond_3

    const v1, -0x4d3f2f

    goto :goto_3

    :cond_3
    const v1, -0xad9d8a

    .line 464
    :goto_3
    iput v1, p0, Lcom/vino/car3dwall/Hud;->muted:I

    if-eqz v0, :cond_4

    const v1, -0x5b2301

    goto :goto_4

    :cond_4
    const v1, -0xefa66d

    .line 465
    :goto_4
    iput v1, p0, Lcom/vino/car3dwall/Hud;->accent:I

    if-eqz v0, :cond_5

    const v1, 0x6b050d18

    goto :goto_5

    :cond_5
    const v1, 0x127086a3

    .line 466
    :goto_5
    iput v1, p0, Lcom/vino/car3dwall/Hud;->track:I

    if-eqz v0, :cond_6

    const v0, -0xcab7a2

    goto :goto_6

    :cond_6
    const v0, -0x30201

    .line 467
    :goto_6
    iput v0, p0, Lcom/vino/car3dwall/Hud;->selected:I

    return-void
.end method

.method private panel()V
    .locals 40

    move-object/from16 v8, p0

    .line 470
    const-string v0, ""

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v9, v1, Lcom/vino/car3dwall/Desk;->night:Z

    .line 471
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v8, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v1, v2}, Lcom/vino/car3dwall/Desk;->panelHeight(Z)I

    move-result v1

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v2}, Lcom/vino/car3dwall/Desk;->panelWidth()I

    move-result v10

    .line 472
    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v11, -0x1

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 473
    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    int-to-float v4, v1

    if-eqz v9, :cond_0

    const v5, -0x5d9cbb9

    goto :goto_0

    :cond_0
    const v5, -0x5080501

    :goto_0
    move/from16 v17, v5

    if-eqz v9, :cond_1

    const v5, -0x5efe5d7

    goto :goto_1

    :cond_1
    const v5, -0x618110a

    :goto_1
    move/from16 v18, v5

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v13, 0x41f00000    # 30.0f

    const/4 v14, 0x0

    const v15, 0x43c28000    # 389.0f

    move-object v12, v3

    move/from16 v16, v4

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 474
    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v3, v10, -0x1

    int-to-float v3, v3

    add-int/lit8 v4, v1, -0x1

    int-to-float v4, v4

    const/high16 v26, 0x41f00000    # 30.0f

    iget-object v5, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v21, 0x3f800000    # 1.0f

    const/high16 v22, 0x3f800000    # 1.0f

    const/high16 v25, 0x41f00000    # 30.0f

    move-object/from16 v20, v2

    move/from16 v23, v3

    move/from16 v24, v4

    move-object/from16 v27, v5

    invoke-virtual/range {v20 .. v27}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 475
    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 476
    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    add-int/lit8 v2, v10, -0x2

    int-to-float v4, v2

    add-int/lit8 v1, v1, -0x2

    int-to-float v5, v1

    if-eqz v9, :cond_2

    const v1, 0x42c8e6ff

    goto :goto_2

    :cond_2
    const v1, -0x40000001    # -1.9999999f

    :goto_2
    move v7, v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v6, 0x41f00000    # 30.0f

    move-object/from16 v1, p0

    .line 477
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 478
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 479
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Lcom/vino/car3dwall/Hud;->MEDIUM:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 480
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-eq v1, v2, :cond_3

    const/4 v15, 0x1

    goto :goto_3

    :cond_3
    const/4 v15, 0x0

    .line 481
    :goto_3
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->editingPaint()Z

    move-result v1

    const-string v16, "\u8f66\u724c\u53f7"

    const-string v7, "\u68c0\u67e5\u66f4\u65b0"

    const-string v6, "\u8f66\u51b5\u8bca\u65ad"

    const-string v5, ""

    if-eqz v1, :cond_4

    const-string v1, "\u81ea\u5b9a\u4e49\u8f66\u6f06"

    :goto_4
    move-object v2, v1

    goto :goto_5

    :cond_4
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->tipping:Z

    if-eqz v1, :cond_5

    move-object v2, v5

    goto :goto_5

    :cond_5
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v15, :cond_7

    if-eqz v1, :cond_6

    const-string v1, "\u4e0a\u4f20\u65e5\u5fd7"

    goto :goto_4

    :cond_6
    move-object v2, v7

    goto :goto_5

    :cond_7
    if-eqz v1, :cond_8

    move-object v2, v6

    goto :goto_5

    :cond_8
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v1, :cond_9

    move-object/from16 v2, v16

    goto :goto_5

    :cond_9
    const-string v1, "\u8bbe\u7f6e"

    goto :goto_4

    .line 482
    :goto_5
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->mainPanel()Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 v1, 0x25

    goto :goto_6

    :cond_a
    const/16 v1, 0x2c

    :goto_6
    move v4, v1

    .line 483
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    const/high16 v3, 0x41e00000    # 28.0f

    if-eqz v1, :cond_b

    if-nez v15, :cond_b

    const/high16 v1, 0x42500000    # 52.0f

    move/from16 v17, v1

    goto :goto_7

    :cond_b
    move/from16 v17, v3

    :goto_7
    int-to-float v1, v4

    iget v13, v8, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v19, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v20, 0x41c00000    # 24.0f

    move/from16 v21, v1

    move-object/from16 v1, p0

    move v14, v3

    move/from16 v3, v17

    move/from16 v17, v4

    move/from16 v4, v21

    move-object/from16 v28, v5

    move/from16 v5, v20

    move-object/from16 v29, v6

    move v6, v13

    move-object v13, v7

    move-object/from16 v7, v19

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 484
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    add-int/lit8 v1, v10, -0x3f

    int-to-float v2, v1

    add-int/lit8 v4, v17, -0x12

    int-to-float v3, v4

    const/high16 v6, 0x41900000    # 18.0f

    .line 485
    iget v7, v8, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v4, 0x42100000    # 36.0f

    const/high16 v5, 0x42100000    # 36.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 486
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget v2, v8, Lcom/vino/car3dwall/Hud;->muted:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v2, 0x3fd9999a    # 1.7f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 487
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v2, v10, -0x33

    int-to-float v2, v2

    add-int/lit8 v4, v17, -0x6

    int-to-float v3, v4

    add-int/lit8 v10, v10, -0x27

    int-to-float v4, v10

    add-int/lit8 v5, v17, 0x6

    int-to-float v5, v5

    iget-object v6, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move-object/from16 v30, v1

    move/from16 v31, v2

    move/from16 v32, v3

    move/from16 v33, v4

    move/from16 v34, v5

    move-object/from16 v35, v6

    invoke-virtual/range {v30 .. v35}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v6, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move-object/from16 v30, v1

    move/from16 v31, v4

    move/from16 v33, v2

    move-object/from16 v35, v6

    invoke-virtual/range {v30 .. v35}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 488
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v1, :cond_c

    if-nez v15, :cond_c

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v6, 0x42300000    # 44.0f

    iget-object v7, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v3, 0x42100000    # 36.0f

    const/high16 v4, 0x42140000    # 37.0f

    const/high16 v5, 0x41e80000    # 29.0f

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v34, 0x424c0000    # 51.0f

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v31, 0x41e80000    # 29.0f

    const/high16 v32, 0x42300000    # 44.0f

    const/high16 v33, 0x42100000    # 36.0f

    move-object/from16 v30, v1

    move-object/from16 v35, v2

    invoke-virtual/range {v30 .. v35}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 489
    :cond_c
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 490
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->tipping:Z

    if-eqz v1, :cond_10

    const/high16 v6, 0x41900000    # 18.0f

    const/4 v7, -0x1

    const/high16 v2, 0x42600000    # 56.0f

    const/high16 v3, 0x42980000    # 76.0f

    const/high16 v4, 0x43a60000    # 332.0f

    const/high16 v5, 0x43a60000    # 332.0f

    move-object/from16 v1, p0

    .line 491
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 492
    :try_start_0
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 493
    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 495
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 496
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    new-instance v3, Landroid/graphics/Rect;

    const/16 v4, 0x17a

    const/16 v5, 0x18e

    const/16 v6, 0x42

    const/16 v7, 0x56

    invoke-direct {v3, v6, v7, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v4, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, v2, v12, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 497
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_f

    .line 498
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_9

    .line 494
    :cond_d
    :try_start_3
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_e

    .line 492
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_5
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_8
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    const/high16 v5, 0x41900000    # 18.0f

    const v6, -0xbbbbbc

    .line 498
    const-string v2, "\u8d5e\u8d4f\u7801\u6682\u4e0d\u53ef\u7528"

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x43720000    # 242.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 499
    :cond_f
    :goto_9
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x43ea0000    # 468.0f

    const/high16 v2, 0x43d00000    # 416.0f

    invoke-direct {v0, v14, v2, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const-string v1, "\u8fd4\u56de\u8bbe\u7f6e"

    invoke-direct {v8, v0, v1}, Lcom/vino/car3dwall/Hud;->primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V

    return-void

    .line 502
    :cond_10
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Desk;->editingPaint()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->paintEditor()V

    return-void

    :cond_11
    if-eqz v15, :cond_12

    .line 503
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->reportPage()V

    return-void

    .line 504
    :cond_12
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v0, :cond_13

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->keyboard()V

    return-void

    .line 505
    :cond_13
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_14

    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-direct {v8, v0}, Lcom/vino/car3dwall/Hud;->diagnostics(Lcom/vino/car3dwall/CarState;)V

    return-void

    .line 506
    :cond_14
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v8, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Desk;->panelFor(Z)Lcom/vino/car3dwall/Desk$Panel;

    move-result-object v0

    .line 507
    sget-object v1, Lcom/vino/car3dwall/Desk;->CLOCK_SWITCH:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    .line 508
    iget v6, v8, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "\u65f6\u949f"

    const/high16 v3, 0x43610000    # 225.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v1, p0

    move v4, v10

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/high16 v1, 0x41600000    # 14.0f

    sub-float v3, v10, v1

    .line 509
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v1, :cond_15

    iget v1, v8, Lcom/vino/car3dwall/Hud;->primary:I

    goto :goto_a

    :cond_15
    iget v1, v8, Lcom/vino/car3dwall/Hud;->track:I

    :goto_a
    move v7, v1

    const/high16 v2, 0x43870000    # 270.0f

    const/high16 v4, 0x42500000    # 52.0f

    const/high16 v5, 0x41e00000    # 28.0f

    const/high16 v6, 0x41600000    # 14.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 510
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v2, :cond_16

    iget v2, v8, Lcom/vino/car3dwall/Hud;->onPrimary:I

    goto :goto_b

    :cond_16
    iget v2, v8, Lcom/vino/car3dwall/Hud;->muted:I

    :goto_b
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 511
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v2, :cond_17

    const/high16 v2, 0x439a0000    # 308.0f

    goto :goto_c

    :cond_17
    const/high16 v2, 0x438e0000    # 284.0f

    :goto_c
    const/high16 v3, 0x41300000    # 11.0f

    iget-object v4, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 512
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {v1}, Lcom/vino/car3dwall/VehicleCatalog;->selectable()Z

    move-result v1

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v11, 0x3

    if-eqz v1, :cond_19

    .line 513
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    int-to-float v4, v1

    iget v6, v8, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "\u8f66\u578b"

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 514
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    add-int/lit8 v1, v1, -0x15

    int-to-float v3, v1

    const/high16 v6, 0x41600000    # 14.0f

    iget v7, v8, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v2, 0x42e80000    # 116.0f

    const/high16 v4, 0x43960000    # 300.0f

    const/high16 v5, 0x42280000    # 42.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 515
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->loading:Lcom/vino/car3dwall/VehicleEntry;

    if-eqz v1, :cond_18

    .line 516
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6b63\u5728\u8f7d\u5165"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->loading:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v2, v2, Lcom/vino/car3dwall/VehicleEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    int-to-float v4, v1

    iget v6, v8, Lcom/vino/car3dwall/Hud;->accent:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x43050000    # 133.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 517
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 518
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 519
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget v2, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    add-int/lit8 v2, v2, -0x9

    int-to-float v2, v2

    iget v3, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    add-int/lit8 v3, v3, 0x9

    int-to-float v3, v3

    const/16 v37, 0x0

    iget-object v4, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v31, 0x43b30000    # 358.0f

    const/high16 v33, 0x43bc0000    # 376.0f

    const/high16 v35, -0x3d7e0000    # -65.0f

    const v36, 0x43848000    # 265.0f

    move-object/from16 v30, v1

    move/from16 v32, v2

    move/from16 v34, v3

    move-object/from16 v38, v4

    invoke-virtual/range {v30 .. v38}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 520
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_d

    .line 522
    :cond_18
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v2, v1, Lcom/vino/car3dwall/VehicleEntry;->name:Ljava/lang/String;

    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    int-to-float v4, v1

    iget v6, v8, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x43050000    # 133.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 523
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 524
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget v2, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    sub-int/2addr v2, v11

    int-to-float v2, v2

    iget v3, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    add-int/2addr v3, v11

    int-to-float v3, v3

    iget-object v4, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v31, 0x43b50000    # 362.0f

    const/high16 v33, 0x43b80000    # 368.0f

    move-object/from16 v30, v1

    move/from16 v32, v2

    move/from16 v34, v3

    move-object/from16 v35, v4

    invoke-virtual/range {v30 .. v35}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget v2, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    add-int/2addr v2, v11

    int-to-float v2, v2

    iget v3, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    sub-int/2addr v3, v11

    int-to-float v3, v3

    iget-object v4, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v35, 0x43b80000    # 368.0f

    const/high16 v37, 0x43bb0000    # 374.0f

    move-object/from16 v34, v1

    move/from16 v36, v2

    move/from16 v38, v3

    move-object/from16 v39, v4

    invoke-virtual/range {v34 .. v39}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 525
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 528
    :cond_19
    :goto_d
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->quality:I

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v2, v2, Lcom/vino/car3dwall/Desk;->hd:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    const-string v3, "\u9ad8\u6e05"

    const-string v4, "\u5e73\u8861"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u753b\u8d28"

    invoke-direct {v8, v4, v1, v2, v3}, Lcom/vino/car3dwall/Hud;->segments(Ljava/lang/String;II[Ljava/lang/String;)V

    .line 529
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->colors:I

    iget-boolean v2, v8, Lcom/vino/car3dwall/Hud;->viewer:Z

    if-eqz v2, :cond_1a

    const/16 v2, 0x29

    goto :goto_e

    :cond_1a
    const/16 v2, 0x26

    :goto_e
    sub-int/2addr v1, v2

    int-to-float v12, v1

    .line 530
    iget v6, v8, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "\u8f66\u8eab\u989c\u8272"

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object/from16 v1, p0

    move v4, v12

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 531
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Desk;->paintName()Ljava/lang/String;

    move-result-object v2

    iget v6, v8, Lcom/vino/car3dwall/Hud;->muted:I

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x43c50000    # 394.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/4 v1, 0x0

    .line 532
    :goto_f
    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v2

    if-ge v1, v2, :cond_1b

    iget v2, v0, Lcom/vino/car3dwall/Desk$Panel;->colors:I

    invoke-direct {v8, v1, v2}, Lcom/vino/car3dwall/Hud;->swatch(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 533
    :cond_1b
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz v1, :cond_1c

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v1, v1

    iget v2, v0, Lcom/vino/car3dwall/Desk$Panel;->colors:I

    invoke-direct {v8, v1, v2}, Lcom/vino/car3dwall/Hud;->swatch(II)V

    .line 534
    :cond_1c
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->scene:I

    int-to-float v4, v1

    iget v6, v8, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "\u573a\u666f"

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 535
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    iget v2, v0, Lcom/vino/car3dwall/Desk$Panel;->scene:I

    const/4 v3, 0x0

    invoke-direct {v8, v1, v2, v3}, Lcom/vino/car3dwall/Hud;->scene(IIZ)V

    .line 536
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->day:I

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v2, v2, Lcom/vino/car3dwall/Desk;->mode:I

    sget-object v3, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    const-string v4, "\u663c\u591c"

    invoke-direct {v8, v4, v1, v2, v3}, Lcom/vino/car3dwall/Hud;->segments(Ljava/lang/String;II[Ljava/lang/String;)V

    .line 537
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    .line 538
    iget v2, v0, Lcom/vino/car3dwall/Desk$Panel;->plate:I

    if-eqz v1, :cond_1d

    iget-object v3, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v3, v3, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    goto :goto_10

    :cond_1d
    move-object/from16 v3, v16

    :goto_10
    const-string v4, "DiLink"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u8f66\u724c"

    invoke-direct {v8, v4, v2, v1, v3}, Lcom/vino/car3dwall/Hud;->segments(Ljava/lang/String;II[Ljava/lang/String;)V

    .line 539
    iget v12, v0, Lcom/vino/car3dwall/Desk$Panel;->diagnosticY:I

    if-eqz v9, :cond_1e

    const v1, 0x24ffffff

    goto :goto_11

    :cond_1e
    const v1, 0x1910243a

    :goto_11
    move v7, v1

    .line 541
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->footer:I

    int-to-float v3, v1

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/high16 v2, 0x41c00000    # 24.0f

    const/high16 v4, 0x43c40000    # 392.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 542
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->authorY:I

    int-to-float v4, v1

    iget v6, v8, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "\u7248\u672c\u53f7\uff1av0.1.6"

    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 543
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->updateY:I

    const/16 v2, 0xe6

    const-string v3, " "

    const/16 v4, 0x1c

    invoke-direct {v8, v3, v4, v1, v2}, Lcom/vino/car3dwall/Hud;->versionText(Ljava/lang/String;III)V

    .line 544
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->authorY:I

    move-object/from16 v2, v28

    invoke-direct {v8, v2, v1}, Lcom/vino/car3dwall/Hud;->footerAction(Ljava/lang/String;I)V

    .line 545
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->updateY:I

    invoke-direct {v8, v13, v1}, Lcom/vino/car3dwall/Hud;->footerAction(Ljava/lang/String;I)V

    .line 546
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 547
    iget-boolean v2, v1, Lcom/vino/car3dwall/CarState;->online:Z

    if-eqz v2, :cond_1f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5df2\u8bfb\u53d6 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lcom/vino/car3dwall/CarState;->count:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u9879"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_12

    :cond_1f
    iget-boolean v2, v1, Lcom/vino/car3dwall/CarState;->canRequest:Z

    if-eqz v2, :cond_20

    const-string v2, "\u7b49\u5f85\u53ea\u8bfb\u6388\u6743"

    goto :goto_12

    :cond_20
    const-string v2, "\u6682\u65e0\u6cd5\u83b7\u53d6\u8f66\u51b5\u6570\u636e"

    .line 548
    :goto_12
    iget-object v3, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget-boolean v1, v1, Lcom/vino/car3dwall/CarState;->online:Z

    if-eqz v1, :cond_22

    if-eqz v9, :cond_21

    const v1, -0xac2952

    goto :goto_13

    :cond_21
    const v1, -0xeb7ea2

    goto :goto_13

    :cond_22
    iget v1, v8, Lcom/vino/car3dwall/Hud;->muted:I

    :goto_13
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 549
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    int-to-float v4, v12

    const/high16 v3, 0x40600000    # 3.5f

    iget-object v5, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v6, 0x42000000    # 32.0f

    invoke-virtual {v1, v6, v4, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 550
    iget v6, v8, Lcom/vino/car3dwall/Hud;->muted:I

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x42380000    # 46.0f

    const/high16 v5, 0x41700000    # 15.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    move-object/from16 v1, v29

    .line 551
    invoke-direct {v8, v1, v12}, Lcom/vino/car3dwall/Hud;->footerAction(Ljava/lang/String;I)V

    .line 552
    iget-object v1, v0, Lcom/vino/car3dwall/Desk$Panel;->confirm:Landroid/graphics/RectF;

    const-string v2, "\u786e\u8ba4\u8bbe\u7f6e"

    invoke-direct {v8, v1, v2}, Lcom/vino/car3dwall/Hud;->primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V

    .line 553
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->models:Z

    const v2, 0x49122336

    const/high16 v3, 0x40a00000    # 5.0f

    const/4 v4, 0x0

    const/high16 v5, 0x41200000    # 10.0f

    if-eqz v1, :cond_27

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->loading:Lcom/vino/car3dwall/VehicleEntry;

    if-nez v1, :cond_27

    .line 554
    iget v0, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    add-int/lit8 v1, v0, 0x1c

    iget-object v6, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v6, v6, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object v6, v6, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    .line 555
    iget-object v6, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v6, v5, v4, v3, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    int-to-float v3, v1

    mul-int/lit8 v1, v11, 0x2e

    add-int/lit8 v1, v1, 0x8

    int-to-float v5, v1

    if-eqz v9, :cond_23

    const v1, -0xe3d5c0

    goto :goto_14

    :cond_23
    const v1, -0x80401

    :goto_14
    move v7, v1

    const/high16 v2, 0x42e80000    # 116.0f

    const/high16 v4, 0x43960000    # 300.0f

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v1, p0

    .line 556
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 557
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 558
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v12, 0x0

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v2, v0, 0x21

    mul-int/lit8 v1, v1, 0x2e

    add-int/2addr v2, v1

    int-to-float v3, v2

    const/high16 v6, 0x41400000    # 12.0f

    .line 559
    iget v7, v8, Lcom/vino/car3dwall/Hud;->selected:I

    const/high16 v2, 0x42f40000    # 122.0f

    const/high16 v4, 0x43860000    # 268.0f

    const/high16 v5, 0x42300000    # 44.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    move v9, v12

    :goto_15
    if-ge v9, v11, :cond_29

    .line 561
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/vino/car3dwall/VehicleEntry;

    .line 562
    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v1, v2, :cond_24

    const/4 v13, 0x1

    goto :goto_16

    :cond_24
    move v13, v12

    .line 563
    :goto_16
    iget-object v2, v1, Lcom/vino/car3dwall/VehicleEntry;->name:Ljava/lang/String;

    add-int/lit8 v1, v0, 0x37

    mul-int/lit8 v3, v9, 0x2e

    add-int v14, v1, v3

    int-to-float v15, v14

    if-eqz v13, :cond_25

    iget v1, v8, Lcom/vino/car3dwall/Hud;->accent:I

    goto :goto_17

    :cond_25
    iget v1, v8, Lcom/vino/car3dwall/Hud;->fg:I

    :goto_17
    move v6, v1

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v3, 0x43100000    # 144.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v1, p0

    move v4, v15

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    if-eqz v13, :cond_26

    .line 566
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget v2, v8, Lcom/vino/car3dwall/Hud;->accent:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 567
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v2, v14, 0x5

    int-to-float v2, v2

    iget-object v3, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v16, 0x43b40000    # 360.0f

    const v18, 0x43b68000    # 365.0f

    move v4, v15

    move-object v15, v1

    move/from16 v17, v4

    move/from16 v19, v2

    move-object/from16 v20, v3

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v14, v14, -0x5

    int-to-float v3, v14

    iget-object v4, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v17, 0x43b68000    # 365.0f

    const v19, 0x43bb8000    # 375.0f

    move-object/from16 v16, v1

    move/from16 v18, v2

    move/from16 v20, v3

    move-object/from16 v21, v4

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_26
    add-int/lit8 v9, v9, 0x1

    goto :goto_15

    :cond_27
    const/4 v12, 0x0

    .line 570
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->dropdown:Z

    if-eqz v1, :cond_29

    .line 571
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v3, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 572
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->scene:I

    add-int/lit8 v1, v1, 0x17

    int-to-float v3, v1

    if-eqz v9, :cond_28

    const v1, -0xe3d5c0

    goto :goto_18

    :cond_28
    const v1, -0x80401

    :goto_18
    move v7, v1

    const/high16 v2, 0x42e80000    # 116.0f

    const/high16 v4, 0x43960000    # 300.0f

    const/high16 v5, 0x43260000    # 166.0f

    const/high16 v6, 0x41980000    # 19.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 573
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    move v13, v12

    :goto_19
    if-ge v13, v11, :cond_29

    .line 574
    iget v1, v0, Lcom/vino/car3dwall/Desk$Panel;->scene:I

    add-int/lit8 v1, v1, 0x35

    mul-int/lit8 v2, v13, 0x35

    add-int/2addr v1, v2

    const/4 v2, 0x1

    invoke-direct {v8, v13, v1, v2}, Lcom/vino/car3dwall/Hud;->scene(IIZ)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_19

    :cond_29
    return-void
.end method

.method static plate(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "plate.png"

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 70
    :cond_0
    const-string v0, "green.png"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "letters.png"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 71
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 72
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 73
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/16 v2, 0x8

    .line 74
    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    .line 76
    const-string v5, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743cABCDEFGHJKLMNPQRSTUVWXYZ0123456789"

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    rem-int/lit8 v6, v5, 0x8

    mul-int/lit16 v6, v6, 0x80

    div-int/2addr v5, v2

    mul-int/lit16 v5, v5, 0xc8

    aget v7, v3, v4

    mul-int/lit8 v7, v7, 0x2

    add-int/lit8 v8, v7, -0x40

    .line 77
    new-instance v9, Landroid/graphics/Rect;

    add-int/lit16 v10, v6, 0x80

    add-int/lit16 v11, v5, 0xc8

    invoke-direct {v9, v6, v5, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Landroid/graphics/Rect;

    add-int/lit8 v7, v7, 0x40

    const/16 v6, 0xf0

    const/16 v10, 0x28

    invoke-direct {v5, v8, v10, v7, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v6, 0x0

    invoke-virtual {v0, p0, v9, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 79
    :cond_1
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

.method private primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V
    .locals 8

    .line 390
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget v1, p0, Lcom/vino/car3dwall/Hud;->primary:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 391
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v1, 0x41800000    # 16.0f

    iget-object v2, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 392
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Lcom/vino/car3dwall/Hud;->MEDIUM:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 393
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    iget v7, p0, Lcom/vino/car3dwall/Hud;->onPrimary:I

    move-object v2, p0

    move-object v3, p2

    invoke-direct/range {v2 .. v7}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 394
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method private reportPage()V
    .locals 11

    .line 618
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v7, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    .line 619
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_0

    iget-object v0, v7, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {v0}, Lcom/vino/car3dwall/Reports;->awaitingUpload(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 620
    invoke-direct {p0, v7}, Lcom/vino/car3dwall/Hud;->uploadPage(Lcom/vino/car3dwall/Reports;)V

    return-void

    .line 624
    :cond_0
    sget-object v0, Lcom/vino/car3dwall/Hud$1;->$SwitchMap$com$vino$car3dwall$Reports$Page:[I

    iget-object v1, v7, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Reports$Page;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, "\u8fd4\u56de"

    const-string v2, ""

    const-string v3, "\u77e5\u9053\u4e86"

    packed-switch v0, :pswitch_data_0

    return-void

    .line 634
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u53ef\u7528\u7248\u672c  v"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v7, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u53d1\u73b0\u65b0\u7248\u672c"

    const-string v3, "\u524d\u5f80\u4e0b\u8f7d"

    goto :goto_0

    .line 633
    :pswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5c0f\u8fea\u684c\u9762  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v7, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5df2\u662f\u6700\u65b0\u7248\u672c"

    :goto_0
    move-object v6, v0

    move-object v8, v2

    goto :goto_1

    .line 632
    :pswitch_2
    const-string v0, "\u6b63\u5728\u68c0\u67e5\u66f4\u65b0\u2026"

    goto :goto_2

    .line 631
    :pswitch_3
    iget-object v0, v7, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    move-object v1, v0

    move-object v6, v2

    move-object v8, v6

    goto :goto_1

    .line 630
    :pswitch_4
    iget-object v0, v7, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    const-string v1, "\u91cd\u8bd5"

    goto :goto_2

    .line 629
    :pswitch_5
    iget-object v0, v7, Lcom/vino/car3dwall/Reports;->detail:Ljava/lang/String;

    const-string v1, "\u4e0a\u4f20\u6210\u529f"

    const-string v2, "\u8bca\u65ad\u7f16\u53f7"

    move-object v8, v0

    move-object v6, v2

    :goto_1
    move-object v9, v3

    goto :goto_3

    .line 625
    :pswitch_6
    const-string v0, "\u6b63\u5728\u4e0a\u4f20\u2026"

    :goto_2
    move-object v9, v1

    move-object v6, v2

    move-object v8, v6

    move-object v1, v0

    .line 637
    :goto_3
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    const/4 v10, 0x1

    if-nez v0, :cond_2

    const/high16 v4, 0x41b80000    # 23.0f

    .line 638
    iget v5, p0, Lcom/vino/car3dwall/Hud;->fg:I

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x42d80000    # 108.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    const/high16 v4, 0x41900000    # 18.0f

    .line 639
    iget v5, p0, Lcom/vino/car3dwall/Hud;->accent:I

    const/high16 v3, 0x43160000    # 150.0f

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 640
    iget-object v0, v7, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->LATEST:Lcom/vino/car3dwall/Reports$Page;

    if-eq v0, v1, :cond_1

    const/high16 v4, 0x41800000    # 16.0f

    iget v5, p0, Lcom/vino/car3dwall/Hud;->muted:I

    const-string v1, "\u5f53\u524d\u7248\u672c  v0.1.6"

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x43390000    # 185.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    :cond_1
    const/high16 v5, 0x41600000    # 14.0f

    .line 641
    iget v6, p0, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v1, 0x42820000    # 65.0f

    const/high16 v2, 0x43550000    # 213.0f

    const/high16 v3, 0x439d0000    # 314.0f

    const/high16 v4, 0x42380000    # 46.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 642
    iget v5, p0, Lcom/vino/car3dwall/Hud;->accent:I

    const-string v1, "\u9879\u76ee\u4e3b\u9875\uff1abyd-mycar"

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x436c0000    # 236.0f

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    const/4 v5, 0x0

    .line 643
    iget v6, p0, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v2, 0x438a0000    # 276.0f

    const/high16 v3, 0x43c20000    # 388.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 644
    iget v5, p0, Lcom/vino/car3dwall/Hud;->muted:I

    const-string v1, "\u8f66\u8f86\u6a21\u578b\u6765\u6e90\u516c\u5f00\u7f51\u7edc\uff0c\u5982\u6709\u4fb5\u6743\uff0c\u8bf7\u8054\u7cfb\u5220\u9664\u3002"

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x439f0000    # 318.0f

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    goto :goto_7

    :cond_2
    const/high16 v4, 0x41b80000    # 23.0f

    .line 646
    iget v5, p0, Lcom/vino/car3dwall/Hud;->fg:I

    const/high16 v2, 0x435e0000    # 222.0f

    const/high16 v3, 0x432b0000    # 171.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 647
    iget v5, p0, Lcom/vino/car3dwall/Hud;->muted:I

    const/high16 v3, 0x43620000    # 226.0f

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 648
    iget-object v0, v7, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->SENT:Lcom/vino/car3dwall/Reports$Page;

    if-ne v0, v1, :cond_3

    move v0, v10

    goto :goto_4

    :cond_3
    const/4 v0, 0x0

    :goto_4
    if-eqz v0, :cond_4

    .line 649
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44020000    # 520.0f

    div-float/2addr v2, v1

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_5

    :cond_4
    const/high16 v1, 0x41800000    # 16.0f

    :goto_5
    move v4, v1

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/vino/car3dwall/Hud;->accent:I

    goto :goto_6

    :cond_5
    iget v0, p0, Lcom/vino/car3dwall/Hud;->muted:I

    :goto_6
    move v5, v0

    const/high16 v2, 0x435e0000    # 222.0f

    const v3, 0x43888000    # 273.0f

    move-object v0, p0

    move-object v1, v8

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 651
    :goto_7
    iget-object v0, v7, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {v0}, Lcom/vino/car3dwall/Desk;->splitReport(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    sget-object v1, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-direct {p0, v0, v1, v9, v10}, Lcom/vino/car3dwall/Hud;->pairedButtons(Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    goto :goto_8

    .line 652
    :cond_6
    sget-object v0, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    invoke-direct {p0, v0, v9}, Lcom/vino/car3dwall/Hud;->primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V

    :goto_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private scene(IIZ)V
    .locals 26

    move-object/from16 v8, p0

    move/from16 v0, p1

    move/from16 v9, p2

    .line 246
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->night:Z

    const/4 v10, 0x3

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v1, v10

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    add-int/2addr v1, v0

    .line 247
    iget-object v3, v8, Lcom/vino/car3dwall/Hud;->previews:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v1

    const/4 v11, 0x0

    if-nez v3, :cond_2

    .line 249
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/16 v4, 0x8

    .line 250
    iput v4, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 251
    :try_start_0
    iget-object v4, v8, Lcom/vino/car3dwall/Hud;->assets:Landroid/content/res/AssetManager;

    iget-object v5, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v5, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-static {v0, v5}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    :try_start_1
    iget-object v5, v8, Lcom/vino/car3dwall/Hud;->previews:[Landroid/graphics/Bitmap;

    invoke-static {v4, v11, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v5, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_2

    .line 253
    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v4, :cond_1

    .line 251
    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 253
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_2
    :goto_2
    if-eqz p3, :cond_3

    const/16 v1, 0xb

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    add-int/lit8 v1, v1, 0x74

    int-to-float v7, v1

    if-eqz p3, :cond_4

    const/16 v1, 0x16

    goto :goto_4

    :cond_4
    move v1, v2

    :goto_4
    rsub-int v1, v1, 0x12c

    int-to-float v4, v1

    .line 256
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 257
    new-instance v5, Landroid/graphics/RectF;

    add-int/lit8 v6, v9, -0x17

    int-to-float v6, v6

    add-float v15, v7, v4

    add-int/lit8 v12, v9, 0x17

    int-to-float v12, v12

    invoke-direct {v5, v7, v6, v15, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v13, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v1, v5, v14, v14, v13}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 258
    iget-object v5, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v5}, Landroid/graphics/Canvas;->save()I

    iget-object v5, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v5, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 259
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 260
    iget-object v5, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    new-instance v13, Landroid/graphics/Rect;

    add-int/lit8 v14, v1, -0x22

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    add-int/lit8 v1, v1, 0x22

    invoke-direct {v13, v2, v14, v11, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v7, v6, v15, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v5, v3, v13, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 261
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    int-to-float v11, v9

    const v3, 0x160c1c33

    const v5, 0x78091930

    const v12, -0x4ef6e8d4

    filled-new-array {v12, v3, v5}, [I

    move-result-object v17

    new-array v3, v10, [F

    fill-array-data v3, :array_0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v2

    move v13, v7

    move v14, v11

    move/from16 v16, v11

    move-object/from16 v18, v3

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v12, 0x41600000    # 14.0f

    const v13, -0x70401

    const/high16 v5, 0x42380000    # 46.0f

    move-object/from16 v1, p0

    move v2, v7

    move v3, v6

    move v6, v12

    move v12, v7

    move v7, v13

    .line 262
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 263
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 264
    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    aget-object v2, v1, v0

    const/high16 v1, 0x41880000    # 17.0f

    add-float v3, v12, v1

    const v6, -0x70401

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v5, 0x41880000    # 17.0f

    move-object/from16 v1, p0

    move v4, v11

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 265
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v2, -0x70401

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    if-nez p3, :cond_5

    .line 267
    iget-object v12, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v0, v9, -0x3

    int-to-float v5, v0

    add-int/lit8 v0, v9, 0x3

    int-to-float v3, v0

    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v13, 0x43b50000    # 362.0f

    const/high16 v15, 0x43b80000    # 368.0f

    move v14, v5

    move/from16 v16, v3

    move-object/from16 v17, v0

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v4, 0x43bb0000    # 374.0f

    iget-object v6, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v2, 0x43b80000    # 368.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_5

    .line 268
    :cond_5
    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    if-ne v0, v1, :cond_6

    .line 269
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v1, v9, 0x5

    int-to-float v4, v1

    iget-object v1, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v21, 0x43b08000    # 353.0f

    const/high16 v23, 0x43b30000    # 358.0f

    move-object/from16 v20, v0

    move/from16 v22, v11

    move/from16 v24, v4

    move-object/from16 v25, v1

    invoke-virtual/range {v20 .. v25}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v2, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v0, v9, -0x5

    int-to-float v6, v0

    iget-object v7, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v3, 0x43b30000    # 358.0f

    const v5, 0x43b78000    # 367.0f

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 271
    :cond_6
    :goto_5
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 272
    iget-object v0, v8, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f170a3d    # 0.59f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private varargs segments(Ljava/lang/String;II[Ljava/lang/String;)V
    .locals 13

    move-object v7, p0

    move v8, p2

    move/from16 v9, p3

    move-object/from16 v10, p4

    int-to-float v11, v8

    .line 233
    iget v5, v7, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v2, 0x41e00000    # 28.0f

    const/high16 v4, 0x41880000    # 17.0f

    move-object v0, p0

    move-object v1, p1

    move v3, v11

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    add-int/lit8 v0, v8, -0x15

    int-to-float v2, v0

    const/high16 v5, 0x41600000    # 14.0f

    .line 234
    iget v6, v7, Lcom/vino/car3dwall/Hud;->track:I

    const/high16 v1, 0x42e80000    # 116.0f

    const/high16 v3, 0x43960000    # 300.0f

    const/high16 v4, 0x42280000    # 42.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 235
    array-length v0, v10

    int-to-float v0, v0

    const/high16 v1, 0x43960000    # 300.0f

    div-float v12, v1, v0

    .line 236
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x20142944

    const/high16 v3, 0x40800000    # 4.0f

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    int-to-float v0, v9

    mul-float/2addr v0, v12

    const/high16 v1, 0x42ee0000    # 119.0f

    add-float/2addr v1, v0

    add-int/lit8 v0, v8, -0x12

    int-to-float v2, v0

    const/high16 v0, 0x40c00000    # 6.0f

    sub-float v3, v12, v0

    const/high16 v5, 0x41300000    # 11.0f

    .line 237
    iget v6, v7, Lcom/vino/car3dwall/Hud;->selected:I

    const/high16 v4, 0x42100000    # 36.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 238
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    const/4 v0, 0x0

    move v6, v0

    .line 239
    :goto_0
    array-length v0, v10

    if-ge v6, v0, :cond_2

    .line 240
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    if-ne v6, v9, :cond_0

    sget-object v1, Lcom/vino/car3dwall/Hud;->MEDIUM:Landroid/graphics/Typeface;

    goto :goto_1

    :cond_0
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 241
    aget-object v1, v10, v6

    int-to-float v0, v6

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v0, v2

    mul-float/2addr v0, v12

    const/high16 v2, 0x42e80000    # 116.0f

    add-float/2addr v2, v0

    if-ne v6, v9, :cond_1

    iget v0, v7, Lcom/vino/car3dwall/Hud;->accent:I

    goto :goto_2

    :cond_1
    iget v0, v7, Lcom/vino/car3dwall/Hud;->muted:I

    :goto_2
    move v5, v0

    const/high16 v4, 0x41800000    # 16.0f

    move-object v0, p0

    move v3, v11

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 243
    :cond_2
    iget-object v0, v7, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method private swatch(II)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 275
    invoke-static/range {p1 .. p1}, Lcom/vino/car3dwall/Desk;->swatchX(I)F

    move-result v4

    .line 276
    iget-object v3, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v3, v3, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v3, v3, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v3, v3

    if-ne v1, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 277
    :goto_0
    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    if-eqz v3, :cond_1

    iget-object v6, v6, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    goto :goto_1

    :cond_1
    iget-object v6, v6, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v6, v6, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    aget-object v6, v6, v1

    :goto_1
    iget v6, v6, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const/high16 v7, -0x1000000

    or-int/2addr v6, v7

    .line 278
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v7, v7, Lcom/vino/car3dwall/Desk;->finish:I

    if-ne v7, v1, :cond_2

    .line 279
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 280
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    iget v8, v0, Lcom/vino/car3dwall/Hud;->accent:I

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    int-to-float v8, v2

    const/high16 v9, 0x41bc0000    # 23.5f

    iget-object v10, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v8, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 282
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 284
    :cond_2
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v8, 0x3fc00000    # 1.5f

    const v9, 0x3923324a

    const/high16 v10, 0x40400000    # 3.0f

    const/4 v11, 0x0

    invoke-virtual {v7, v10, v11, v8, v9}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 285
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 286
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    int-to-float v12, v2

    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v9, 0x41940000    # 18.5f

    invoke-virtual {v7, v4, v12, v9, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 287
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 288
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    const/high16 v10, 0x40e00000    # 7.0f

    sub-float v14, v4, v10

    add-int/lit8 v11, v2, -0x13

    int-to-float v15, v11

    add-float v16, v4, v10

    add-int/lit8 v10, v2, 0x13

    int-to-float v10, v10

    const/high16 v11, 0x29000000

    const/high16 v13, 0x10000000

    const v5, 0x5cffffff

    const v9, 0x1effffff

    const v2, 0x3ffffff

    filled-new-array {v5, v9, v2, v11, v13}, [I

    move-result-object v18

    const/4 v2, 0x5

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v13, v8

    move/from16 v17, v10

    move-object/from16 v19, v2

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 291
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 292
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v7, 0x41940000    # 18.5f

    invoke-virtual {v2, v4, v12, v7, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 293
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 294
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v5, 0x3f4ccccd    # 0.8f

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 295
    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/4 v5, 0x1

    if-ne v1, v5, :cond_3

    const v1, 0x24102030

    goto :goto_2

    :cond_3
    const v1, 0x28ffffff

    :goto_2
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 296
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const v2, 0x41926666    # 18.3f

    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v12, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 297
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz v3, :cond_5

    .line 299
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-static {v6}, Landroid/graphics/Color;->luminance(I)F

    move-result v2

    const v3, 0x3ebd70a4    # 0.37f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_4

    const v2, -0xe8dccb

    goto :goto_3

    :cond_4
    const v2, -0x70401

    :goto_3
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 300
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v2, 0x4019999a    # 2.4f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 301
    iget-object v8, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    const/high16 v1, 0x40c00000    # 6.0f

    sub-float v9, v4, v1

    add-float v11, v4, v1

    iget-object v13, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move v10, v12

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 302
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-int/lit8 v2, p2, -0x6

    int-to-float v3, v2

    add-int/lit8 v2, p2, 0x6

    int-to-float v5, v2

    iget-object v6, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 303
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    :cond_5
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ebd70a4    # 0.37f
        0x3eeb851f    # 0.46f
        0x3f2147ae    # 0.63f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {p5, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p4, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {p4, p6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 223
    iget-object p4, p0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    iget-object p5, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {p5}, Landroid/graphics/Paint;->ascent()F

    move-result p5

    iget-object p6, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {p6}, Landroid/graphics/Paint;->descent()F

    move-result p6

    add-float/2addr p5, p6

    const/high16 p6, 0x3f000000    # 0.5f

    mul-float/2addr p5, p6

    sub-float/2addr p3, p5

    iget-object p5, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {p4, p1, p2, p3, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private tyres()V
    .locals 21

    move-object/from16 v0, p0

    .line 186
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 187
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 188
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const-string v3, "bar"

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 189
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x70122338

    const/high16 v7, 0x40800000    # 4.0f

    const/4 v8, 0x0

    invoke-virtual {v4, v7, v8, v5, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 190
    iget-object v4, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x4

    if-ge v6, v7, :cond_b

    .line 192
    invoke-virtual {v4, v6}, Lcom/vino/car3dwall/CarState;->hasPressure(I)Z

    move-result v7

    invoke-virtual {v4, v6}, Lcom/vino/car3dwall/CarState;->hasTemperature(I)Z

    move-result v8

    if-nez v7, :cond_0

    if-nez v8, :cond_0

    move v13, v2

    goto/16 :goto_a

    :cond_0
    const/4 v9, 0x2

    if-ge v6, v9, :cond_1

    const/16 v9, 0xce

    goto :goto_1

    :cond_1
    const/16 v9, 0x217

    .line 194
    :goto_1
    rem-int/lit8 v10, v6, 0x2

    if-nez v10, :cond_2

    const/16 v11, 0x67

    goto :goto_2

    :cond_2
    const/16 v11, 0x2a2

    .line 195
    :goto_2
    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v12, v12, Lcom/vino/car3dwall/Desk;->night:Z

    if-nez v12, :cond_4

    iget-object v12, v0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v12, v12, Lcom/vino/car3dwall/Desk;->theme:I

    if-nez v12, :cond_3

    goto :goto_3

    :cond_3
    const v12, -0xeedbbf

    goto :goto_4

    :cond_4
    :goto_3
    const v12, -0x70401

    .line 196
    :goto_4
    iget-object v13, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v13, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v13, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/16 v14, 0xc0

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v13, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const v14, 0x3fb33333    # 1.4f

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 197
    iget-object v15, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    int-to-float v13, v11

    int-to-float v14, v9

    add-int/lit16 v5, v11, 0x12f

    int-to-float v5, v5

    iget-object v2, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    move/from16 v16, v13

    move/from16 v17, v14

    move/from16 v18, v5

    move/from16 v19, v14

    move-object/from16 v20, v2

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, -0x15

    const/4 v2, 0x1

    if-ne v10, v2, :cond_5

    goto :goto_5

    :cond_5
    const/4 v2, 0x0

    .line 200
    :goto_5
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v7, :cond_7

    .line 202
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 203
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v7, Lcom/vino/car3dwall/Hud;->LIGHT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v7, 0x42740000    # 61.0f

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 204
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v7, v4, Lcom/vino/car3dwall/CarState;->pressure:[F

    aget v7, v7, v6

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v10, "%.1f"

    invoke-static {v5, v10, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 205
    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    const/high16 v10, 0x41200000    # 10.0f

    if-eqz v2, :cond_6

    add-int/lit16 v12, v11, 0x122

    int-to-float v12, v12

    sub-float/2addr v12, v7

    sub-float/2addr v12, v10

    sub-float/2addr v12, v1

    goto :goto_6

    :cond_6
    add-int/lit8 v12, v11, 0xc

    int-to-float v12, v12

    .line 207
    :goto_6
    iget-object v13, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    int-to-float v14, v9

    iget-object v15, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v13, v5, v12, v14, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 208
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v13, 0x41a00000    # 20.0f

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 209
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    add-float/2addr v12, v7

    add-float/2addr v12, v10

    iget-object v7, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v5, v3, v12, v14, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_7

    :cond_7
    const/high16 v13, 0x41a00000    # 20.0f

    :goto_7
    if-eqz v8, :cond_a

    .line 212
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 213
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    if-eqz v2, :cond_8

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_8

    :cond_8
    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    :goto_8
    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 214
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v7, 0x42080000    # 34.0f

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 215
    iget-object v5, v0, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v4, Lcom/vino/car3dwall/CarState;->temperature:[F

    aget v8, v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "\u00b0C"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    if-eqz v2, :cond_9

    add-int/lit8 v11, v11, 0xc

    goto :goto_9

    :cond_9
    add-int/lit16 v11, v11, 0x122

    :goto_9
    int-to-float v2, v11

    int-to-float v8, v9

    iget-object v9, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v5, v7, v2, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_a
    :goto_a
    add-int/lit8 v6, v6, 0x1

    move v2, v13

    goto/16 :goto_0

    .line 218
    :cond_b
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 219
    iget-object v1, v0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method

.method private uploadPage(Lcom/vino/car3dwall/Reports;)V
    .locals 14

    .line 656
    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->preparedArchive()Lcom/vino/car3dwall/Journal$Archive;

    move-result-object v0

    .line 657
    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    if-nez v0, :cond_0

    const/high16 v5, 0x41b80000    # 23.0f

    .line 659
    iget v6, p0, Lcom/vino/car3dwall/Hud;->fg:I

    const-string v2, "\u6b63\u5728\u6574\u7406\u65e5\u5fd7\u2026"

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x432b0000    # 171.0f

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    goto :goto_0

    :cond_0
    const/high16 v11, 0x41b80000    # 23.0f

    .line 661
    iget v12, p0, Lcom/vino/car3dwall/Hud;->fg:I

    const-string v8, "\u4e0a\u4f20\u672c\u673a\u8bca\u65ad\u65e5\u5fd7\uff1f"

    const/high16 v9, 0x435e0000    # 222.0f

    const/high16 v10, 0x432b0000    # 171.0f

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    const/high16 v5, 0x41800000    # 16.0f

    .line 662
    iget v6, p0, Lcom/vino/car3dwall/Hud;->muted:I

    const-string v2, "\u5305\u542b\u8bbe\u5907\u3001\u6027\u80fd\u3001\u6388\u6743\u72b6\u6001\u53ca\u9519\u8bef\u8bb0\u5f55"

    const/high16 v3, 0x435e0000    # 222.0f

    const/high16 v4, 0x43620000    # 226.0f

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 663
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u538b\u7f29\u540e\u7ea6 "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/vino/car3dwall/Journal$Archive;->gzip:[B

    array-length v0, v0

    add-int/lit16 v0, v0, 0x3ff

    div-int/lit16 v0, v0, 0x400

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " KB"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 664
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6700\u8fd1\u4e24\u5c0f\u65f6\u4f7f\u7528\u8bb0\u5f55  \u00b7  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v6, 0x41800000    # 16.0f

    iget v7, p0, Lcom/vino/car3dwall/Hud;->muted:I

    const/high16 v4, 0x435e0000    # 222.0f

    const v5, 0x43888000    # 273.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 666
    :goto_0
    sget-object p1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    sget-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    .line 667
    iget v2, p1, Landroid/graphics/RectF;->left:F

    iget v3, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    iget v7, p0, Lcom/vino/car3dwall/Hud;->track:I

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 668
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    const/high16 v12, 0x41880000    # 17.0f

    iget v13, p0, Lcom/vino/car3dwall/Hud;->fg:I

    const-string v9, "\u53d6\u6d88"

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    .line 669
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz p1, :cond_1

    const-string p1, "\u786e\u8ba4\u4e0a\u4f20"

    invoke-direct {p0, v0, p1}, Lcom/vino/car3dwall/Hud;->primaryButton(Landroid/graphics/RectF;Ljava/lang/String;)V

    goto :goto_1

    .line 671
    :cond_1
    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v3, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    iget v7, p0, Lcom/vino/car3dwall/Hud;->track:I

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Hud;->box(FFFFFI)V

    .line 672
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    const/high16 v12, 0x41880000    # 17.0f

    iget v13, p0, Lcom/vino/car3dwall/Hud;->muted:I

    const-string v9, "\u51c6\u5907\u4e2d"

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lcom/vino/car3dwall/Hud;->center(Ljava/lang/String;FFFI)V

    :goto_1
    return-void
.end method

.method private versionText(Ljava/lang/String;III)V
    .locals 9

    .line 579
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 580
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    int-to-float p4, p4

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    div-float/2addr p4, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextScaleX(F)V

    int-to-float v4, p2

    int-to-float v5, p3

    .line 581
    iget v7, p0, Lcom/vino/car3dwall/Hud;->fg:I

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/high16 v6, 0x41800000    # 16.0f

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/vino/car3dwall/Hud;->text(Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 582
    iget-object p1, p0, Lcom/vino/car3dwall/Hud;->ink:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextScaleX(F)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 62
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->close()V

    .line 63
    iget v0, p0, Lcom/vino/car3dwall/Hud;->tex:I

    iget v1, p0, Lcom/vino/car3dwall/Hud;->sliders:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 64
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->glyph:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 65
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->previews:[Landroid/graphics/Bitmap;

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 66
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    return-void
.end method

.method draw(IIZZ)V
    .locals 17

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 90
    iget-object v4, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    monitor-enter v4

    .line 91
    :try_start_0
    iget-object v5, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v5, v5, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    .line 92
    iget-object v6, v5, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    iput-object v6, v1, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    .line 93
    iget-object v6, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v6, v6, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x4

    const/4 v12, 0x3

    if-nez v6, :cond_0

    move v6, v12

    goto :goto_1

    :cond_0
    iget-object v6, v1, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    if-eqz v6, :cond_1

    move v6, v11

    goto :goto_1

    :cond_1
    iget-object v6, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v6, v6, Lcom/vino/car3dwall/Desk;->reveal:F

    cmpl-float v6, v6, v7

    if-gtz v6, :cond_4

    iget-object v6, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v6, v6, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v6, :cond_2

    goto :goto_0

    :cond_2
    if-eqz p4, :cond_3

    move v6, v8

    goto :goto_1

    :cond_3
    move v6, v9

    goto :goto_1

    :cond_4
    :goto_0
    move v6, v10

    .line 94
    :goto_1
    iget v13, v1, Lcom/vino/car3dwall/Hud;->tex:I

    const/16 v14, 0xde1

    invoke-static {v14, v13}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 95
    iget v13, v1, Lcom/vino/car3dwall/Hud;->mode:I

    const/high16 v7, 0x3fc00000    # 1.5f

    if-ne v13, v6, :cond_5

    iget v13, v1, Lcom/vino/car3dwall/Hud;->revision:I

    iget-object v15, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v15, v15, Lcom/vino/car3dwall/Desk;->revision:I

    if-ne v13, v15, :cond_5

    iget-boolean v13, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    if-ne v13, v3, :cond_5

    iget v13, v1, Lcom/vino/car3dwall/Hud;->viewW:I

    if-ne v13, v0, :cond_5

    iget v13, v1, Lcom/vino/car3dwall/Hud;->viewH:I

    if-eq v13, v2, :cond_19

    .line 96
    :cond_5
    iput v0, v1, Lcom/vino/car3dwall/Hud;->viewW:I

    iput v2, v1, Lcom/vino/car3dwall/Hud;->viewH:I

    .line 97
    iput v6, v1, Lcom/vino/car3dwall/Hud;->mode:I

    iget-object v6, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v6, v6, Lcom/vino/car3dwall/Desk;->revision:I

    iput v6, v1, Lcom/vino/car3dwall/Hud;->revision:I

    iput-boolean v3, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    const/4 v6, 0x0

    .line 98
    iput-object v6, v1, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    .line 99
    iget v6, v1, Lcom/vino/car3dwall/Hud;->mode:I

    const/high16 v13, 0x44340000    # 720.0f

    const/high16 v15, 0x44870000    # 1080.0f

    if-ne v6, v8, :cond_6

    int-to-float v6, v0

    div-float/2addr v6, v15

    int-to-float v14, v2

    div-float/2addr v14, v13

    invoke-static {v6, v14}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    goto :goto_2

    :cond_6
    const/high16 v6, 0x3f800000    # 1.0f

    .line 100
    :goto_2
    iget v14, v1, Lcom/vino/car3dwall/Hud;->mode:I

    if-ne v14, v11, :cond_7

    const/16 v14, 0x318

    goto :goto_3

    :cond_7
    if-ne v14, v12, :cond_8

    const/16 v14, 0x378

    goto :goto_3

    :cond_8
    if-ne v14, v10, :cond_9

    iget-object v14, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v14}, Lcom/vino/car3dwall/Desk;->panelWidth()I

    move-result v14

    mul-int/2addr v14, v12

    div-int/2addr v14, v8

    goto :goto_3

    :cond_9
    if-ne v14, v8, :cond_a

    mul-float/2addr v15, v6

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v14

    goto :goto_3

    :cond_a
    const/16 v14, 0x212

    .line 101
    :goto_3
    iget v15, v1, Lcom/vino/car3dwall/Hud;->mode:I

    if-ne v15, v11, :cond_b

    invoke-virtual {v5}, Lcom/vino/car3dwall/Announcements;->height()I

    move-result v3

    :goto_4
    mul-int/2addr v3, v12

    div-int/2addr v3, v8

    goto :goto_5

    :cond_b
    if-ne v15, v12, :cond_c

    const/16 v3, 0x1ec

    goto :goto_5

    :cond_c
    if-ne v15, v10, :cond_d

    iget-object v13, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v13, v3}, Lcom/vino/car3dwall/Desk;->panelHeight(Z)I

    move-result v3

    goto :goto_4

    :cond_d
    if-ne v15, v8, :cond_e

    mul-float/2addr v13, v6

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_5

    :cond_e
    const/16 v3, 0x18b

    .line 102
    :goto_5
    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_f

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    if-ne v8, v14, :cond_f

    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    if-eq v8, v3, :cond_11

    .line 103
    :cond_f
    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_10

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 104
    :cond_10
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v3, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    .line 106
    :cond_11
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v9}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 107
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    if-nez v3, :cond_canvas_reset

    new-instance v3, Landroid/graphics/Canvas;

    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-direct {v3, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v3, v1, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    goto :cond_canvas_ready

    :cond_canvas_reset
    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v8}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v9}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    :cond_canvas_ready

    .line 108
    iget v3, v1, Lcom/vino/car3dwall/Hud;->mode:I

    if-eq v3, v10, :cond_12

    if-lt v3, v12, :cond_13

    :cond_12
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->palette()V

    .line 109
    :cond_13
    iget v3, v1, Lcom/vino/car3dwall/Hud;->mode:I

    if-nez v3, :cond_14

    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v3, :cond_18

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->clock()V

    goto :goto_6

    :cond_14
    if-ne v3, v11, :cond_15

    .line 110
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v3, v7, v7}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-direct {v1, v5}, Lcom/vino/car3dwall/Hud;->announcement(Lcom/vino/car3dwall/Announcements;)V

    goto :goto_6

    :cond_15
    if-ne v3, v12, :cond_16

    .line 111
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v3, v7, v7}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->notice()V

    goto :goto_6

    :cond_16
    if-ne v3, v10, :cond_17

    .line 112
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v3, v7, v7}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->panel()V

    goto :goto_6

    .line 113
    :cond_17
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->c:Landroid/graphics/Canvas;

    invoke-virtual {v3, v6, v6}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Hud;->tyres()V

    .line 114
    :cond_18
    :goto_6
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    const/16 v6, 0xde1

    invoke-static {v6, v9, v3, v9}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 117
    :cond_19
    iget v3, v1, Lcom/vino/car3dwall/Hud;->mode:I

    if-nez v3, :cond_1a

    .line 118
    invoke-static/range {p1 .. p2}, Lcom/vino/car3dwall/Desk;->clockSize(II)F

    move-result v3

    const/high16 v5, 0x42f80000    # 124.0f

    div-float/2addr v3, v5

    int-to-float v5, v0

    const v6, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, v6

    const/high16 v6, 0x42080000    # 34.0f

    mul-float/2addr v6, v3

    sub-float/2addr v5, v6

    .line 119
    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/Desk;->clockTop(I)F

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    mul-float/2addr v7, v3

    sub-float/2addr v6, v7

    :goto_7
    const/high16 v7, 0x3f800000    # 1.0f

    goto/16 :goto_8

    :cond_1a
    if-ne v3, v10, :cond_1b

    .line 121
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v5, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v3, v0, v2, v5}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result v3

    div-float/2addr v3, v7

    .line 122
    iget-object v5, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v6, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v5, v0, v2, v6}, Lcom/vino/car3dwall/Desk;->visibleLeft(IIZ)F

    move-result v5

    .line 123
    iget-object v6, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v7, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v6, v0, v2, v7}, Lcom/vino/car3dwall/Desk;->panelTop(IIZ)F

    move-result v6

    iget-object v7, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v7, v7, Lcom/vino/car3dwall/Desk;->reveal:F

    goto/16 :goto_8

    :cond_1b
    const/high16 v6, 0x3f000000    # 0.5f

    if-ne v3, v11, :cond_1c

    .line 125
    iget-boolean v3, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v5, v0, v2, v3}, Lcom/vino/car3dwall/Announcements;->scale(IIZ)F

    move-result v3

    div-float/2addr v3, v7

    int-to-float v7, v0

    .line 126
    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v3

    sub-float/2addr v7, v8

    mul-float/2addr v6, v7

    iget-boolean v7, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-virtual {v5, v0, v2, v7}, Lcom/vino/car3dwall/Announcements;->top(IIZ)F

    move-result v5

    const/high16 v7, 0x3f800000    # 1.0f

    move/from16 v16, v6

    move v6, v5

    move/from16 v5, v16

    goto :goto_8

    :cond_1c
    if-ne v3, v12, :cond_1d

    .line 128
    iget-boolean v3, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {v0, v2, v3}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v3

    div-float/2addr v3, v7

    int-to-float v5, v0

    .line 129
    iget-object v7, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v3

    sub-float/2addr v5, v7

    mul-float/2addr v5, v6

    iget-boolean v6, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {v0, v2, v6}, Lcom/vino/car3dwall/Desk;->noticeTop(IIZ)F

    move-result v6

    goto :goto_7

    :cond_1d
    int-to-float v3, v0

    .line 131
    iget-object v5, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v3, v5

    int-to-float v7, v2

    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float v8, v7, v8

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget-boolean v8, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {v8, v0, v2}, Lcom/vino/car3dwall/Orbit;->tyreScale(ZII)F

    move-result v8

    mul-float/2addr v5, v8

    .line 132
    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v5

    sub-float/2addr v3, v8

    mul-float/2addr v3, v6

    iget-boolean v8, v1, Lcom/vino/car3dwall/Hud;->viewer:Z

    invoke-static {v8, v0, v2}, Lcom/vino/car3dwall/Orbit;->tyreCenter(ZII)F

    move-result v8

    mul-float/2addr v7, v8

    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v5

    mul-float/2addr v8, v6

    sub-float v6, v7, v8

    const/high16 v7, 0x3f800000    # 1.0f

    move/from16 v16, v5

    move v5, v3

    move/from16 v3, v16

    .line 134
    :goto_8
    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v8}, Lcom/vino/car3dwall/GL$Program;->use()V

    const/16 v8, 0xbe2

    .line 135
    invoke-static {v8}, Landroid/opengl/GLES30;->glEnable(I)V

    const/16 v13, 0x303

    invoke-static {v10, v13}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 136
    iget v10, v1, Lcom/vino/car3dwall/Hud;->mode:I

    const/4 v13, 0x5

    if-lt v10, v12, :cond_1e

    .line 137
    iget-object v10, v1, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v12, "rect"

    invoke-virtual {v10, v12}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v10

    const/4 v12, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v10, v12, v12, v14, v14}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 138
    iget-object v10, v1, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v12, "opacity"

    const/high16 v15, -0x40800000    # -1.0f

    invoke-virtual {v10, v12, v15}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 139
    invoke-static {v13, v9, v11}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    goto :goto_9

    :cond_1e
    const/high16 v14, 0x3f800000    # 1.0f

    .line 141
    :goto_9
    iget-object v10, v1, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v12, "rect"

    invoke-virtual {v10, v12}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v10

    int-to-float v12, v0

    div-float/2addr v5, v12

    int-to-float v15, v2

    div-float/2addr v6, v15

    iget-object v14, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v3

    div-float/2addr v14, v12

    iget-object v8, v1, Lcom/vino/car3dwall/Hud;->layer:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v3

    div-float/2addr v8, v15

    invoke-static {v10, v5, v6, v14, v8}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 142
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v5, "opacity"

    invoke-virtual {v3, v5, v7}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 143
    invoke-static {v13, v9, v11}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 144
    iget v3, v1, Lcom/vino/car3dwall/Hud;->mode:I

    if-nez v3, :cond_20

    .line 145
    invoke-static/range {p1 .. p2}, Lcom/vino/car3dwall/Desk;->settingsScale(II)F

    move-result v0

    .line 146
    iget v3, v1, Lcom/vino/car3dwall/Hud;->sliders:I

    const/16 v5, 0xde1

    invoke-static {v5, v3}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 147
    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v5, "rect"

    invoke-virtual {v3, v5}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v3

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v5, v0

    div-float/2addr v5, v12

    invoke-static/range {p2 .. p2}, Lcom/vino/car3dwall/Desk;->settingsY(I)F

    move-result v2

    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v6, v0

    sub-float/2addr v2, v6

    div-float/2addr v2, v15

    const/high16 v6, 0x42200000    # 40.0f

    mul-float/2addr v6, v0

    div-float/2addr v6, v12

    const/high16 v7, 0x42000000    # 32.0f

    mul-float/2addr v0, v7

    div-float/2addr v0, v15

    invoke-static {v3, v5, v2, v6, v0}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 148
    iget-object v0, v1, Lcom/vino/car3dwall/Hud;->gl:Lcom/vino/car3dwall/GL$Program;

    const-string v2, "opacity"

    iget-object v3, v1, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    if-eqz v3, :cond_1f

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_1f
    const v15, 0x3f4ccccd    # 0.8f

    :goto_a
    invoke-virtual {v0, v2, v15}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 149
    invoke-static {v13, v9, v11}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    :cond_20
    const/16 v0, 0xbe2

    .line 151
    invoke-static {v0}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 152
    monitor-exit v4

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method presented(J)V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->reported:Lcom/vino/car3dwall/Notice;

    if-eq v0, v1, :cond_0

    .line 84
    iput-object v0, p0, Lcom/vino/car3dwall/Hud;->reported:Lcom/vino/car3dwall/Notice;

    .line 85
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v1, p0, Lcom/vino/car3dwall/Hud;->announcement:Lcom/vino/car3dwall/Notice;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Announcements;->presented(Lcom/vino/car3dwall/Notice;)V

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->d:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->reveal:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Hud;->confirmation:Lcom/vino/car3dwall/UploadConfirmation;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/UploadConfirmation;->presented(J)V

    :cond_1
    return-void
.end method
