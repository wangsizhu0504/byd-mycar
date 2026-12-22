.class final Lcom/vino/car3dwall/Desk;
.super Ljava/lang/Object;
.source "Desk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Desk$Panel;
    }
.end annotation


# static fields
.field static final ABC:Ljava/lang/String; = "ABCDEFGHJKLMNPQRSTUVWXYZ"

.field static final AGREE:Landroid/graphics/RectF;

.field static final CLOCK_SWITCH:Landroid/graphics/RectF;

.field static final CONSENT_KEY:Ljava/lang/String; = "usageNoticeV2"

.field static final H:I = 0x308

.field static final LETTERS:Ljava/lang/String; = "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743cABCDEFGHJKLMNPQRSTUVWXYZ0123456789"

.field static final MODES:[Ljava/lang/String;

.field static final NOTICE_H:I = 0x148

.field static final NOTICE_W:I = 0x250

.field static final NUM:Ljava/lang/String; = "0123456789"

.field static final PAINT_CANCEL:Landroid/graphics/RectF;

.field static final PAINT_SAVE:Landroid/graphics/RectF;

.field static final PLATE_CANCEL:Landroid/graphics/RectF;

.field static final PLATE_SAVE:Landroid/graphics/RectF;

.field static final PROVINCES:Ljava/lang/String; = "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c"

.field static final REPORT_DONE:Landroid/graphics/RectF;

.field static final SCENES:[Ljava/lang/String;

.field static final UPLOAD_CANCEL:Landroid/graphics/RectF;

.field static final UPLOAD_SEND:Landroid/graphics/RectF;

.field static final W:I = 0x1bc


# instance fields
.field volatile agreed:Z

.field volatile authorize:Ljava/lang/Runnable;

.field private began:J

.field private final boot:Landroid/content/SharedPreferences;

.field final catalog:Lcom/vino/car3dwall/VehicleCatalog;

.field volatile choose:Ljava/lang/Runnable;

.field private clockDown:Z

.field private clockTap:J

.field private confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

.field private confirmTime:J

.field consent:Ljava/lang/Runnable;

.field private consume:Z

.field cursor:I

.field custom:Lcom/vino/car3dwall/Paints$Finish;

.field private final desktopPanel:Lcom/vino/car3dwall/Desk$Panel;

.field diagnosticConsentChanged:Ljava/lang/Runnable;

.field volatile diagnostics:Z

.field draft:Ljava/lang/String;

.field dropdown:Z

.field final edition:Ljava/lang/String;

.field editor:Lcom/vino/car3dwall/Paints$Editor;

.field volatile finish:I

.field volatile hd:Z

.field volatile mode:I

.field volatile model:Lcom/vino/car3dwall/VehicleEntry;

.field models:Z

.field volatile night:Z

.field volatile onlineEnabled:Z

.field volatile open:Z

.field volatile paint:Lcom/vino/car3dwall/Paints$Finish;

.field paints:Lcom/vino/car3dwall/Paints;

.field private final palettes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/vino/car3dwall/Paints;",
            ">;"
        }
    .end annotation
.end field

.field volatile plate:Ljava/lang/String;

.field prefs:Landroid/content/SharedPreferences;

.field volatile refresh:Ljava/lang/Runnable;

.field reports:Lcom/vino/car3dwall/Reports;

.field reveal:F

.field volatile revision:I

.field settingsPressed:Z

.field volatile showClock:Z

.field private start:F

.field volatile state:Lcom/vino/car3dwall/CarState;

.field private systemNight:I

.field volatile theme:I

.field volatile tipping:Z

.field volatile unlocked:Z

.field private final viewerPanel:Lcom/vino/car3dwall/Desk$Panel;

.field private x0:F

.field private y0:F


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 19
    const-string v0, "\u767d\u5929"

    const-string v1, "\u9ed1\u591c"

    const-string v2, "\u81ea\u52a8"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    .line 20
    const-string v0, "\u6df1\u79cb\u91d1\u97f5"

    const-string v1, "\u51ac\u65e5\u6781\u5149"

    const-string v2, "\u9ed8\u8ba4"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    .line 25
    new-instance v0, Landroid/graphics/RectF;

    const v1, 0x440b8000    # 558.0f

    const/high16 v2, 0x43980000    # 304.0f

    const/high16 v3, 0x42080000    # 34.0f

    const/high16 v4, 0x437c0000    # 252.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    .line 26
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x43a50000    # 330.0f

    const/high16 v2, 0x42780000    # 62.0f

    const/high16 v3, 0x43500000    # 208.0f

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->CLOCK_SWITCH:Landroid/graphics/RectF;

    .line 146
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41d00000    # 26.0f

    const v2, 0x43ba8000    # 373.0f

    const/high16 v3, 0x43580000    # 216.0f

    const/high16 v4, 0x43d60000    # 428.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    .line 147
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v5, 0x43640000    # 228.0f

    const/high16 v6, 0x43d10000    # 418.0f

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    .line 148
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v1, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    .line 149
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v2, 0x43f60000    # 492.0f

    const/high16 v4, 0x44080000    # 544.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    .line 150
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v6, 0x43d00000    # 416.0f

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    .line 151
    new-instance v0, Landroid/graphics/RectF;

    const v2, 0x43ed8000    # 475.0f

    const v4, 0x4403c000    # 527.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    .line 152
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Landroid/content/SharedPreferences;Lcom/vino/car3dwall/VehicleCatalog;)V
    .locals 4

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    sget-object v0, Lcom/vino/car3dwall/CarState;->OFFLINE:Lcom/vino/car3dwall/CarState;

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 51
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    .line 52
    sget-object v1, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    .line 53
    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 133
    new-instance v1, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;-><init>()V

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->diagnosticConsentChanged:Ljava/lang/Runnable;

    .line 163
    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    .line 164
    iget-object v1, p2, Lcom/vino/car3dwall/VehicleCatalog;->edition:Ljava/lang/String;

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->edition:Ljava/lang/String;

    .line 165
    new-instance v1, Lcom/vino/car3dwall/Desk$Panel;

    invoke-virtual {p2}, Lcom/vino/car3dwall/VehicleCatalog;->selectable()Z

    move-result v3

    invoke-direct {v1, v0, v3}, Lcom/vino/car3dwall/Desk$Panel;-><init>(ZZ)V

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->viewerPanel:Lcom/vino/car3dwall/Desk$Panel;

    .line 166
    new-instance v0, Lcom/vino/car3dwall/Desk$Panel;

    invoke-virtual {p2}, Lcom/vino/car3dwall/VehicleCatalog;->selectable()Z

    move-result v1

    invoke-direct {v0, v2, v1}, Lcom/vino/car3dwall/Desk$Panel;-><init>(ZZ)V

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->desktopPanel:Lcom/vino/car3dwall/Desk$Panel;

    .line 167
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->boot:Landroid/content/SharedPreferences;

    .line 168
    sget-object v0, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v0, v0

    const-string v1, "theme"

    invoke-static {p1, v1, v2, v0}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 169
    sget-object v0, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v0, v0

    const-string v1, "light"

    invoke-static {p1, v1, v2, v0}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 170
    iget-object p1, p2, Lcom/vino/car3dwall/VehicleCatalog;->defaultModel:Lcom/vino/car3dwall/VehicleEntry;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 171
    const-string p1, ""

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 172
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void
.end method

