.class final Lcom/vino/car3dwall/Desk;
.super Ljava/lang/Object;
.source "Desk.java"


# static fields
.field static final ABC:Ljava/lang/String; = "ABCDEFGHJKLMNPQRSTUVWXYZ"

.field static final AGREE:Landroid/graphics/RectF;

.field static final CONSENT_KEY:Ljava/lang/String; = "usageNoticeV2"

.field static final DOCK_NAMES:[Ljava/lang/String;

.field static final FPS_30:I = 0x1

.field static final FPS_60:I = 0x2

.field static final FPS_AUTO:I = 0x0

.field static final H:I = 0x230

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

.field static final QUALITY_HIGH:I = 0x2

.field static final QUALITY_LOW:I = 0x0

.field static final QUALITY_STANDARD:I = 0x1

.field static final REPORT_DONE:Landroid/graphics/RectF;

.field static final SCENES:[Ljava/lang/String;

.field static final TAB_LOOK:I = 0x1

.field static final TAB_SCENE:I = 0x0

.field static final TAB_SYSTEM:I = 0x3

.field static final TAB_WIDGETS:I = 0x2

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

.field private clockTap:J

.field private confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

.field private confirmTime:J

.field consent:Ljava/lang/Runnable;

.field cursor:I

.field custom:Lcom/vino/car3dwall/Paints$Finish;

.field diagnosticConsentChanged:Ljava/lang/Runnable;

.field private diagnosticConsentChangedInit:Ljava/lang/Runnable;

.field volatile diagnostics:Z

.field final dockOrder:[I

.field draft:Ljava/lang/String;

.field dropdown:Z

.field final edition:Ljava/lang/String;

.field editor:Lcom/vino/car3dwall/Paints$Editor;

.field volatile finish:I

.field volatile fpsMode:I

.field volatile hd:Z

.field volatile hudHidden:Z

.field lastInteractionMs:J

.field private lastRenderMs:J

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

.field private pressedDock:I

.field volatile refresh:Ljava/lang/Runnable;

.field reports:Lcom/vino/car3dwall/Reports;

.field reveal:F

.field volatile revision:I

.field settingsPressed:Z

.field volatile showClock:Z

.field volatile showDate:Z

.field volatile showDock:Z

.field volatile showStatus:Z

.field volatile snowQuality:I

.field private start:F

.field volatile state:Lcom/vino/car3dwall/CarState;

.field private systemNight:I

.field volatile tab:I

.field volatile theme:I

.field volatile tipping:Z

.field volatile unlocked:Z

.field private x0:F

.field private y0:F


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 35
    const-string v0, "\u767d\u5929"

    const-string v1, "\u9ed1\u591c"

    const-string v2, "\u81ea\u52a8"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    .line 36
    const-string v0, "\u6df1\u79cb\u91d1\u97f5"

    const-string v1, "\u51ac\u65e5\u6781\u5149"

    const-string v2, "\u9ed8\u8ba4"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    .line 37
    const-string v0, "\u7cfb\u7edf"

    const-string v1, "\u9690\u85cf"

    const-string v2, "\u58c1\u7eb8"

    const-string v3, "\u5916\u89c2"

    const-string v4, "\u7ec4\u4ef6"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Desk;->DOCK_NAMES:[Ljava/lang/String;

    .line 49
    new-instance v0, Landroid/graphics/RectF;

    const v1, 0x440b8000    # 558.0f

    const/high16 v2, 0x43980000    # 304.0f

    const/high16 v3, 0x42080000    # 34.0f

    const/high16 v4, 0x437c0000    # 252.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    .line 50
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41d00000    # 26.0f

    const v2, 0x43ba8000    # 373.0f

    const/high16 v3, 0x43580000    # 216.0f

    const/high16 v4, 0x43d60000    # 428.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    .line 51
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v5, 0x43640000    # 228.0f

    const/high16 v6, 0x43d10000    # 418.0f

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    .line 52
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v1, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    .line 53
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v2, 0x43f60000    # 492.0f

    const/high16 v4, 0x44080000    # 544.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    .line 54
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v6, 0x43d00000    # 416.0f

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    .line 55
    new-instance v0, Landroid/graphics/RectF;

    const v2, 0x43ed8000    # 475.0f

    const v4, 0x4403c000    # 527.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    .line 56
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Landroid/content/SharedPreferences;Lcom/vino/car3dwall/VehicleCatalog;)V
    .locals 5

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    sget-object v0, Lcom/vino/car3dwall/CarState;->OFFLINE:Lcom/vino/car3dwall/CarState;

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 102
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    const/4 v0, 0x1

    .line 107
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 108
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 109
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 110
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 112
    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 113
    filled-new-array {v3, v0, v4, v1, v2}, [I

    move-result-object v1

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    const/4 v1, -0x1

    .line 116
    iput v1, p0, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 119
    new-instance v1, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;-><init>()V

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->diagnosticConsentChanged:Ljava/lang/Runnable;

    .line 120
    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    .line 121
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, ""

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->edition:Ljava/lang/String;

    .line 122
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->boot:Landroid/content/SharedPreferences;

    .line 123
    sget-object v2, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v2, v2

    const-string v4, "theme"

    invoke-static {p1, v4, v3, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v2

    iput v2, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 124
    sget-object v2, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v2, v2

    const-string v4, "light"

    invoke-static {p1, v4, v3, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 125
    iget-object p1, p2, Lcom/vino/car3dwall/VehicleCatalog;->defaultModel:Lcom/vino/car3dwall/VehicleEntry;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 126
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 127
    iput v3, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 128
    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 129
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void
.end method

.method private activateDockSlot(I)V
    .locals 1

    .line 705
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget p1, v0, p1

    if-ltz p1, :cond_0

    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    .line 707
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    .line 709
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 710
    const-string v0, "hudHidden"

    invoke-direct {p0, v0, p1}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    const/4 p1, 0x0

    .line 711
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    :cond_1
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

    .line 137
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

.method private diagnosticsTap(FFF)V
    .locals 1

    const/high16 v0, 0x43ee0000    # 476.0f

    .line 916
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p3

    .line 917
    iget v0, p3, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    .line 918
    iget p3, p3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, p3

    const/high16 p3, 0x42a00000    # 80.0f

    cmpg-float p3, p2, p3

    if-gez p3, :cond_1

    const p2, 0x43b38000    # 359.0f

    cmpl-float p1, p1, p2

    const/4 p2, 0x0

    if-lez p1, :cond_0

    .line 921
    invoke-virtual {p0, p2}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    .line 923
    :cond_0
    iput-boolean p2, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 924
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    :cond_1
    const p3, 0x43c18000    # 387.0f

    cmpg-float p3, p2, p3

    if-ltz p3, :cond_4

    const/high16 p3, 0x43e30000    # 454.0f

    cmpl-float p2, p2, p3

    if-lez p2, :cond_2

    goto :goto_0

    .line 931
    :cond_2
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/high16 p2, 0x43580000    # 216.0f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_3

    .line 932
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 933
    :cond_3
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->prepare()V

    :cond_4
    :goto_0
    return-void
.end method

.method private dockSlotAt(FFF)I
    .locals 4

    .line 693
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 696
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-ge v0, v3, :cond_2

    .line 697
    array-length v2, v2

    invoke-static {p3, v2, v0}, Lcom/vino/car3dwall/HudLayout;->dockItem(FII)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private edit(FFF)V
    .locals 5

    const/high16 v0, 0x440c0000    # 560.0f

    .line 941
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p3

    .line 942
    iget v0, p3, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    .line 943
    iget p3, p3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, p3

    const/high16 p3, 0x42a00000    # 80.0f

    cmpg-float p3, p2, p3

    const/4 v0, 0x0

    if-gez p3, :cond_0

    const/high16 p2, 0x43b60000    # 364.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_4

    .line 945
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    return-void

    :cond_0
    const/high16 p3, 0x42b80000    # 92.0f

    cmpl-float p3, p2, p3

    const/4 v1, 0x0

    const/4 v2, 0x7

    if-ltz p3, :cond_1

    const/high16 p3, 0x431b0000    # 155.0f

    cmpg-float p3, p2, p3

    if-gez p3, :cond_1

    const/high16 p3, 0x41d00000    # 26.0f

    cmpl-float v3, p1, p3

    if-ltz v3, :cond_1

    const/high16 v3, 0x43d10000    # 418.0f

    cmpg-float v3, p1, v3

    if-gez v3, :cond_1

    sub-float/2addr p1, p3

    const/high16 p2, 0x42440000    # 49.0f

    div-float/2addr p1, p2

    float-to-int p1, p1

    .line 949
    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    return-void

    :cond_1
    const/high16 p3, 0x43360000    # 182.0f

    cmpl-float v3, p2, p3

    if-ltz v3, :cond_2

    const/high16 v3, 0x43e20000    # 452.0f

    cmpg-float v3, p2, v3

    if-gez v3, :cond_2

    const/high16 v3, 0x41a80000    # 21.0f

    cmpl-float v4, p1, v3

    if-ltz v4, :cond_2

    const/high16 v4, 0x43d20000    # 420.0f

    cmpg-float v4, p1, v4

    if-gez v4, :cond_2

    sub-float/2addr p2, p3

    const/high16 p3, 0x42580000    # 54.0f

    div-float/2addr p2, p3

    float-to-int p2, p2

    mul-int/2addr p2, v2

    sub-float/2addr p1, v3

    const/high16 p3, 0x42640000    # 57.0f

    div-float/2addr p1, p3

    float-to-int p1, p1

    add-int/2addr p2, p1

    .line 954
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->keys()Ljava/lang/String;

    move-result-object p1

    if-ltz p2, :cond_4

    .line 955
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    if-ge p2, p3, :cond_4

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x8

    if-ne p3, v0, :cond_4

    .line 956
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iget v0, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iget v0, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 957
    iget p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    add-int/lit8 p1, p1, 0x1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    .line 958
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    .line 962
    :cond_2
    sget-object p3, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 963
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 964
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    .line 965
    :cond_3
    sget-object p3, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz p1, :cond_4

    const/16 p2, 0x20

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_4

    .line 966
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 967
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 968
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "plate"

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "lastNumber"

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 969
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_4
    return-void
.end method

.method private editPaintTap(FF)V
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

    goto/16 :goto_3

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

    .line 1033
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const v0, 0x43898000    # 275.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    .line 1034
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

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

    .line 1038
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/high16 v0, 0x435e0000    # 222.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    return-void

    .line 1041
    :cond_4
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1042
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    return-void

    .line 1045
    :cond_5
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1046
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    const/4 p1, 0x0

    .line 1047
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 1048
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length p1, p1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 1049
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 1052
    :cond_6
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_9

    .line 1053
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->presetAt(FF)I

    move-result v0

    if-ltz v0, :cond_7

    .line 1054
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    array-length v1, v1

    if-ge v0, v1, :cond_7

    .line 1055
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

    .line 1057
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    sget-object p2, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->apply(Lcom/vino/car3dwall/PaintMaterial;)V

    .line 1059
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void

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

    .line 1063
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    sub-float/2addr p1, v0

    const/high16 v0, 0x42300000    # 44.0f

    div-float/2addr p1, v0

    float-to-int p1, p1

    const/4 v0, 0x5

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p2, Lcom/vino/car3dwall/Paints$Editor;->cursor:I

    return-void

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

    .line 1067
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

    .line 1068
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    :cond_b
    return-void

    .line 1029
    :cond_c
    :goto_3
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    return-void
.end method

.method static image(IZ)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 409
    const-string p0, "autumn-"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "winter-"

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    if-eqz p1, :cond_2

    .line 410
    const-string p1, "night"

    goto :goto_1

    :cond_2
    const-string p1, "day"

    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    return v1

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

    if-lt p3, p0, :cond_7

    const/16 p0, 0x12

    if-lt p3, p0, :cond_6

    goto :goto_0

    :cond_6
    return v0

    :cond_7
    :goto_0
    return v1
.end method

.method static synthetic lambda$new$0()V
    .locals 0

    return-void
.end method

.method private loadDockOrder(Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 342
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 343
    aput v1, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    goto :goto_2

    .line 348
    :cond_1
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 349
    array-length v1, p1

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-eq v1, v3, :cond_2

    goto :goto_2

    .line 352
    :cond_2
    array-length v1, v2

    new-array v1, v1, [Z

    .line 353
    array-length v2, v2

    new-array v2, v2, [I

    move v3, v0

    .line 354
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_5

    .line 356
    :try_start_0
    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_4

    .line 357
    iget-object v5, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v5, v5

    if-ge v4, v5, :cond_4

    aget-boolean v5, v1, v4

    if-eqz v5, :cond_3

    goto :goto_2

    .line 360
    :cond_3
    aput v4, v2, v3

    const/4 v5, 0x1

    .line 361
    aput-boolean v5, v1, v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catch_0
    :cond_4
    :goto_2
    return-void

    .line 366
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v1, p1

    invoke-static {v2, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private lookTabTap(FFF)V
    .locals 5

    .line 783
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    .line 784
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v1

    add-int/2addr v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    .line 786
    invoke-static {p3, v3}, Lcom/vino/car3dwall/HudLayout;->swatchCell(FI)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-nez v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-ge v3, v0, :cond_1

    .line 788
    invoke-direct {p0, v3}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 789
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 790
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz p1, :cond_2

    .line 791
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 792
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 794
    :cond_2
    new-instance p1, Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-direct {p1, p2, p3}, Lcom/vino/car3dwall/Paints$Editor;-><init>(Lcom/vino/car3dwall/Paints$Finish;Z)V

    .line 795
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 796
    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 800
    :cond_3
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->customPaintButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 801
    new-instance p1, Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-direct {p1, p2, p3}, Lcom/vino/car3dwall/Paints$Editor;-><init>(Lcom/vino/car3dwall/Paints$Finish;Z)V

    .line 802
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 803
    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 806
    :cond_4
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->plateEditButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_7

    .line 807
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 808
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0x8

    if-lt p1, p2, :cond_6

    invoke-virtual {v1, v2, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    const-string p1, "        "

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 809
    :goto_2
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 810
    iput v2, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    return-void

    .line 813
    :cond_7
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->plateClearButton(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 814
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 815
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "plate"

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_8
    return-void
.end method

.method private markInteraction()V
    .locals 2

    .line 523
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/Desk;->lastInteractionMs:J

    return-void
.end method

.method static noticeScale(IIZ)F
    .locals 2

    int-to-float v0, p0

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44140000    # 592.0f

    div-float/2addr v0, v1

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
    int-to-float p1, p1

    mul-float/2addr p1, p0

    const/high16 p0, 0x43a40000    # 328.0f

    div-float/2addr p1, p0

    .line 162
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static noticeTop(IIZ)F
    .locals 4

    .line 166
    invoke-static {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v0

    const/high16 v1, 0x43a40000    # 328.0f

    mul-float/2addr v0, v1

    int-to-float v1, p1

    sub-float v2, v1, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    if-eqz p2, :cond_0

    return v2

    :cond_0
    if-ge p0, p1, :cond_1

    const p0, 0x3f2e147b    # 0.68f

    goto :goto_0

    :cond_1
    const p0, 0x3f1eb852    # 0.62f

    :goto_0
    mul-float/2addr v1, p0

    sub-float/2addr v1, v0

    .line 171
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method private openTab(I)V
    .locals 1

    const/4 v0, 0x3

    .line 476
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->tab:I

    const/4 p1, 0x1

    .line 477
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void
.end method

.method private static option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I
    .locals 0

    .line 175
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_1

    if-lt p0, p3, :cond_0

    goto :goto_0

    :cond_0
    return p0

    :cond_1
    :goto_0
    return p2
.end method

.method private paintTouch(Landroid/view/MotionEvent;IFFFFFZ)Z
    .locals 2

    const/high16 p1, 0x440c0000    # 560.0f

    .line 975
    invoke-static {p7, p1}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p1

    .line 976
    iget p3, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr p5, p3

    .line 977
    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p6, p1

    const/4 p1, 0x1

    if-nez p2, :cond_1

    .line 979
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2, p5, p6}, Lcom/vino/car3dwall/Paints$Editor;->begin(FF)V

    .line 980
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean p2, p2, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz p2, :cond_0

    .line 981
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2}, Lcom/vino/car3dwall/Paints$Editor;->shown()Lcom/vino/car3dwall/Paints$Finish;

    move-result-object p2

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 982
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_0
    return p1

    .line 986
    :cond_1
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean p3, p3, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    const/4 p4, 0x5

    const/high16 p7, 0x7fc00000    # Float.NaN

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-eqz p3, :cond_4

    if-eq p2, p1, :cond_2

    if-eq p2, v0, :cond_2

    if-ne p2, p4, :cond_3

    .line 989
    :cond_2
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    .line 990
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 991
    iput p7, p0, Lcom/vino/car3dwall/Desk;->x0:F

    .line 992
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_3
    return p1

    :cond_4
    const/4 p3, 0x2

    if-ne p2, p3, :cond_6

    .line 997
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget p2, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    if-eqz p2, :cond_5

    .line 998
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2, p5, p6}, Lcom/vino/car3dwall/Paints$Editor;->move(FF)V

    .line 999
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p3, p3, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    if-eq p2, p3, :cond_5

    .line 1000
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1001
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_5
    return p1

    :cond_6
    if-eq p2, v0, :cond_b

    if-ne p2, p4, :cond_7

    goto :goto_0

    :cond_7
    if-ne p2, p1, :cond_a

    .line 1012
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget p2, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    if-eqz p2, :cond_9

    .line 1013
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput v1, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    .line 1014
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1015
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 1016
    :cond_8
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return p1

    :cond_9
    if-nez p8, :cond_a

    .line 1020
    invoke-direct {p0, p5, p6}, Lcom/vino/car3dwall/Desk;->editPaintTap(FF)V

    .line 1021
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_a
    return p1

    .line 1007
    :cond_b
    :goto_0
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput v1, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    .line 1008
    iput p7, p0, Lcom/vino/car3dwall/Desk;->x0:F

    return p1
.end method

.method private persistDockOrder()V
    .locals 3

    .line 370
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 371
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const/16 v2, 0x2c

    .line 372
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 373
    :cond_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 375
    :cond_1
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "dockOrder"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private rememberBackground()V
    .locals 3

    .line 379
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

.method private reportTouch(ILandroid/view/MotionEvent;FFFZ)Z
    .locals 2

    const/high16 p2, 0x43ee0000    # 476.0f

    .line 879
    invoke-static {p5, p2}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p2

    .line 880
    iget p5, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr p3, p5

    .line 881
    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p4, p2

    .line 882
    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    const/4 p5, 0x1

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p2, p2, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {p2}, Lcom/vino/car3dwall/Reports;->awaitingUpload(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result p2

    if-eqz p2, :cond_3

    if-ne p1, p5, :cond_1

    if-nez p6, :cond_1

    .line 884
    sget-object p2, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 885
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p2}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_0

    .line 886
    :cond_0
    sget-object p2, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz p2, :cond_1

    .line 887
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->confirmTime:J

    invoke-virtual {p3, p2, v0, v1}, Lcom/vino/car3dwall/Reports;->confirmUpload(Lcom/vino/car3dwall/UploadConfirmation;J)V

    :cond_1
    :goto_0
    if-ne p1, p5, :cond_2

    const/4 p1, 0x0

    .line 890
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    :cond_2
    return p5

    :cond_3
    if-ne p1, p5, :cond_8

    if-nez p6, :cond_8

    const/high16 p1, 0x42a00000    # 80.0f

    cmpg-float p1, p4, p1

    if-gez p1, :cond_4

    const p1, 0x43b28000    # 357.0f

    cmpl-float p1, p3, p1

    if-lez p1, :cond_4

    .line 895
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    return p5

    .line 898
    :cond_4
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-nez p1, :cond_5

    const/high16 p1, 0x42820000    # 65.0f

    cmpl-float p1, p3, p1

    if-ltz p1, :cond_5

    const p1, 0x43bd8000    # 379.0f

    cmpg-float p1, p3, p1

    if-gtz p1, :cond_5

    const/high16 p1, 0x43520000    # 210.0f

    cmpl-float p1, p4, p1

    if-ltz p1, :cond_5

    const/high16 p1, 0x43840000    # 264.0f

    cmpg-float p1, p4, p1

    if-gez p1, :cond_5

    .line 899
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    const-string p2, "https://github.com/wangsizhu0504/byd-mycar"

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Reports;->openLink(Ljava/lang/String;)Z

    return p5

    .line 902
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p1, p1, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {p1}, Lcom/vino/car3dwall/Desk;->splitReport(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 903
    sget-object p1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 904
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_1

    .line 905
    :cond_6
    sget-object p1, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 906
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    goto :goto_1

    .line 908
    :cond_7
    sget-object p1, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 909
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    :cond_8
    :goto_1
    return p5
.end method

.method private restorePaint()V
    .locals 10

    .line 229
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 230
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 231
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 233
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, ""

    sget-object v3, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vino/car3dwall/Paints;

    .line 234
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    .line 235
    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    const-string v3, "finish"

    const/4 v4, 0x0

    if-ne v0, v2, :cond_1

    .line 236
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v2

    invoke-static {v0, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 237
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iget v2, p0, Lcom/vino/car3dwall/Desk;->finish:I

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 238
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 241
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, -0x1

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_3

    .line 243
    sget-object v1, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v1, v1

    if-lt v0, v1, :cond_2

    goto :goto_0

    .line 244
    :cond_2
    sget-object v1, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    aget-object v0, v1, v0

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget v1, v1, Lcom/vino/car3dwall/Paints;->defaultIndex:I

    aget-object v0, v0, v1

    :goto_1
    iget v0, v0, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    .line 245
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "paint."

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    .line 246
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/Paints;->index(I)I

    move-result v1

    if-ltz v1, :cond_4

    .line 247
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "paint..chosenCustom"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const/4 v4, 0x1

    .line 248
    :cond_5
    const-string v2, "paint..custom"

    if-nez v4, :cond_7

    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_2

    :cond_6
    sget-object v3, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    goto :goto_3

    :cond_7
    :goto_2
    sget-object v3, Lcom/vino/car3dwall/PaintMaterial;->LEGACY:Lcom/vino/car3dwall/PaintMaterial;

    .line 249
    :goto_3
    new-instance v5, Lcom/vino/car3dwall/PaintMaterial;

    iget-object v6, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "paint..rough100"

    iget v8, v3, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    .line 250
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    iget-object v7, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "paint..metal100"

    iget v9, v3, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 251
    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iget-object v8, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "paint..coat100"

    iget v3, v3, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    .line 252
    invoke-interface {v8, v9, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-direct {v5, v6, v7, v3}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    if-nez v4, :cond_8

    .line 254
    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 256
    :cond_8
    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    invoke-direct {v2, v0, v5}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz v4, :cond_9

    .line 257
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    goto :goto_4

    :cond_9
    move v0, v1

    :goto_4
    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    if-eqz v4, :cond_a

    .line 258
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    goto :goto_5

    :cond_a
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    aget-object v0, v0, v1

    :goto_5
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void
.end method

.method private savePaint(I)V
    .locals 4

    .line 262
    iput p1, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 263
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

    .line 264
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 265
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    if-ne v1, v2, :cond_1

    .line 266
    const-string v1, "finish"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 268
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget p1, p1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const-string v1, "paint."

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    const-string v2, "paint..chosenCustom"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 270
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-ne p1, v1, :cond_3

    if-eqz v1, :cond_3

    .line 271
    iget-object p1, v1, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    .line 272
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const-string v2, "paint..custom"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..rough100"

    iget v3, p1, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    .line 273
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..metal100"

    iget v3, p1, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 274
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..coat100"

    iget p1, p1, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    .line 275
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 278
    :cond_3
    :goto_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static scale(II)F
    .locals 0

    .line 440
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p0

    return p0
.end method

.method private sceneTabTap(FFFZ)V
    .locals 2

    const/4 p4, 0x0

    move v0, p4

    .line 755
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 756
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->wallpaperCard(FI)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 757
    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 758
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "theme"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 759
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 760
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/high16 v0, 0x43680000    # 232.0f

    .line 764
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 765
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    const/4 p3, 0x3

    invoke-static {p2, p1, p3}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 766
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "light"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->mode:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 767
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 768
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    return-void

    :cond_2
    const/high16 v0, 0x43a10000    # 322.0f

    .line 771
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 772
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    const/4 p3, 0x2

    invoke-static {p2, p1, p3}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    if-nez p1, :cond_3

    const/4 p4, 0x1

    :cond_3
    iput-boolean p4, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 773
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "hd"

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 776
    :cond_4
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->applyWallpaper(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    if-eqz p1, :cond_5

    .line 777
    invoke-virtual {p0, p4}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 778
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_5
    return-void
.end method

.method static settingsScale(II)F
    .locals 0

    .line 436
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p0

    return p0
.end method

.method private settingsTap(FFFZ)V
    .locals 3

    .line 716
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object v0

    .line 717
    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 718
    invoke-virtual {p0, v1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    .line 721
    :cond_0
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->closeRect(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 722
    invoke-virtual {p0, v1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    :cond_1
    :goto_0
    const/4 v0, 0x4

    const/4 v2, 0x1

    if-ge v1, v0, :cond_3

    .line 726
    invoke-static {p3, v1}, Lcom/vino/car3dwall/HudLayout;->tabRect(FI)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 727
    iput v1, p0, Lcom/vino/car3dwall/Desk;->tab:I

    .line 728
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 732
    :cond_3
    iget v0, p0, Lcom/vino/car3dwall/Desk;->tab:I

    if-eqz v0, :cond_7

    if-eq v0, v2, :cond_6

    const/4 p4, 0x2

    if-eq v0, p4, :cond_5

    const/4 p4, 0x3

    if-eq v0, p4, :cond_4

    goto :goto_1

    .line 743
    :cond_4
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->systemTabTap(FFF)V

    goto :goto_1

    .line 740
    :cond_5
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->widgetsTabTap(FFF)V

    goto :goto_1

    .line 737
    :cond_6
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->lookTabTap(FFF)V

    goto :goto_1

    .line 734
    :cond_7
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/vino/car3dwall/Desk;->sceneTabTap(FFFZ)V

    .line 748
    :goto_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_8

    .line 749
    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 751
    :cond_8
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void
.end method

.method static settingsY(I)F
    .locals 0

    const p0, 0x44264000    # 665.0f

    return p0
.end method

.method static splitReport(Lcom/vino/car3dwall/Reports$Page;)Z
    .locals 1

    .line 311
    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->UPDATE:Lcom/vino/car3dwall/Reports$Page;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->CHECK_FAILED:Lcom/vino/car3dwall/Reports$Page;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->FAILED:Lcom/vino/car3dwall/Reports$Page;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static swatchX(I)F
    .locals 1

    int-to-float p0, p0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    const/high16 v0, 0x42540000    # 53.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x41c00000    # 24.0f

    add-float/2addr p0, v0

    return p0
.end method

.method private systemTabTap(FFF)V
    .locals 3

    const/high16 v0, 0x42080000    # 34.0f

    .line 858
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_0

    .line 859
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    invoke-static {p2, p1, v2}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 860
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "fpsMode"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_0
    const/high16 v0, 0x42ec0000    # 118.0f

    .line 863
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 864
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    invoke-static {p2, p1, v2}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 865
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "snowQuality"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 866
    iget p1, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-static {p1}, Lcom/vino/car3dwall/WeatherPolicy;->setParticleQuality(I)V

    return-void

    .line 869
    :cond_1
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->updateButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 870
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->check()V

    return-void

    .line 873
    :cond_2
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->diagnosticsButton(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 874
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    :cond_3
    return-void
.end method

.method private toggleBoolean(Ljava/lang/String;Z)V
    .locals 1

    .line 527
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private updateTime()V
    .locals 4

    .line 399
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    goto :goto_0

    .line 400
    :cond_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->mode:I

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/vino/car3dwall/Desk;->systemNight:I

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Lcom/vino/car3dwall/Desk;->isNight(IIII)Z

    move-result v0

    :goto_0
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->night:Z

    .line 401
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void
.end method

.method private widgetsTabTap(FFF)V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    const/4 v3, 0x1

    if-ge v1, v2, :cond_4

    .line 822
    invoke-static {p3, v1}, Lcom/vino/car3dwall/HudLayout;->widgetRow(FI)Landroid/graphics/RectF;

    move-result-object v2

    .line 823
    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 825
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 826
    const-string p1, "showClock"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_1
    if-ne v1, v3, :cond_2

    .line 828
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 829
    const-string p1, "showDate"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_2
    const/4 p1, 0x2

    if-ne v1, p1, :cond_3

    .line 831
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 832
    const-string p1, "showStatus"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    .line 834
    :cond_3
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 835
    const-string p1, "showDock"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_4
    move v1, v0

    .line 839
    :goto_1
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    if-ge v1, v2, :cond_7

    .line 840
    invoke-static {p3, v1, v3}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_5

    if-lez v1, :cond_5

    .line 841
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    add-int/lit8 p2, v1, -0x1

    aget p3, p1, p2

    .line 842
    aget v0, p1, v1

    aput v0, p1, p2

    .line 843
    aput p3, p1, v1

    .line 844
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->persistDockOrder()V

    return-void

    .line 847
    :cond_5
    invoke-static {p3, v1, v0}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v4, v2

    sub-int/2addr v4, v3

    if-ge v1, v4, :cond_6

    add-int/lit8 p1, v1, 0x1

    .line 848
    aget p2, v2, p1

    .line 849
    aget p3, v2, v1

    aput p3, v2, p1

    .line 850
    aput p2, v2, v1

    .line 851
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->persistDockOrder()V

    return-void

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_7
    return-void
.end method


# virtual methods
.method declared-synchronized animate(J)Z
    .locals 8

    monitor-enter p0

    .line 481
    :try_start_0
    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 482
    monitor-exit p0

    return v5

    :cond_0
    sub-long v0, p1, v0

    long-to-float v0, v0

    const/high16 v1, 0x43af0000    # 350.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 484
    :try_start_1
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v4, 0x0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v6, v0, v0

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v0, v7

    const/high16 v7, 0x40400000    # 3.0f

    sub-float/2addr v7, v0

    mul-float/2addr v6, v7

    .line 486
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v4

    .line 487
    :goto_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->start:F

    sub-float v4, v1, v0

    mul-float/2addr v4, v6

    add-float/2addr v0, v4

    iput v0, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    .line 488
    iget-wide v6, p0, Lcom/vino/car3dwall/Desk;->began:J

    sub-long/2addr p1, v6

    const-wide/16 v6, 0x15e

    cmp-long p1, p1, v6

    if-ltz p1, :cond_2

    .line 489
    iput-wide v2, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 490
    iput v1, p0, Lcom/vino/car3dwall/Desk;->reveal:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 491
    monitor-exit p0

    return v5

    .line 493
    :cond_2
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method declared-synchronized cancelPaint()Z
    .locals 2

    monitor-enter p0

    .line 282
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 283
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 285
    :try_start_1
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 286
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

    .line 287
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 288
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 289
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method customAllowed()Z
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method declared-synchronized dismissTip()Z
    .locals 2

    monitor-enter p0

    .line 448
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 449
    monitor-exit p0

    return v1

    .line 451
    :cond_0
    :try_start_1
    iput-boolean v1, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 452
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 453
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method editingPaint()Z
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method declared-synchronized fallback(Lcom/vino/car3dwall/VehicleEntry;)Z
    .locals 2

    monitor-enter p0

    .line 299
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->fallback(Lcom/vino/car3dwall/VehicleEntry;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 300
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v1, p1, :cond_0

    .line 301
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 302
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 303
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    .line 304
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "hanModel"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    monitor-exit p0

    return v0

    .line 307
    :cond_0
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method image()Ljava/lang/String;
    .locals 2

    .line 405
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-static {v0, v1}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method keys()Ljava/lang/String;
    .locals 2

    .line 209
    iget v0, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    if-nez v0, :cond_0

    .line 210
    const-string v0, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c"

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 212
    const-string v0, "ABCDEFGHJKLMNPQRSTUVWXYZ"

    return-object v0

    :cond_1
    const-string v0, "0123456789ABCDEFGHJKLMNPQRSTUVWXYZ"

    return-object v0
.end method

.method left(IIZ)F
    .locals 0

    .line 414
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p2

    int-to-float p1, p1

    const p3, 0x44018000    # 518.0f

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    const/4 p2, 0x0

    .line 415
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method loadPaints(Landroid/content/res/AssetManager;)V
    .locals 4

    .line 217
    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "paints.json"

    invoke-static {p1, v2}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 218
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    iget-object p1, p1, Lcom/vino/car3dwall/VehicleCatalog;->models:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/vino/car3dwall/VehicleEntry;

    .line 219
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 220
    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/vino/car3dwall/Paints;->read(Lorg/json/JSONObject;)Lcom/vino/car3dwall/Paints;

    move-result-object v2

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 224
    :catch_0
    const-string p1, "HanRender"

    const-string v0, "Invalid or missing paints.json; using original colours"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method mainPanel()Z
    .locals 2

    .line 188
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method paintName()Ljava/lang/String;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Finish;->name:Ljava/lang/String;

    return-object v0
.end method

.method declared-synchronized panel(Z)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 457
    :try_start_0
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 458
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v1, :cond_0

    .line 459
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    .line 461
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v1, :cond_1

    .line 462
    invoke-virtual {v1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    :cond_1
    const/4 v1, 0x0

    .line 464
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 465
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->open:Z

    .line 466
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->dropdown:Z

    .line 467
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->models:Z

    .line 468
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 469
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 470
    iget p1, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    iput p1, p0, Lcom/vino/car3dwall/Desk;->start:F

    .line 471
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 472
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 473
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method panelHeight(Z)I
    .locals 0

    const/16 p1, 0x2ac

    return p1
.end method

.method panelScale(IIZ)F
    .locals 0

    .line 424
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p1

    return p1
.end method

.method panelTop(IIZ)F
    .locals 0

    const/high16 p3, 0x41900000    # 18.0f

    .line 428
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p1

    mul-float/2addr p1, p3

    return p1
.end method

.method panelWidth()I
    .locals 1

    const/16 v0, 0x1f4

    return v0
.end method

.method declared-synchronized presented(Lcom/vino/car3dwall/VehicleEntry;)V
    .locals 2

    monitor-enter p0

    .line 293
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v0, p1, :cond_0

    .line 294
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hanModel"

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, ""

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized restore(Landroid/content/SharedPreferences;)V
    .locals 5

    monitor-enter p0

    .line 315
    :try_start_0
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    .line 316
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

    .line 317
    const-string v0, "theme"

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 318
    const-string v0, "night"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    const-string v0, "night"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_1

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    .line 319
    :goto_1
    const-string v3, "light"

    sget-object v4, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v4, v4

    invoke-static {p1, v3, v0, v4}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 320
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 321
    const-string v0, "showClock"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 322
    const-string v0, "showDate"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 323
    const-string v0, "showStatus"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 324
    const-string v0, "showDock"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 325
    const-string v0, "hudHidden"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 326
    iput v2, p0, Lcom/vino/car3dwall/Desk;->tab:I

    .line 327
    const-string v0, "fpsMode"

    const/4 v3, 0x3

    invoke-static {p1, v0, v2, v3}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 328
    const-string v0, "snowQuality"

    invoke-static {p1, v0, v1, v3}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 329
    const-string v0, "dockOrder"

    const-string v3, "0,1,2,3,4"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Desk;->loadDockOrder(Ljava/lang/String;)V

    .line 330
    iget v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-static {v0}, Lcom/vino/car3dwall/WeatherPolicy;->setParticleQuality(I)V

    .line 331
    const-string v0, "hd"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 332
    const-string v0, "plate"

    const-string v3, ""

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 333
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 334
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 335
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 336
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->agreed:Z

    .line 337
    iput-boolean v1, p0, Lcom/vino/car3dwall/Desk;->unlocked:Z

    .line 338
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method sceneStatusText()Ljava/lang/String;
    .locals 4

    .line 518
    sget-object v0, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    iget v2, p0, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget-object v0, v0, v1

    .line 519
    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v1, :cond_0

    const-string v1, " \u00b7 \u591c\u95f4"

    goto :goto_0

    :cond_0
    const-string v1, " \u00b7 \u767d\u5929"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u573a\u666f \u00b7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method declared-synchronized shouldSkipFrame(J)Z
    .locals 5

    monitor-enter p0

    .line 498
    :try_start_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 499
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 500
    monitor-exit p0

    return v2

    .line 502
    :cond_0
    :try_start_1
    iget v0, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->open:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-ne v0, v1, :cond_2

    :cond_1
    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->lastInteractionMs:J

    sub-long v0, p1, v0

    const-wide/16 v3, 0x708

    cmp-long v0, v0, v3

    if-gez v0, :cond_3

    .line 507
    :cond_2
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 508
    monitor-exit p0

    return v2

    .line 510
    :cond_3
    :try_start_2
    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-eqz v3, :cond_4

    sub-long v0, p1, v0

    const-wide/16 v3, 0x1f

    cmp-long v0, v0, v3

    if-gez v0, :cond_4

    .line 511
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 513
    :cond_4
    :try_start_3
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 514
    monitor-exit p0

    return v2

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method declared-synchronized touch(Landroid/view/MotionEvent;IIZZ)Z
    .locals 19

    move-object/from16 v1, p0

    move/from16 v0, p2

    move/from16 v10, p4

    monitor-enter p0

    .line 531
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 532
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    .line 533
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    .line 534
    invoke-direct {v1}, Lcom/vino/car3dwall/Desk;->markInteraction()V

    .line 535
    iget-boolean v3, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/4 v11, 0x1

    if-eqz v3, :cond_0

    iget-object v3, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v3, :cond_0

    iget-object v3, v3, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    if-eqz v3, :cond_0

    iget-object v3, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v3, v3, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v3, v3, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-eqz v3, :cond_0

    .line 536
    iget-object v2, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v2, v2, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    move-object/from16 v3, p1

    move/from16 v4, p3

    invoke-virtual {v2, v3, v0, v4, v10}, Lcom/vino/car3dwall/Announcements;->touch(Landroid/view/MotionEvent;IIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 537
    monitor-exit p0

    return v11

    :cond_0
    move-object/from16 v3, p1

    move/from16 v4, p3

    .line 539
    :try_start_1
    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v5

    div-float v6, v8, v5

    div-float v5, v9, v5

    move v4, v6

    .line 542
    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/HudLayout;->vw(II)F

    move-result v6

    .line 544
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/4 v12, 0x5

    const-wide/high16 v13, 0x4032000000000000L    # 18.0

    const/4 v15, 0x3

    if-nez v7, :cond_5

    if-nez v2, :cond_1

    .line 546
    iput v8, v1, Lcom/vino/car3dwall/Desk;->x0:F

    .line 547
    iput v9, v1, Lcom/vino/car3dwall/Desk;->y0:F

    :cond_1
    if-eq v2, v15, :cond_2

    if-eq v2, v12, :cond_2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    .line 549
    iget v3, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v3, v8, v3

    float-to-double v3, v3

    iget v5, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v5, v9, v5

    float-to-double v5, v5

    .line 550
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    cmpl-double v3, v3, v13

    if-ltz v3, :cond_3

    :cond_2
    const/high16 v3, 0x7fc00000    # Float.NaN

    .line 551
    iput v3, v1, Lcom/vino/car3dwall/Desk;->x0:F

    :cond_3
    if-ne v2, v11, :cond_4

    .line 553
    iget v2, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v2, v8, v2

    float-to-double v2, v2

    iget v4, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v4, v9, v4

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    cmpg-double v2, v2, v13

    if-gez v2, :cond_4

    .line 554
    invoke-static/range {p2 .. p4}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v2

    .line 555
    invoke-static/range {p2 .. p4}, Lcom/vino/car3dwall/Desk;->noticeTop(IIZ)F

    move-result v3

    int-to-float v0, v0

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v0, v4

    sub-float/2addr v8, v0

    div-float/2addr v8, v2

    const/high16 v4, 0x43940000    # 296.0f

    add-float/2addr v8, v4

    sub-float/2addr v9, v3

    div-float/2addr v9, v2

    .line 558
    iget v5, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float/2addr v5, v0

    div-float/2addr v5, v2

    add-float/2addr v5, v4

    .line 559
    iget v0, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float/2addr v0, v3

    div-float/2addr v0, v2

    .line 560
    sget-object v2, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    invoke-virtual {v2, v8, v9}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2, v5, v0}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 561
    iput-boolean v11, v1, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 562
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "usageNoticeV2"

    invoke-interface {v0, v2, v11}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 563
    iput-boolean v11, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    .line 564
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v11

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    .line 565
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->consent:Ljava/lang/Runnable;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 568
    :cond_4
    monitor-exit p0

    return v11

    :cond_5
    if-nez v2, :cond_7

    .line 572
    :try_start_2
    iput v8, v1, Lcom/vino/car3dwall/Desk;->x0:F

    .line 573
    iput v9, v1, Lcom/vino/car3dwall/Desk;->y0:F

    const/4 v0, 0x0

    .line 574
    iput-object v0, v1, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 575
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v7, :cond_7

    iget-object v7, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v7, :cond_7

    .line 576
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v7, :cond_6

    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object v0

    :cond_6
    if-eqz v0, :cond_7

    move-wide/from16 v16, v13

    .line 577
    invoke-virtual {v3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v13

    invoke-virtual {v0, v13, v14}, Lcom/vino/car3dwall/UploadConfirmation;->accepts(J)Z

    move-result v7

    if-eqz v7, :cond_8

    const/high16 v7, 0x43ee0000    # 476.0f

    .line 578
    invoke-static {v6, v7}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v7

    .line 579
    sget-object v13, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    iget v14, v7, Landroid/graphics/RectF;->left:F

    sub-float v14, v4, v14

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float v7, v5, v7

    invoke-virtual {v13, v14, v7}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 580
    iput-object v0, v1, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 581
    invoke-virtual {v3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v13

    iput-wide v13, v1, Lcom/vino/car3dwall/Desk;->confirmTime:J

    goto :goto_0

    :cond_7
    move-wide/from16 v16, v13

    .line 586
    :cond_8
    :goto_0
    iget v0, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v0, v8, v0

    float-to-double v13, v0

    iget v0, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v0, v9, v0

    float-to-double v11, v0

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    cmpl-double v0, v11, v16

    const/4 v7, 0x0

    if-ltz v0, :cond_9

    move v0, v7

    const/4 v7, 0x1

    goto :goto_1

    :cond_9
    move v0, v7

    .line 588
    :goto_1
    iget-boolean v11, v1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v11, :cond_11

    .line 589
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_a

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v11, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-eq v0, v11, :cond_a

    .line 590
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Desk;->reportTouch(ILandroid/view/MotionEvent;FFFZ)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v0

    .line 592
    :cond_a
    :try_start_3
    iget-boolean v0, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    if-ne v2, v0, :cond_b

    if-nez v7, :cond_b

    .line 593
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->diagnosticsTap(FFF)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 594
    :cond_b
    monitor-exit p0

    return v0

    :cond_c
    const/4 v0, 0x1

    .line 596
    :try_start_4
    iget-object v3, v1, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v3, :cond_e

    if-ne v2, v0, :cond_d

    if-nez v7, :cond_d

    .line 597
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->edit(FFF)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 598
    :cond_d
    monitor-exit p0

    return v0

    .line 600
    :cond_e
    :try_start_5
    iget-object v3, v1, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v3, :cond_f

    move v3, v6

    move v6, v4

    move v4, v8

    move v8, v3

    move v3, v7

    move v7, v5

    move v5, v9

    move v9, v3

    move v3, v2

    move-object/from16 v2, p1

    .line 601
    invoke-direct/range {v1 .. v9}, Lcom/vino/car3dwall/Desk;->paintTouch(Landroid/view/MotionEvent;IFFFFFZ)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v0

    :cond_f
    if-ne v2, v0, :cond_10

    if-nez v7, :cond_10

    .line 604
    :try_start_6
    invoke-direct {v1, v4, v5, v6, v10}, Lcom/vino/car3dwall/Desk;->settingsTap(FFFZ)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 606
    :cond_10
    monitor-exit p0

    return v0

    .line 609
    :cond_11
    :try_start_7
    iget-boolean v3, v1, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    const/4 v8, -0x1

    if-eqz v3, :cond_17

    const/4 v3, -0x4

    if-nez v2, :cond_13

    .line 611
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->restorePill(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 612
    iput v3, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 613
    monitor-exit p0

    :goto_2
    const/16 v18, 0x1

    return v18

    .line 615
    :cond_12
    monitor-exit p0

    return v0

    .line 617
    :cond_13
    :try_start_8
    iget v4, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ne v4, v3, :cond_16

    const/4 v3, 0x1

    if-eq v2, v3, :cond_14

    if-ne v2, v15, :cond_15

    .line 619
    :cond_14
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ne v2, v3, :cond_15

    if-nez v7, :cond_15

    .line 621
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 622
    const-string v2, "hudHidden"

    invoke-direct {v1, v2, v0}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    .line 623
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v3

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 626
    :cond_15
    monitor-exit p0

    goto :goto_2

    .line 628
    :cond_16
    monitor-exit p0

    return v0

    :cond_17
    const/4 v3, -0x3

    const/4 v9, -0x2

    if-nez v2, :cond_1c

    .line 633
    :try_start_9
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->dockSlotAt(FFF)I

    move-result v2

    iput v2, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ltz v2, :cond_18

    const/4 v2, 0x1

    .line 635
    iput-boolean v2, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 636
    monitor-exit p0

    return v2

    .line 638
    :cond_18
    :try_start_a
    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showDock:Z

    if-nez v2, :cond_19

    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->fallbackSettings(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 639
    iput v9, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 640
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 641
    monitor-exit p0

    return v0

    .line 643
    :cond_19
    :try_start_b
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->clockRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-nez v2, :cond_1b

    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showStatus:Z

    if-eqz v2, :cond_1a

    .line 644
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1a

    goto :goto_3

    .line 649
    :cond_1a
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 650
    monitor-exit p0

    return v0

    .line 645
    :cond_1b
    :goto_3
    :try_start_c
    iput v3, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 646
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 647
    monitor-exit p0

    return v0

    .line 652
    :cond_1c
    :try_start_d
    iget v10, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-gez v10, :cond_22

    if-eq v10, v9, :cond_22

    if-ne v10, v3, :cond_1d

    goto :goto_4

    :cond_1d
    const/4 v11, 0x1

    if-ne v2, v11, :cond_21

    if-nez v7, :cond_21

    .line 676
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->clockRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 677
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    .line 678
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    .line 679
    :cond_1e
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    const/16 v18, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 680
    monitor-exit p0

    return v18

    .line 682
    :cond_1f
    :try_start_e
    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showStatus:Z

    if-eqz v2, :cond_21

    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 683
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    .line 684
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    .line 685
    :cond_20
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    const/16 v18, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 686
    monitor-exit p0

    return v18

    .line 689
    :cond_21
    monitor-exit p0

    return v0

    :cond_22
    :goto_4
    const/4 v11, 0x1

    if-ne v2, v11, :cond_27

    .line 655
    :try_start_f
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 656
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    if-nez v7, :cond_26

    if-eq v10, v9, :cond_24

    if-ne v10, v3, :cond_23

    goto :goto_5

    .line 661
    :cond_23
    invoke-direct {v1, v10}, Lcom/vino/car3dwall/Desk;->activateDockSlot(I)V

    goto :goto_6

    .line 659
    :cond_24
    :goto_5
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    .line 663
    :goto_6
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    .line 664
    :cond_25
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    const/16 v18, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 666
    :cond_26
    monitor-exit p0

    goto/16 :goto_2

    :cond_27
    move/from16 v18, v11

    if-eq v2, v15, :cond_29

    const/4 v3, 0x5

    if-ne v2, v3, :cond_28

    goto :goto_7

    .line 673
    :cond_28
    monitor-exit p0

    return v18

    .line 669
    :cond_29
    :goto_7
    :try_start_10
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 670
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 671
    monitor-exit p0

    return v18

    :catchall_0
    move-exception v0

    :try_start_11
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    throw v0
.end method

.method declared-synchronized updateTime(I)V
    .locals 0

    monitor-enter p0

    and-int/lit8 p1, p1, 0x30

    .line 383
    :try_start_0
    iput p1, p0, Lcom/vino/car3dwall/Desk;->systemNight:I

    .line 384
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized updateVehicle(Lcom/vino/car3dwall/CarState;)V
    .locals 2

    monitor-enter p0

    .line 388
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 389
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 393
    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameStatus(Lcom/vino/car3dwall/CarState;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameReadings(Lcom/vino/car3dwall/CarState;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 394
    :cond_0
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 396
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method vehicleDetailAllowed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method visibleLeft(IIZ)F
    .locals 1

    .line 419
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v0

    .line 420
    invoke-virtual {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->left(IIZ)F

    move-result p1

    const/high16 p2, 0x42a00000    # 80.0f

    mul-float/2addr v0, p2

    const/high16 p2, 0x3f800000    # 1.0f

    iget p3, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    sub-float/2addr p2, p3

    mul-float/2addr v0, p2

    sub-float/2addr p1, v0

    return p1
.end method