.method static clockSize(II)F
    .locals 1

    int-to-float p1, p1

    const v0, 0x3d9ba5e3    # 0.076f

    mul-float/2addr p1, v0

    int-to-float p0, p0

    const v0, 0x3d8b4396    # 0.068f

    mul-float/2addr p0, v0

    .line 244
    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static clockTop(I)F
    .locals 1

    int-to-float p0, p0

    const v0, 0x3e020c4a    # 0.127f

    mul-float/2addr p0, v0

    return p0
.end method

.method private edit(FF)V
    .locals 5

    const/high16 v0, 0x42a00000    # 80.0f

    cmpg-float v0, p2, v0

    const/4 v1, 0x0

    if-gez v0, :cond_1

    const/high16 p2, 0x43b60000    # 364.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    .line 376
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    :cond_0
    return-void

    :cond_1
    const/high16 v0, 0x42b80000    # 92.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_2

    const/high16 v0, 0x431b0000    # 155.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_2

    const/high16 v0, 0x41d00000    # 26.0f

    cmpl-float v2, p1, v0

    if-ltz v2, :cond_2

    const/high16 v2, 0x43d10000    # 418.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_2

    sub-float/2addr p1, v0

    const/high16 p2, 0x42440000    # 49.0f

    div-float/2addr p1, p2

    float-to-int p1, p1

    .line 377
    iput p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    return-void

    :cond_2
    const/high16 v0, 0x43360000    # 182.0f

    cmpl-float v2, p2, v0

    if-ltz v2, :cond_3

    const/high16 v2, 0x43e20000    # 452.0f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_3

    const/high16 v2, 0x41a80000    # 21.0f

    cmpl-float v3, p1, v2

    if-ltz v3, :cond_3

    const/high16 v3, 0x43d20000    # 420.0f

    cmpg-float v3, p1, v3

    if-gez v3, :cond_3

    sub-float/2addr p2, v0

    const/high16 v0, 0x42580000    # 54.0f

    div-float/2addr p2, v0

    float-to-int p2, p2

    const/4 v0, 0x7

    mul-int/2addr p2, v0

    sub-float/2addr p1, v2

    const/high16 v1, 0x42640000    # 57.0f

    div-float/2addr p1, v1

    float-to-int p1, p1

    add-int/2addr p2, p1

    .line 380
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->keys()Ljava/lang/String;

    move-result-object p1

    .line 381
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p2, v1, :cond_5

    .line 382
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    const/4 v3, 0x0

    iget v4, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iget p2, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 383
    iget p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    add-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    goto :goto_0

    .line 385
    :cond_3
    sget-object v0, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    goto :goto_0

    .line 386
    :cond_4
    sget-object v0, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 387
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    const/16 p2, 0x20

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_5

    .line 388
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 389
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "plate"

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "lastNumber"

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    :goto_0
    return-void
.end method

.method private editPaint(FF)V
    .locals 4

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_c

    const/high16 v1, 0x43de0000    # 444.0f

    cmpl-float v1, p1, v1

    if-gtz v1, :cond_c

    cmpg-float v0, p2, v0

    if-ltz v0, :cond_c

    const/high16 v0, 0x440c0000    # 560.0f

    cmpl-float v0, p2, v0

    if-gtz v0, :cond_c

    const/high16 v0, 0x42900000    # 72.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_0

    const v0, 0x43b28000    # 357.0f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/high16 v0, 0x41900000    # 18.0f

    cmpl-float v0, p2, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_2

    const/high16 v0, 0x428c0000    # 70.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_2

    const/high16 v0, 0x43450000    # 197.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    const v0, 0x43b08000    # 353.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_2

    .line 396
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const v0, 0x43898000    # 275.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    .line 397
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    goto/16 :goto_3

    :cond_2
    const/high16 v0, 0x42980000    # 76.0f

    cmpl-float v0, p2, v0

    const/high16 v3, 0x43d00000    # 416.0f

    if-ltz v0, :cond_4

    const/high16 v0, 0x43000000    # 128.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_4

    const/high16 v0, 0x41e00000    # 28.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_4

    cmpg-float v0, p1, v3

    if-gez v0, :cond_4

    .line 399
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/high16 v0, 0x435e0000    # 222.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    goto/16 :goto_3

    .line 400
    :cond_4
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    goto/16 :goto_3

    .line 401
    :cond_5
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 402
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 403
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length p1, p1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 404
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    goto/16 :goto_3

    .line 405
    :cond_6
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_9

    .line 406
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->presetAt(FF)I

    move-result v0

    if-ltz v0, :cond_7

    .line 407
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    aget-object v0, v1, v0

    invoke-virtual {p2, v0}, Lcom/vino/car3dwall/PaintMaterial;->preset(Lcom/vino/car3dwall/PaintMaterial$Preset;)Lcom/vino/car3dwall/PaintMaterial;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->apply(Lcom/vino/car3dwall/PaintMaterial;)V

    goto :goto_2

    :cond_7
    const v0, 0x43d48000    # 425.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_8

    const v0, 0x43ee8000    # 477.0f

    cmpg-float p2, p2, v0

    if-gez p2, :cond_8

    const/high16 p2, 0x437a0000    # 250.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_8

    cmpg-float p1, p1, v3

    if-gez p1, :cond_8

    .line 408
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    sget-object p2, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->apply(Lcom/vino/car3dwall/PaintMaterial;)V

    .line 409
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    goto :goto_3

    :cond_9
    const v0, 0x439a8000    # 309.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_a

    const/high16 v0, 0x43b40000    # 360.0f

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_a

    const/high16 v0, 0x42600000    # 56.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_a

    const/high16 v1, 0x43a00000    # 320.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_a

    .line 410
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    sub-float/2addr p1, v0

    const/high16 v0, 0x42300000    # 44.0f

    div-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p2, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    goto :goto_3

    :cond_a
    const v0, 0x43b78000    # 367.0f

    cmpl-float v1, p2, v0

    if-ltz v1, :cond_b

    const v1, 0x43ec8000    # 473.0f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_b

    const/high16 v1, 0x41c00000    # 24.0f

    cmpl-float v2, p1, v1

    if-ltz v2, :cond_b

    cmpg-float v2, p1, v3

    if-gez v2, :cond_b

    .line 412
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    sub-float/2addr p2, v0

    const/high16 v0, 0x42540000    # 53.0f

    div-float/2addr p2, v0

    float-to-int p2, p2

    mul-int/lit8 p2, p2, 0x8

    sub-float/2addr p1, v1

    const/high16 v0, 0x42440000    # 49.0f

    div-float/2addr p1, v0

    float-to-int p1, p1

    add-int/2addr p2, p1

    invoke-virtual {v2, p2}, Lcom/vino/car3dwall/Paints$Editor;->key(I)V

    .line 413
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    :cond_b
    :goto_3
    return-void

    .line 394
    :cond_c
    :goto_4
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    return-void
.end method

.method static image(IZ)Ljava/lang/String;
    .locals 2

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    const-string p0, "autumn-"

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    const-string p0, "winter-"

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    const-string p0, "night"

    goto :goto_1

    :cond_2
    const-string p0, "day"

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".jpg"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isNight(IIII)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    const/4 p1, 0x2

    if-ne p0, p1, :cond_0

    move v0, v1

    :cond_0
    return v0

    :cond_1
    const/16 p0, 0x20

    if-ne p1, p0, :cond_2

    return v1

    :cond_2
    const/16 v2, 0x10

    if-ne p1, v2, :cond_3

    return v0

    :cond_3
    if-ne p2, p0, :cond_4

    return v1

    :cond_4
    if-ne p2, v2, :cond_5

    return v0

    :cond_5
    const/4 p0, 0x6

    if-lt p3, p0, :cond_6

    const/16 p0, 0x12

    if-lt p3, p0, :cond_7

    :cond_6
    move v0, v1

    :cond_7
    return v0
.end method

.method static synthetic lambda$new$0()V
    .locals 0

    return-void
.end method

.method static noticeScale(IIZ)F
    .locals 2

    int-to-float v0, p0

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44140000    # 592.0f

    div-float/2addr v0, v1

    int-to-float v1, p1

    if-eqz p2, :cond_0

    const p0, 0x3f28f5c3    # 0.66f

    goto :goto_0

    :cond_0
    if-ge p0, p1, :cond_1

    const p0, 0x3ef0a3d7    # 0.47f

    goto :goto_0

    :cond_1
    const p0, 0x3eb851ec    # 0.36f

    :goto_0
    mul-float/2addr v1, p0

    const/high16 p0, 0x43a40000    # 328.0f

    div-float/2addr v1, p0

    .line 247
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static noticeTop(IIZ)F
    .locals 4

    const/high16 v0, 0x43a40000    # 328.0f

    .line 250
    invoke-static {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v1

    mul-float/2addr v1, v0

    int-to-float v0, p1

    sub-float v2, v0, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    if-ge p0, p1, :cond_1

    const p0, 0x3f2e147b    # 0.68f

    goto :goto_0

    :cond_1
    const p0, 0x3f1eb852    # 0.62f

    :goto_0
    mul-float/2addr v0, p0

    sub-float/2addr v0, v1

    .line 252
    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :goto_1
    return v2
.end method

.method private static option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I
    .locals 0

    .line 159
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_0

    if-ge p0, p3, :cond_0

    move p2, p0

    :cond_0
    return p2
.end method

.method private rememberBackground()V
    .locals 3

    .line 190
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->boot:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "theme"

    iget v2, p0, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "light"

    iget v2, p0, Lcom/vino/car3dwall/Desk;->mode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private restorePaint()V
    .locals 12

    .line 69
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v2, v2, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    sget-object v3, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vino/car3dwall/Paints;

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    .line 71
    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    const-string v3, "finish"

    const/4 v4, 0x0

    if-ne v0, v2, :cond_1

    .line 72
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v2

    invoke-static {v0, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 73
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iget v2, p0, Lcom/vino/car3dwall/Desk;->finish:I

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 76
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "paint."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, -0x1

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_2

    .line 78
    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 79
    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    aget-object v1, v2, v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget v2, v2, Lcom/vino/car3dwall/Paints;->defaultIndex:I

    aget-object v1, v1, v2

    :goto_0
    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    .line 80
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const v2, 0xffffff

    and-int/2addr v1, v2

    .line 81
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    invoke-virtual {v2, v1}, Lcom/vino/car3dwall/Paints;->index(I)I

    move-result v2

    if-ltz v2, :cond_3

    .line 82
    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".chosenCustom"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    const/4 v4, 0x1

    .line 83
    :cond_4
    const-string v3, ".custom"

    if-nez v4, :cond_6

    iget-object v5, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_1

    .line 84
    :cond_5
    sget-object v5, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    goto :goto_2

    :cond_6
    :goto_1
    sget-object v5, Lcom/vino/car3dwall/PaintMaterial;->LEGACY:Lcom/vino/car3dwall/PaintMaterial;

    .line 85
    :goto_2
    new-instance v6, Lcom/vino/car3dwall/PaintMaterial;

    iget-object v7, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".rough100"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget v9, v5, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iget-object v8, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ".metal100"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget v10, v5, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 86
    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iget-object v9, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ".coat100"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iget v5, v5, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    invoke-interface {v9, v10, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-direct {v6, v7, v8, v5}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    .line 87
    new-instance v5, Lcom/vino/car3dwall/Paints$Finish;

    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    iget-object v7, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    :goto_3
    invoke-direct {v5, v1, v6}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    iput-object v5, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz v4, :cond_8

    .line 88
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    goto :goto_4

    :cond_8
    move v0, v2

    :goto_4
    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    if-eqz v4, :cond_9

    .line 89
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    goto :goto_5

    :cond_9
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    aget-object v0, v0, v2

    :goto_5
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void
.end method

.method private savePaint(I)V
    .locals 5

    .line 92
    iput p1, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 93
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    aget-object v0, v0, p1

    :goto_0
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 94
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 95
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    if-ne v1, v2, :cond_1

    const-string v1, "finish"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_2

    .line 97
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "paint."

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 98
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".chosenCustom"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v4, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-ne v3, v4, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 99
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-ne v1, v2, :cond_3

    .line 100
    iget-object v1, v2, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    .line 101
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".custom"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    iget v3, v3, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".rough100"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v1, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".metal100"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v1, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 102
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".coat100"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget v1, v1, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    invoke-interface {v2, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 105
    :cond_3
    :goto_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static scale(II)F
    .locals 5

    int-to-float v0, p0

    const v1, 0x3f68f5c3    # 0.91f

    mul-float/2addr v1, v0

    const/high16 v2, 0x43de0000    # 444.0f

    div-float/2addr v1, v2

    int-to-float v3, p1

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v4

    const/high16 v4, 0x44420000    # 776.0f

    div-float/2addr v3, v4

    .line 216
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    if-le p0, p1, :cond_0

    const p0, 0x3ec7ae14    # 0.39f

    mul-float/2addr v0, p0

    div-float/2addr v0, v2

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40400000    # 3.0f

    :goto_0
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static settingsScale(II)F
    .locals 1

    int-to-float p0, p0

    const/high16 v0, 0x44f00000    # 1920.0f

    div-float/2addr p0, v0

    int-to-float p1, p1

    const/high16 v0, 0x44870000    # 1080.0f

    div-float/2addr p1, v0

    .line 41
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x3f400000    # 0.75f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static settingsY(I)F
    .locals 1

    int-to-float p0, p0

    const v0, 0x3ee147ae    # 0.44f

    mul-float/2addr p0, v0

    return p0
.end method

.method static splitReport(Lcom/vino/car3dwall/Reports$Page;)Z
    .locals 1

    .line 154
    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->UPDATE:Lcom/vino/car3dwall/Reports$Page;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->CHECK_FAILED:Lcom/vino/car3dwall/Reports$Page;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->FAILED:Lcom/vino/car3dwall/Reports$Page;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static swatchX(I)F
    .locals 0

    .line 40
    invoke-static {p0}, Lcom/vino/car3dwall/SettingsLayout;->swatchX(I)F

    move-result p0

    return p0
.end method

.method private tap(FFIIZ)V
    .locals 8

    .line 417
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->editPaint(FF)V

    return-void

    .line 418
    :cond_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    const/high16 v1, 0x41e00000    # 28.0f

    const v2, 0x43b28000    # 357.0f

    const/high16 v3, 0x43d00000    # 416.0f

    const/4 v4, 0x0

    if-eqz v0, :cond_4

    cmpg-float p3, p1, v4

    if-ltz p3, :cond_2

    const/high16 p3, 0x43de0000    # 444.0f

    cmpl-float p3, p1, p3

    if-gtz p3, :cond_2

    cmpg-float p3, p2, v4

    if-ltz p3, :cond_2

    .line 419
    invoke-virtual {p0, p5}, Lcom/vino/car3dwall/Desk;->panelHeight(Z)I

    move-result p3

    int-to-float p3, p3

    cmpl-float p3, p2, p3

    if-gtz p3, :cond_2

    cmpl-float p3, p1, v2

    if-lez p3, :cond_1

    const/high16 p3, 0x428c0000    # 70.0f

    cmpg-float p3, p2, p3

    if-ltz p3, :cond_2

    :cond_1
    cmpl-float p3, p1, v1

    if-ltz p3, :cond_3

    cmpg-float p1, p1, v3

    if-gtz p1, :cond_3

    cmpl-float p1, p2, v3

    if-ltz p1, :cond_3

    const/high16 p1, 0x43ea0000    # 468.0f

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_3

    .line 420
    :cond_2
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->dismissTip()Z

    :cond_3
    return-void

    :cond_4
    cmpg-float v0, p1, v4

    const/4 v5, 0x0

    if-ltz v0, :cond_2a

    .line 423
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->panelWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_2a

    cmpg-float v0, p2, v4

    if-ltz v0, :cond_2a

    invoke-virtual {p0, p5}, Lcom/vino/car3dwall/Desk;->panelHeight(Z)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_5

    goto/16 :goto_5

    .line 424
    :cond_5
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v6, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    const/high16 v7, 0x42a00000    # 80.0f

    if-eq v0, v6, :cond_d

    cmpg-float p3, p2, v7

    if-gez p3, :cond_6

    cmpl-float p3, p1, v2

    if-lez p3, :cond_6

    .line 425
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto/16 :goto_0

    .line 426
    :cond_6
    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz p3, :cond_8

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p3, p3, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {p3}, Lcom/vino/car3dwall/Reports;->awaitingUpload(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result p3

    if-eqz p3, :cond_8

    .line 427
    sget-object p3, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-eqz p3, :cond_7

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto/16 :goto_0

    .line 428
    :cond_7
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz p3, :cond_c

    sget-object p3, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    iget-wide p3, p0, Lcom/vino/car3dwall/Desk;->confirmTime:J

    invoke-virtual {p1, p2, p3, p4}, Lcom/vino/car3dwall/Reports;->confirmUpload(Lcom/vino/car3dwall/UploadConfirmation;J)V

    goto :goto_0

    .line 429
    :cond_8
    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-nez p3, :cond_9

    const/high16 p3, 0x42820000    # 65.0f

    cmpl-float p3, p1, p3

    if-ltz p3, :cond_9

    const p3, 0x43bd8000    # 379.0f

    cmpg-float p3, p1, p3

    if-gtz p3, :cond_9

    const/high16 p3, 0x43520000    # 210.0f

    cmpl-float p3, p2, p3

    if-ltz p3, :cond_9

    const/high16 p3, 0x43840000    # 264.0f

    cmpg-float p3, p2, p3

    if-gez p3, :cond_9

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    const-string p2, "https://github.com/wangsizhu0504/byd-mycar"

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Reports;->openLink(Ljava/lang/String;)Z

    goto :goto_0

    .line 430
    :cond_9
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p3, p3, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {p3}, Lcom/vino/car3dwall/Desk;->splitReport(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result p3

    if-eqz p3, :cond_b

    .line 431
    sget-object p3, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-eqz p3, :cond_a

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_0

    .line 432
    :cond_a
    sget-object p3, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    goto :goto_0

    .line 433
    :cond_b
    sget-object p3, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    :cond_c
    :goto_0
    return-void

    .line 436
    :cond_d
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_14

    cmpg-float p3, p2, v7

    if-gez p3, :cond_f

    const p2, 0x43b38000    # 359.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_e

    .line 438
    invoke-virtual {p0, v5}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    goto :goto_2

    .line 439
    :cond_e
    iput-boolean v5, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    goto :goto_2

    :cond_f
    const p3, 0x43c18000    # 387.0f

    cmpl-float p3, p2, p3

    if-ltz p3, :cond_13

    const/high16 p3, 0x43e30000    # 454.0f

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_13

    .line 441
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    iget-boolean p2, p2, Lcom/vino/car3dwall/CarState;->canRequest:Z

    if-eqz p2, :cond_10

    const/16 p2, 0x93

    goto :goto_1

    :cond_10
    const/16 p2, 0xd8

    :goto_1
    int-to-float p2, p2

    cmpg-float p2, p1, p2

    if-gez p2, :cond_11

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_2

    .line 442
    :cond_11
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    iget-boolean p2, p2, Lcom/vino/car3dwall/CarState;->canRequest:Z

    if-eqz p2, :cond_12

    const p2, 0x43898000    # 275.0f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_12

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->authorize:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_2

    .line 443
    :cond_12
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->prepare()V

    :cond_13
    :goto_2
    return-void

    .line 447
    :cond_14
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v0, :cond_15

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->edit(FF)V

    return-void

    .line 448
    :cond_15
    invoke-virtual {p0, p5}, Lcom/vino/car3dwall/Desk;->panelFor(Z)Lcom/vino/car3dwall/Desk$Panel;

    move-result-object v0

    .line 449
    iget-boolean v2, p0, Lcom/vino/car3dwall/Desk;->models:Z

    if-eqz v2, :cond_17

    .line 450
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    int-to-float p3, p3

    sub-float/2addr p2, p3

    sub-float/2addr p2, v1

    const/high16 p3, 0x40a00000    # 5.0f

    sub-float p3, p2, p3

    const/high16 p4, 0x42380000    # 46.0f

    div-float/2addr p3, p4

    float-to-int p3, p3

    .line 452
    invoke-static {p1}, Lcom/vino/car3dwall/SettingsLayout;->inControl(F)Z

    move-result p1

    if-eqz p1, :cond_16

    cmpl-float p1, p2, v4

    if-ltz p1, :cond_16

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object p1, p1, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    mul-int/lit8 p1, p1, 0x2e

    add-int/lit8 p1, p1, 0x8

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_16

    if-ltz p3, :cond_16

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object p1, p1, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p3, p1, :cond_16

    .line 453
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object p1, p1, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/vino/car3dwall/VehicleEntry;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 454
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 456
    :cond_16
    iput-boolean v5, p0, Lcom/vino/car3dwall/Desk;->models:Z

    return-void

    .line 458
    :cond_17
    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->dropdown:Z

    if-eqz v1, :cond_19

    .line 459
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->scene:I

    int-to-float p3, p3

    sub-float/2addr p2, p3

    const/high16 p3, 0x41b80000    # 23.0f

    sub-float/2addr p2, p3

    .line 460
    invoke-static {p1}, Lcom/vino/car3dwall/SettingsLayout;->inControl(F)Z

    move-result p1

    if-eqz p1, :cond_18

    cmpl-float p1, p2, v4

    if-ltz p1, :cond_18

    const/high16 p1, 0x43220000    # 162.0f

    cmpg-float p1, p2, p1

    if-gez p1, :cond_18

    const/high16 p1, 0x42580000    # 54.0f

    div-float/2addr p2, p1

    float-to-int p1, p2

    .line 461
    iput p1, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 462
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "theme"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 463
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 465
    :cond_18
    iput-boolean v5, p0, Lcom/vino/car3dwall/Desk;->dropdown:Z

    return-void

    :cond_19
    const/high16 v1, 0x42780000    # 62.0f

    cmpg-float v2, p2, v1

    const/4 v6, 0x1

    if-gez v2, :cond_1c

    .line 469
    invoke-virtual {p0, p3, p4, p5}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result v0

    .line 470
    iget v2, p0, Lcom/vino/car3dwall/Desk;->x0:F

    invoke-virtual {p0, p3, p4, p5}, Lcom/vino/car3dwall/Desk;->visibleLeft(IIZ)F

    move-result v3

    sub-float/2addr v2, v3

    div-float/2addr v2, v0

    iget v3, p0, Lcom/vino/car3dwall/Desk;->y0:F

    invoke-virtual {p0, p3, p4, p5}, Lcom/vino/car3dwall/Desk;->panelTop(IIZ)F

    move-result p3

    sub-float/2addr v3, p3

    div-float/2addr v3, v0

    const p3, 0x43a68000    # 333.0f

    cmpl-float p4, p1, p3

    if-lez p4, :cond_1a

    cmpl-float p3, v2, p3

    if-lez p3, :cond_1a

    cmpl-float p3, v3, v4

    if-ltz p3, :cond_1a

    cmpg-float p3, v3, v1

    if-gez p3, :cond_1a

    .line 471
    invoke-virtual {p0, v5}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    goto :goto_3

    .line 472
    :cond_1a
    sget-object p3, Lcom/vino/car3dwall/Desk;->CLOCK_SWITCH:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_1b

    invoke-virtual {p3, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 473
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    xor-int/2addr p1, v6

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    const-wide/16 p1, 0x0

    .line 474
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->clockTap:J

    .line 475
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "showClock"

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1b
    :goto_3
    return-void

    .line 479
    :cond_1c
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {p3}, Lcom/vino/car3dwall/VehicleCatalog;->selectable()Z

    move-result p3

    const/high16 p4, 0x41c00000    # 24.0f

    if-eqz p3, :cond_1d

    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->model:I

    int-to-float p3, p3

    sub-float p3, p2, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p3, p4

    if-gez p3, :cond_1d

    invoke-static {p1}, Lcom/vino/car3dwall/SettingsLayout;->inControl(F)Z

    move-result p3

    if-eqz p3, :cond_1d

    iput-boolean v6, p0, Lcom/vino/car3dwall/Desk;->models:Z

    return-void

    .line 480
    :cond_1d
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->colors:I

    int-to-float p3, p3

    sub-float p3, p2, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const/high16 v1, 0x41d00000    # 26.0f

    cmpg-float p3, p3, v1

    if-gez p3, :cond_1f

    cmpl-float p3, p1, p4

    if-ltz p3, :cond_1f

    cmpg-float p3, p1, v3

    if-gez p3, :cond_1f

    .line 481
    invoke-static {p1}, Lcom/vino/car3dwall/SettingsLayout;->swatch(F)I

    move-result p1

    .line 482
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length p2, p2

    if-ge p1, p2, :cond_1e

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    goto/16 :goto_4

    .line 483
    :cond_1e
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length p2, p2

    if-ne p1, p2, :cond_29

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz p1, :cond_29

    .line 484
    new-instance p1, Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-direct {p1, p2, p3}, Lcom/vino/car3dwall/Paints$Editor;-><init>(Lcom/vino/car3dwall/Paints$Finish;Z)V

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 485
    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    goto/16 :goto_4

    .line 487
    :cond_1f
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->scene:I

    int-to-float p3, p3

    sub-float p3, p2, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p3, p4

    if-gez p3, :cond_20

    iput-boolean v6, p0, Lcom/vino/car3dwall/Desk;->dropdown:Z

    goto/16 :goto_4

    .line 488
    :cond_20
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->day:I

    int-to-float p3, p3

    sub-float p3, p2, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p3, p4

    if-gez p3, :cond_21

    invoke-static {p1}, Lcom/vino/car3dwall/SettingsLayout;->inControl(F)Z

    move-result p3

    if-eqz p3, :cond_21

    const/4 p2, 0x3

    .line 489
    invoke-static {p1, p2}, Lcom/vino/car3dwall/SettingsLayout;->segment(FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 490
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 491
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "light"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->mode:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 492
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    goto/16 :goto_4

    .line 493
    :cond_21
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->plate:I

    int-to-float p3, p3

    sub-float p3, p2, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p3, p4

    const/4 v1, 0x2

    if-gez p3, :cond_23

    invoke-static {p1}, Lcom/vino/car3dwall/SettingsLayout;->inControl(F)Z

    move-result p3

    if-eqz p3, :cond_23

    .line 494
    invoke-static {p1, v1}, Lcom/vino/car3dwall/SettingsLayout;->segment(FI)I

    move-result p1

    if-nez p1, :cond_22

    const-string p1, ""

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "plate"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_4

    .line 495
    :cond_22
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string p2, "lastNumber"

    const-string p3, "        "

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iput v5, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    goto/16 :goto_4

    .line 496
    :cond_23
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->quality:I

    int-to-float p3, p3

    sub-float p3, p2, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p3, p4

    if-gez p3, :cond_25

    invoke-static {p1}, Lcom/vino/car3dwall/SettingsLayout;->inControl(F)Z

    move-result p3

    if-eqz p3, :cond_25

    .line 497
    invoke-static {p1, v1}, Lcom/vino/car3dwall/SettingsLayout;->segment(FI)I

    move-result p1

    if-nez p1, :cond_24

    move v5, v6

    :cond_24
    iput-boolean v5, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 498
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "hd"

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_4

    .line 499
    :cond_25
    goto :cond_26

    .line 500
    :cond_26
    iget-object p3, v0, Lcom/vino/car3dwall/Desk$Panel;->update:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-eqz p3, :cond_27

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->check()V

    goto :goto_4

    .line 501
    :cond_27
    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->diagnosticY:I

    iget p4, v0, Lcom/vino/car3dwall/Desk$Panel;->row:I

    div-int/2addr p4, v1

    sub-int/2addr p3, p4

    int-to-float p3, p3

    cmpl-float p3, p2, p3

    if-ltz p3, :cond_28

    iget p3, v0, Lcom/vino/car3dwall/Desk$Panel;->diagnosticY:I

    iget p4, v0, Lcom/vino/car3dwall/Desk$Panel;->row:I

    div-int/2addr p4, v1

    add-int/2addr p3, p4

    int-to-float p3, p3

    cmpg-float p3, p2, p3

    if-gez p3, :cond_28

    iput-boolean v6, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    goto :goto_4

    .line 502
    :cond_28
    iget-object p3, v0, Lcom/vino/car3dwall/Desk$Panel;->confirm:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_29

    .line 503
    invoke-virtual {p0, v5}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    if-eqz p5, :cond_29

    .line 504
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_29
    :goto_4
    return-void

    .line 423
    :cond_2a
    :goto_5
    invoke-virtual {p0, v5}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void
.end method

.method private updateTime()V
    .locals 5

    .line 211
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->mode:I

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    iget v1, v1, Lcom/vino/car3dwall/CarState;->dayNightMode:I

    iget v2, p0, Lcom/vino/car3dwall/Desk;->systemNight:I

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/vino/car3dwall/Desk;->isNight(IIII)Z

    move-result v0

    :goto_0
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->night:Z

    .line 212
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void
.end method


# virtual methods
.method declared-synchronized animate(J)Z
    .locals 7

    monitor-enter p0

    .line 272
    :try_start_0
    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 273
    :cond_0
    :try_start_1
    iget v0, p0, Lcom/vino/car3dwall/Desk;->start:F

    iget-boolean v4, p0, Lcom/vino/car3dwall/Desk;->open:Z

    iget-wide v5, p0, Lcom/vino/car3dwall/Desk;->began:J

    sub-long v5, p1, v5

    invoke-static {v0, v4, v5, v6}, Lcom/vino/car3dwall/SettingsLayout;->reveal(FZJ)F

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    .line 274
    iget-wide v4, p0, Lcom/vino/car3dwall/Desk;->began:J

    sub-long/2addr p1, v4

    const-wide/16 v4, 0x15e

    cmp-long p1, p1, v4

    if-ltz p1, :cond_1

    iput-wide v2, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 275
    :cond_1
    iget-wide p1, p0, Lcom/vino/car3dwall/Desk;->began:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    cmp-long p1, p1, v2

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized cancelPaint()Z
    .locals 2

    monitor-enter p0

    .line 108
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 109
    :try_start_1
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 110
    iget v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v1, v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iget v1, p0, Lcom/vino/car3dwall/Desk;->finish:I

    aget-object v0, v0, v1

    :goto_0
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 111
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized dismissTip()Z
    .locals 2

    monitor-enter p0

    .line 256
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 257
    :cond_0
    :try_start_1
    iput-boolean v1, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 258
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 259
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method editingPaint()Z
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method declared-synchronized fallback(Lcom/vino/car3dwall/VehicleEntry;)Z
    .locals 2

    monitor-enter p0

    .line 125
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->fallback(Lcom/vino/car3dwall/VehicleEntry;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 126
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-eq v1, p1, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    .line 128
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "hanModel"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    monitor-exit p0

    return v0

    .line 126
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method image()Ljava/lang/String;
    .locals 2

    .line 214
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-static {v0, v1}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method keys()Ljava/lang/String;
    .locals 2

    .line 374
    iget v0, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    if-nez v0, :cond_0

    const-string v0, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c"

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "ABCDEFGHJKLMNPQRSTUVWXYZ"

    goto :goto_0

    :cond_1
    const-string v0, "0123456789ABCDEFGHJKLMNPQRSTUVWXYZ"

    :goto_0
    return-object v0
.end method

.method left(IIZ)F
    .locals 2

    if-le p1, p2, :cond_1

    int-to-float p1, p1

    if-eqz p3, :cond_0

    const p2, 0x3d1ba5e3    # 0.038f

    goto :goto_0

    :cond_0
    const p2, 0x3db020c5    # 0.086f

    :goto_0
    mul-float/2addr p1, p2

    goto :goto_1

    :cond_1
    int-to-float v0, p1

    .line 226
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->panelWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result p1

    mul-float/2addr v1, p1

    sub-float/2addr v0, v1

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    :goto_1
    return p1
.end method

.method loadPaints(Landroid/content/res/AssetManager;)V
    .locals 4

    .line 60
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, "paints.json"

    invoke-static {p1, v1}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 61
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object p1, p1, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/vino/car3dwall/VehicleEntry;

    .line 62
    iget-object v2, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    iget-object v3, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Paints;->read(Lorg/json/JSONObject;)Lcom/vino/car3dwall/Paints;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 65
    :catch_0
    const-string p1, "HanRender"

    const-string v0, "Invalid or missing paints.json; using original colours"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method mainPanel()Z
    .locals 2

    .line 218
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->unlocked:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method paintName()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Finish;->name:Ljava/lang/String;

    return-object v0
.end method

.method declared-synchronized panel(Z)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 262
    :try_start_0
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 263
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    .line 264
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    const/4 v1, 0x0

    .line 265
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 266
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->open:Z

    .line 267
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->dropdown:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->models:Z

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 268
    iget p1, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    iput p1, p0, Lcom/vino/car3dwall/Desk;->start:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 269
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method panelFor(Z)Lcom/vino/car3dwall/Desk$Panel;
    .locals 0

    if-eqz p1, :cond_0

    .line 37
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->viewerPanel:Lcom/vino/car3dwall/Desk$Panel;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->desktopPanel:Lcom/vino/car3dwall/Desk$Panel;

    :goto_0
    return-object p1
.end method

.method panelHeight(Z)I
    .locals 3

    .line 229
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    if-eqz v0, :cond_0

    const/16 p1, 0x1ec

    return p1

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 231
    :cond_1
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->unlocked:Z

    const/16 v1, 0x1dc

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-eq v0, v2, :cond_2

    return v1

    .line 232
    :cond_2
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_3

    return v1

    .line 233
    :cond_3
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Desk;->panelFor(Z)Lcom/vino/car3dwall/Desk$Panel;

    move-result-object p1

    iget p1, p1, Lcom/vino/car3dwall/Desk$Panel;->height:I

    return p1

    :cond_4
    :goto_0
    const/16 p1, 0x230

    return p1
.end method

.method panelScale(IIZ)F
    .locals 1

    .line 238
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Desk;->scale(II)F

    move-result p1

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p2, p2

    const p3, 0x3ef0a3d7    # 0.47f

    mul-float/2addr p2, p3

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->desktopPanel:Lcom/vino/car3dwall/Desk$Panel;

    iget p3, p3, Lcom/vino/car3dwall/Desk$Panel;->height:I

    const/16 v0, 0x230

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p2, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    :goto_0
    return p1
.end method

.method panelTop(IIZ)F
    .locals 2

    if-eqz p3, :cond_0

    int-to-float p3, p2

    const/4 v0, 0x1

    .line 242
    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/Desk;->panelHeight(Z)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, p1, p2, v0}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result p1

    mul-float/2addr v1, p1

    sub-float/2addr p3, v1

    const/high16 p1, 0x3f000000    # 0.5f

    :goto_0
    mul-float/2addr p3, p1

    goto :goto_1

    :cond_0
    int-to-float p3, p2

    if-ge p1, p2, :cond_1

    const p1, 0x3e570a3d    # 0.21f

    goto :goto_0

    :cond_1
    const p1, 0x3e19999a    # 0.15f

    goto :goto_0

    :goto_1
    return p3
.end method

.method panelWidth()I
    .locals 1

    const/16 v0, 0x1bc

    return v0
.end method

.method declared-synchronized presented(Lcom/vino/car3dwall/VehicleEntry;)V
    .locals 2

    monitor-enter p0

    .line 122
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hanModel"

    iget-object p1, p1, Lcom/vino/car3dwall/VehicleEntry;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized restore(Landroid/content/SharedPreferences;)V
    .locals 5

    monitor-enter p0

    .line 175
    :try_start_0
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    .line 176
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {v0}, Lcom/vino/car3dwall/VehicleCatalog;->selectable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    const-string v1, "hanModel"

    const-string v2, ""

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/VehicleCatalog;->restore(Ljava/lang/String;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object v0, v0, Lcom/vino/car3dwall/VehicleCatalog;->defaultModel:Lcom/vino/car3dwall/VehicleEntry;

    :goto_0
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 177
    const-string v0, "theme"

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 178
    const-string v0, "light"

    const-string v1, "night"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    const-string v1, "night"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto :goto_1

    :cond_1
    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    sget-object v4, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v4, v4

    invoke-static {p1, v0, v1, v4}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 179
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 180
    const-string v0, "showClock"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 181
    const-string v0, "hd"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 182
    const-string v0, "plate"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 183
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 184
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 185
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 186
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->agreed:Z

    .line 187
    iput-boolean v3, p0, Lcom/vino/car3dwall/Desk;->unlocked:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 188
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized touch(Landroid/view/MotionEvent;IIZZ)Z
    .locals 17

    move-object/from16 v7, p0

    move/from16 v0, p2

    move/from16 v5, p3

    move/from16 v6, p4

    monitor-enter p0

    .line 278
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v8

    .line 279
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/Desk;->clockSize(II)F

    move-result v3

    .line 280
    iget-boolean v4, v7, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/4 v9, 0x1

    if-eqz v4, :cond_0

    iget-object v4, v7, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v4, v4, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v4, v4, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-eqz v4, :cond_0

    .line 281
    iget-object v1, v7, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    move-object/from16 v4, p1

    invoke-virtual {v1, v4, v0, v5, v6}, Lcom/vino/car3dwall/Announcements;->touch(Landroid/view/MotionEvent;IIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 282
    monitor-exit p0

    return v9

    :cond_0
    move-object/from16 v4, p1

    .line 284
    :try_start_1
    iget-boolean v10, v7, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/high16 v12, 0x7fc00000    # Float.NaN

    const-wide/high16 v13, 0x4032000000000000L    # 18.0

    const/4 v15, 0x5

    const/4 v11, 0x3

    if-nez v10, :cond_5

    if-nez v8, :cond_1

    .line 285
    iput v1, v7, Lcom/vino/car3dwall/Desk;->x0:F

    iput v2, v7, Lcom/vino/car3dwall/Desk;->y0:F

    :cond_1
    if-eq v8, v11, :cond_2

    if-eq v8, v15, :cond_2

    const/4 v3, 0x2

    if-ne v8, v3, :cond_3

    .line 286
    iget v3, v7, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v3, v1, v3

    float-to-double v3, v3

    iget v10, v7, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v10, v2, v10

    float-to-double v10, v10

    .line 287
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    cmpl-double v3, v3, v13

    if-ltz v3, :cond_3

    :cond_2
    iput v12, v7, Lcom/vino/car3dwall/Desk;->x0:F

    :cond_3
    if-ne v8, v9, :cond_4

    .line 288
    iget v3, v7, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v3, v1, v3

    float-to-double v3, v3

    iget v8, v7, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v8, v2, v8

    float-to-double v10, v8

    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    cmpg-double v3, v3, v13

    if-gez v3, :cond_4

    .line 289
    invoke-static/range {p2 .. p4}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v3

    int-to-float v4, v0

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v4, v8

    sub-float/2addr v1, v4

    div-float/2addr v1, v3

    const/high16 v8, 0x43940000    # 296.0f

    add-float/2addr v1, v8

    .line 291
    invoke-static/range {p2 .. p4}, Lcom/vino/car3dwall/Desk;->noticeTop(IIZ)F

    move-result v0

    .line 292
    sget-object v5, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    sub-float/2addr v2, v0

    div-float/2addr v2, v3

    invoke-virtual {v5, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_4

    iget v1, v7, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float/2addr v1, v4

    div-float/2addr v1, v3

    add-float/2addr v1, v8

    iget v2, v7, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float/2addr v2, v0

    div-float/2addr v2, v3

    invoke-virtual {v5, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 294
    iput-boolean v9, v7, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 295
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "usageNoticeV2"

    invoke-interface {v0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 296
    iput-boolean v9, v7, Lcom/vino/car3dwall/Desk;->agreed:Z

    iget v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v9

    iput v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    .line 297
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->consent:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 300
    :cond_4
    monitor-exit p0

    return v9

    :cond_5
    const-wide/16 v13, 0x0

    const/4 v10, 0x0

    if-nez v8, :cond_c

    .line 303
    :try_start_2
    iput v1, v7, Lcom/vino/car3dwall/Desk;->x0:F

    iput v2, v7, Lcom/vino/car3dwall/Desk;->y0:F

    .line 304
    iput-object v10, v7, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 305
    iget-boolean v10, v7, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v10, :cond_6

    iget-object v10, v7, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v10}, Lcom/vino/car3dwall/Reports;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object v10

    goto :goto_0

    :cond_6
    const/4 v10, 0x0

    :goto_0
    if-eqz v10, :cond_7

    .line 306
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Lcom/vino/car3dwall/UploadConfirmation;->accepts(J)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 307
    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result v11

    .line 308
    sget-object v12, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->visibleLeft(IIZ)F

    move-result v16

    sub-float v16, v1, v16

    div-float v15, v16, v11

    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->panelTop(IIZ)F

    move-result v16

    sub-float v16, v2, v16

    div-float v11, v16, v11

    invoke-virtual {v12, v15, v11}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 309
    iput-object v10, v7, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 310
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v10

    iput-wide v10, v7, Lcom/vino/car3dwall/Desk;->confirmTime:J

    .line 313
    :cond_7
    iget-boolean v10, v7, Lcom/vino/car3dwall/Desk;->showClock:Z

    if-eqz v10, :cond_8

    iget-boolean v10, v7, Lcom/vino/car3dwall/Desk;->open:Z

    if-nez v10, :cond_8

    if-nez p5, :cond_8

    int-to-float v10, v0

    const v11, 0x3d03126f    # 0.032f

    mul-float/2addr v11, v10

    cmpl-float v11, v1, v11

    if-ltz v11, :cond_8

    const v11, 0x3d6978d5    # 0.057f

    mul-float/2addr v10, v11

    const v11, 0x4089999a    # 4.3f

    mul-float/2addr v11, v3

    add-float/2addr v10, v11

    cmpg-float v10, v1, v10

    if-gez v10, :cond_8

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/Desk;->clockTop(I)F

    move-result v10

    const v11, 0x3eb33333    # 0.35f

    mul-float/2addr v11, v3

    sub-float/2addr v10, v11

    cmpl-float v10, v2, v10

    if-lez v10, :cond_8

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/Desk;->clockTop(I)F

    move-result v10

    const v11, 0x40466666    # 3.1f

    mul-float/2addr v3, v11

    add-float/2addr v10, v3

    cmpg-float v3, v2, v10

    if-gez v3, :cond_8

    move v3, v9

    goto :goto_1

    :cond_8
    const/4 v3, 0x0

    :goto_1
    iput-boolean v3, v7, Lcom/vino/car3dwall/Desk;->clockDown:Z

    .line 314
    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/Desk;->settingsScale(II)F

    move-result v3

    const/high16 v10, 0x42c00000    # 96.0f

    mul-float/2addr v3, v10

    .line 315
    iget-boolean v10, v7, Lcom/vino/car3dwall/Desk;->open:Z

    if-nez v10, :cond_9

    if-nez p5, :cond_9

    const/4 v10, 0x0

    cmpl-float v10, v1, v10

    if-ltz v10, :cond_9

    cmpg-float v10, v1, v3

    if-gez v10, :cond_9

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/Desk;->settingsY(I)F

    move-result v10

    sub-float v10, v2, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v3, v11

    cmpg-float v3, v10, v3

    if-gez v3, :cond_9

    move v3, v9

    goto :goto_2

    :cond_9
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, v7, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    if-nez v3, :cond_b

    .line 316
    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->clockDown:Z

    if-nez v3, :cond_b

    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v3, :cond_a

    goto :goto_3

    :cond_a
    const/4 v3, 0x0

    goto :goto_4

    :cond_b
    :goto_3
    move v3, v9

    :goto_4
    iput-boolean v3, v7, Lcom/vino/car3dwall/Desk;->consume:Z

    .line 317
    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->clockDown:Z

    if-nez v3, :cond_c

    iput-wide v13, v7, Lcom/vino/car3dwall/Desk;->clockTap:J

    .line 319
    :cond_c
    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->consume:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v3, :cond_d

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 320
    :cond_d
    :try_start_3
    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v3, :cond_18

    iget-object v3, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v3, :cond_18

    .line 321
    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result v3

    .line 322
    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->visibleLeft(IIZ)F

    move-result v10

    sub-float v10, v1, v10

    div-float/2addr v10, v3

    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->panelTop(IIZ)F

    move-result v11

    sub-float v11, v2, v11

    div-float/2addr v11, v3

    if-nez v8, :cond_e

    .line 324
    iget-object v3, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {v3, v10, v11}, Lcom/vino/car3dwall/Paints$Editor;->begin(FF)V

    .line 325
    iget-object v3, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v3, :cond_e

    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Paints$Editor;->shown()Lcom/vino/car3dwall/Paints$Finish;

    move-result-object v0

    iput-object v0, v7, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v9

    iput v0, v7, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return v9

    :cond_e
    const/4 v3, 0x3

    if-eq v8, v3, :cond_10

    const/4 v3, 0x5

    if-ne v8, v3, :cond_f

    goto :goto_5

    :cond_f
    const/4 v3, 0x0

    goto :goto_6

    :cond_10
    :goto_5
    move v3, v9

    .line 328
    :goto_6
    :try_start_4
    iget-object v12, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean v12, v12, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz v12, :cond_13

    if-nez v3, :cond_11

    if-ne v8, v9, :cond_12

    .line 330
    :cond_11
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    .line 331
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object v0, v7, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 332
    iput v0, v7, Lcom/vino/car3dwall/Desk;->x0:F

    .line 333
    iget v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v9

    iput v0, v7, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 335
    :cond_12
    monitor-exit p0

    return v9

    :cond_13
    if-eqz v3, :cond_14

    .line 338
    :try_start_5
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/4 v1, 0x0

    iput v1, v0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, v7, Lcom/vino/car3dwall/Desk;->x0:F
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 339
    monitor-exit p0

    return v9

    .line 341
    :cond_14
    :try_start_6
    iget-object v3, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget v3, v3, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    if-eqz v3, :cond_18

    .line 342
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {v0, v10, v11}, Lcom/vino/car3dwall/Paints$Editor;->move(FF)V

    .line 343
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    if-ne v0, v1, :cond_15

    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget v0, v0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_16

    .line 344
    :cond_15
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object v0, v7, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 345
    iget v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v9

    iput v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_16
    if-ne v8, v9, :cond_17

    .line 347
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/4 v1, 0x0

    iput v1, v0, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->interaction()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 348
    :cond_17
    monitor-exit p0

    return v9

    .line 351
    :cond_18
    :try_start_7
    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    if-eqz v3, :cond_1d

    .line 352
    iget v0, v7, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float/2addr v1, v0

    float-to-double v0, v1

    iget v3, v7, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4032000000000000L    # 18.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_19

    move v0, v9

    goto :goto_7

    :cond_19
    const/4 v0, 0x0

    :goto_7
    if-ne v8, v9, :cond_1a

    if-nez v0, :cond_1a

    .line 353
    invoke-virtual {v7, v9}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    iget-object v1, v7, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Reports;->settings()V

    :cond_1a
    if-eq v8, v9, :cond_1b

    const/4 v1, 0x3

    if-eq v8, v1, :cond_1b

    const/4 v1, 0x5

    if-eq v8, v1, :cond_1b

    if-eqz v0, :cond_1c

    :cond_1b
    const/4 v0, 0x0

    .line 355
    iput-boolean v0, v7, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 356
    :cond_1c
    monitor-exit p0

    return v9

    :cond_1d
    const/4 v3, 0x3

    if-eq v8, v3, :cond_1e

    const/4 v3, 0x5

    if-ne v8, v3, :cond_1f

    :cond_1e
    const/4 v3, 0x0

    .line 358
    :try_start_8
    iput-object v3, v7, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    :cond_1f
    if-ne v8, v9, :cond_22

    .line 359
    iget v3, v7, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v3, v1, v3

    float-to-double v10, v3

    iget v3, v7, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v3, v2, v3

    float-to-double v13, v3

    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    const-wide/high16 v12, 0x4032000000000000L    # 18.0

    cmpg-double v3, v10, v12

    if-gez v3, :cond_22

    .line 360
    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->clockDown:Z

    if-eqz v3, :cond_21

    .line 361
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    .line 362
    iget-wide v2, v7, Lcom/vino/car3dwall/Desk;->clockTap:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_20

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1a4

    cmp-long v2, v2, v4

    if-gez v2, :cond_20

    invoke-virtual {v7, v9}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    const-wide/16 v0, 0x0

    iput-wide v0, v7, Lcom/vino/car3dwall/Desk;->clockTap:J

    goto :goto_8

    .line 363
    :cond_20
    iput-wide v0, v7, Lcom/vino/car3dwall/Desk;->clockTap:J

    goto :goto_8

    .line 364
    :cond_21
    iget-boolean v3, v7, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v3, :cond_22

    .line 365
    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result v3

    .line 366
    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->visibleLeft(IIZ)F

    move-result v4

    sub-float/2addr v1, v4

    div-float v4, v1, v3

    invoke-virtual {v7, v0, v5, v6}, Lcom/vino/car3dwall/Desk;->panelTop(IIZ)F

    move-result v1

    sub-float/2addr v2, v1

    div-float v3, v2, v3

    move-object/from16 v1, p0

    move v2, v4

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/vino/car3dwall/Desk;->tap(FFIIZ)V

    .line 367
    iget-object v0, v7, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 368
    iget v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v9

    iput v0, v7, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_22
    :goto_8
    if-ne v8, v9, :cond_23

    const/4 v0, 0x0

    .line 371
    iput-object v0, v7, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 372
    :cond_23
    monitor-exit p0

    return v9

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized updateTime(I)V
    .locals 0

    monitor-enter p0

    and-int/lit8 p1, p1, 0x30

    .line 201
    :try_start_0
    iput p1, p0, Lcom/vino/car3dwall/Desk;->systemNight:I

    .line 202
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized updateVehicle(Lcom/vino/car3dwall/CarState;)V
    .locals 2

    monitor-enter p0

    .line 205
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    iget v0, v0, Lcom/vino/car3dwall/CarState;->dayNightMode:I

    iget v1, p1, Lcom/vino/car3dwall/CarState;->dayNightMode:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 206
    :goto_0
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    if-eqz v0, :cond_1

    .line 207
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method vehicleDetailAllowed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method visibleLeft(IIZ)F
    .locals 2

    .line 222
    invoke-virtual {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->left(IIZ)F

    move-result v0

    const/high16 v1, 0x42a00000    # 80.0f

    invoke-virtual {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result p1

    mul-float/2addr p1, v1

    const/high16 p2, 0x3f800000    # 1.0f

    iget p3, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    sub-float/2addr p2, p3

    mul-float/2addr p1, p2

    sub-float/2addr v0, p1

    return v0
.end method
