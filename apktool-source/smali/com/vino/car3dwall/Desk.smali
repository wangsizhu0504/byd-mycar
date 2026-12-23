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

.field volatile showTyreLabels:Z

.field volatile showWeather:Z

.field volatile snowQuality:I

.field private start:F

.field volatile state:Lcom/vino/car3dwall/CarState;

.field private systemNight:I

.field volatile tab:I

.field volatile theme:I

.field volatile tipping:Z

.field tyreLabelCount:I

.field final tyreVisible:[Z

.field final tyreWheel:[I

.field final tyreX:[F

.field final tyreY:[F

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
    const-string v5, "\u8f66\u51b5"

    const-string v6, "\u9690\u85cf"

    const-string v1, "\u58c1\u7eb8"

    const-string v2, "\u5916\u89c2"

    const-string v3, "\u7ec4\u4ef6"

    const-string v4, "\u7cfb\u7edf"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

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

    .line 126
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

    .line 111
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    .line 112
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    .line 114
    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    const/4 v1, 0x6

    .line 115
    new-array v1, v1, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    const/4 v1, 0x4

    .line 117
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->tyreX:[F

    .line 118
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->tyreY:[F

    .line 119
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->tyreWheel:[I

    .line 120
    new-array v1, v1, [Z

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->tyreVisible:[Z

    const/4 v1, -0x1

    .line 124
    iput v1, p0, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 127
    new-instance v1, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;-><init>()V

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->diagnosticConsentChanged:Ljava/lang/Runnable;

    .line 128
    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    .line 129
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, ""

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->edition:Ljava/lang/String;

    .line 130
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->boot:Landroid/content/SharedPreferences;

    .line 131
    sget-object v2, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v2, v2

    const-string v3, "theme"

    const/4 v4, 0x0

    invoke-static {p1, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v2

    iput v2, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 132
    sget-object v2, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v2, v2

    const-string v3, "light"

    invoke-static {p1, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 133
    iget-object p1, p2, Lcom/vino/car3dwall/VehicleCatalog;->defaultModel:Lcom/vino/car3dwall/VehicleEntry;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 134
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 135
    iput v4, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 136
    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 137
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
    .end array-data
.end method

.method private activateDockSlot(I)V
    .locals 1

    .line 727
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget p1, v0, p1

    if-ltz p1, :cond_0

    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    .line 729
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 731
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->openDiagnostics()V

    return-void

    :cond_1
    const/4 v0, 0x5

    if-ne p1, v0, :cond_2

    const/4 p1, 0x1

    .line 733
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 734
    const-string v0, "hudHidden"

    invoke-direct {p0, v0, p1}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    const/4 p1, 0x0

    .line 735
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    :cond_2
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

    .line 145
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

    .line 953
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p3

    .line 954
    iget v0, p3, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    .line 955
    iget p3, p3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, p3

    const/high16 p3, 0x42a00000    # 80.0f

    cmpg-float p3, p2, p3

    if-gez p3, :cond_1

    const p2, 0x43b38000    # 359.0f

    cmpl-float p1, p1, p2

    const/4 p2, 0x0

    if-lez p1, :cond_0

    .line 958
    invoke-virtual {p0, p2}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    .line 960
    :cond_0
    iput-boolean p2, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 961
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

    .line 968
    :cond_2
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/high16 p2, 0x43580000    # 216.0f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_3

    .line 969
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 970
    :cond_3
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 971
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->prepare()V

    :cond_4
    :goto_0
    return-void
.end method

.method private dockSlotAt(FFF)I
    .locals 4

    .line 715
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 718
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-ge v0, v3, :cond_2

    .line 719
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

    .line 978
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p3

    .line 979
    iget v0, p3, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    .line 980
    iget p3, p3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, p3

    const/high16 p3, 0x42a00000    # 80.0f

    cmpg-float p3, p2, p3

    const/4 v0, 0x0

    if-gez p3, :cond_0

    const/high16 p2, 0x43b60000    # 364.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_4

    .line 982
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

    .line 986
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

    .line 991
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->keys()Ljava/lang/String;

    move-result-object p1

    if-ltz p2, :cond_4

    .line 992
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    if-ge p2, p3, :cond_4

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x8

    if-ne p3, v0, :cond_4

    .line 993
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

    .line 994
    iget p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    add-int/lit8 p1, p1, 0x1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    .line 995
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    .line 999
    :cond_2
    sget-object p3, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1000
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 1001
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    .line 1002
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

    .line 1003
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 1004
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 1005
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

    .line 1006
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

    .line 1070
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const v0, 0x43898000    # 275.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    .line 1071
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

    .line 1075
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

    .line 1078
    :cond_4
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1079
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    return-void

    .line 1082
    :cond_5
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1083
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    const/4 p1, 0x0

    .line 1084
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 1085
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length p1, p1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 1086
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 1089
    :cond_6
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_9

    .line 1090
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->presetAt(FF)I

    move-result v0

    if-ltz v0, :cond_7

    .line 1091
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    array-length v1, v1

    if-ge v0, v1, :cond_7

    .line 1092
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

    .line 1094
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    sget-object p2, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->apply(Lcom/vino/car3dwall/PaintMaterial;)V

    .line 1096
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

    .line 1100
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

    .line 1104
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

    .line 1105
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    :cond_b
    return-void

    .line 1066
    :cond_c
    :goto_3
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    return-void
.end method

.method static image(IZ)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 419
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

    .line 420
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

    .line 352
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 353
    aput v1, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    goto :goto_2

    .line 358
    :cond_1
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 359
    array-length v1, p1

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-eq v1, v3, :cond_2

    goto :goto_2

    .line 362
    :cond_2
    array-length v1, v2

    new-array v1, v1, [Z

    .line 363
    array-length v2, v2

    new-array v2, v2, [I

    move v3, v0

    .line 364
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_5

    .line 366
    :try_start_0
    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_4

    .line 367
    iget-object v5, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v5, v5

    if-ge v4, v5, :cond_4

    aget-boolean v5, v1, v4

    if-eqz v5, :cond_3

    goto :goto_2

    .line 370
    :cond_3
    aput v4, v2, v3

    const/4 v5, 0x1

    .line 371
    aput-boolean v5, v1, v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catch_0
    :cond_4
    :goto_2
    return-void

    .line 376
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v1, p1

    invoke-static {v2, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private lookTabTap(FFF)V
    .locals 5

    .line 814
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    .line 815
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v1

    add-int/2addr v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    .line 817
    invoke-static {p3, v3}, Lcom/vino/car3dwall/HudLayout;->swatchCell(FI)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-nez v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-ge v3, v0, :cond_1

    .line 819
    invoke-direct {p0, v3}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 820
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 821
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz p1, :cond_2

    .line 822
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 823
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 825
    :cond_2
    new-instance p1, Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-direct {p1, p2, p3}, Lcom/vino/car3dwall/Paints$Editor;-><init>(Lcom/vino/car3dwall/Paints$Finish;Z)V

    .line 826
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 827
    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 831
    :cond_3
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->customPaintButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 832
    new-instance p1, Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-direct {p1, p2, p3}, Lcom/vino/car3dwall/Paints$Editor;-><init>(Lcom/vino/car3dwall/Paints$Finish;Z)V

    .line 833
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 834
    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 837
    :cond_4
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->plateEditButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_7

    .line 838
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 839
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

    .line 840
    :goto_2
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 841
    iput v2, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    return-void

    .line 844
    :cond_7
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->plateClearButton(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 845
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 846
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

    .line 545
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

    .line 170
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static noticeTop(IIZ)F
    .locals 4

    .line 174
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

    .line 179
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method private openDiagnostics()V
    .locals 2

    const/4 v0, 0x3

    .line 740
    iput v0, p0, Lcom/vino/car3dwall/Desk;->tab:I

    const/4 v0, 0x1

    .line 741
    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 742
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 743
    iget v1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void
.end method

.method private openTab(I)V
    .locals 1

    const/4 v0, 0x3

    .line 486
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->tab:I

    const/4 p1, 0x1

    .line 487
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void
.end method

.method private static option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I
    .locals 0

    .line 183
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

    .line 1012
    invoke-static {p7, p1}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p1

    .line 1013
    iget p3, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr p5, p3

    .line 1014
    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p6, p1

    const/4 p1, 0x1

    if-nez p2, :cond_1

    .line 1016
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2, p5, p6}, Lcom/vino/car3dwall/Paints$Editor;->begin(FF)V

    .line 1017
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean p2, p2, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz p2, :cond_0

    .line 1018
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2}, Lcom/vino/car3dwall/Paints$Editor;->shown()Lcom/vino/car3dwall/Paints$Finish;

    move-result-object p2

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1019
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_0
    return p1

    .line 1023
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

    .line 1026
    :cond_2
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    .line 1027
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1028
    iput p7, p0, Lcom/vino/car3dwall/Desk;->x0:F

    .line 1029
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_3
    return p1

    :cond_4
    const/4 p3, 0x2

    if-ne p2, p3, :cond_6

    .line 1034
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget p2, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    if-eqz p2, :cond_5

    .line 1035
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2, p5, p6}, Lcom/vino/car3dwall/Paints$Editor;->move(FF)V

    .line 1036
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p3, p3, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    if-eq p2, p3, :cond_5

    .line 1037
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1038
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

    .line 1049
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget p2, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    if-eqz p2, :cond_9

    .line 1050
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput v1, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    .line 1051
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1052
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 1053
    :cond_8
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return p1

    :cond_9
    if-nez p8, :cond_a

    .line 1057
    invoke-direct {p0, p5, p6}, Lcom/vino/car3dwall/Desk;->editPaintTap(FF)V

    .line 1058
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_a
    return p1

    .line 1044
    :cond_b
    :goto_0
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput v1, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    .line 1045
    iput p7, p0, Lcom/vino/car3dwall/Desk;->x0:F

    return p1
.end method

.method private persistDockOrder()V
    .locals 3

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 381
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const/16 v2, 0x2c

    .line 382
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 383
    :cond_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 385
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

    .line 389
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

    .line 916
    invoke-static {p5, p2}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p2

    .line 917
    iget p5, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr p3, p5

    .line 918
    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p4, p2

    .line 919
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

    .line 921
    sget-object p2, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 922
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p2}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_0

    .line 923
    :cond_0
    sget-object p2, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz p2, :cond_1

    .line 924
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->confirmTime:J

    invoke-virtual {p3, p2, v0, v1}, Lcom/vino/car3dwall/Reports;->confirmUpload(Lcom/vino/car3dwall/UploadConfirmation;J)V

    :cond_1
    :goto_0
    if-ne p1, p5, :cond_2

    const/4 p1, 0x0

    .line 927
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

    .line 932
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    return p5

    .line 935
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

    .line 936
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    const-string p2, "https://github.com/wangsizhu0504/byd-mycar"

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Reports;->openLink(Ljava/lang/String;)Z

    return p5

    .line 939
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p1, p1, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {p1}, Lcom/vino/car3dwall/Desk;->splitReport(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 940
    sget-object p1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 941
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_1

    .line 942
    :cond_6
    sget-object p1, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 943
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    goto :goto_1

    .line 945
    :cond_7
    sget-object p1, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 946
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    :cond_8
    :goto_1
    return p5
.end method

.method private restorePaint()V
    .locals 10

    .line 237
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 238
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 239
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 241
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, ""

    sget-object v3, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vino/car3dwall/Paints;

    .line 242
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    .line 243
    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    const-string v3, "finish"

    const/4 v4, 0x0

    if-ne v0, v2, :cond_1

    .line 244
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v2

    invoke-static {v0, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 245
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iget v2, p0, Lcom/vino/car3dwall/Desk;->finish:I

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 246
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 249
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, -0x1

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_3

    .line 251
    sget-object v1, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v1, v1

    if-lt v0, v1, :cond_2

    goto :goto_0

    .line 252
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

    .line 253
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "paint."

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    .line 254
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/Paints;->index(I)I

    move-result v1

    if-ltz v1, :cond_4

    .line 255
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "paint..chosenCustom"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const/4 v4, 0x1

    .line 256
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

    .line 257
    :goto_3
    new-instance v5, Lcom/vino/car3dwall/PaintMaterial;

    iget-object v6, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "paint..rough100"

    iget v8, v3, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    .line 258
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    iget-object v7, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "paint..metal100"

    iget v9, v3, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 259
    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iget-object v8, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "paint..coat100"

    iget v3, v3, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    .line 260
    invoke-interface {v8, v9, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-direct {v5, v6, v7, v3}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    if-nez v4, :cond_8

    .line 262
    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 264
    :cond_8
    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    invoke-direct {v2, v0, v5}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz v4, :cond_9

    .line 265
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    goto :goto_4

    :cond_9
    move v0, v1

    :goto_4
    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    if-eqz v4, :cond_a

    .line 266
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

    .line 270
    iput p1, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 271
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

    .line 272
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 273
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    if-ne v1, v2, :cond_1

    .line 274
    const-string v1, "finish"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 276
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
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

    .line 278
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-ne p1, v1, :cond_3

    if-eqz v1, :cond_3

    .line 279
    iget-object p1, v1, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    .line 280
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const-string v2, "paint..custom"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..rough100"

    iget v3, p1, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    .line 281
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..metal100"

    iget v3, p1, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 282
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..coat100"

    iget p1, p1, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    .line 283
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 286
    :cond_3
    :goto_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static scale(II)F
    .locals 0

    .line 450
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p0

    return p0
.end method

.method private sceneTabTap(FFFZ)V
    .locals 2

    const/4 p4, 0x0

    move v0, p4

    .line 786
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 787
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->wallpaperCard(FI)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 788
    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 789
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "theme"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 790
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 791
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/high16 v0, 0x43680000    # 232.0f

    .line 795
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 796
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    const/4 p3, 0x3

    invoke-static {p2, p1, p3}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 797
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "light"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->mode:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 798
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 799
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    return-void

    :cond_2
    const/high16 v0, 0x43a10000    # 322.0f

    .line 802
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 803
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    const/4 p3, 0x2

    invoke-static {p2, p1, p3}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    if-nez p1, :cond_3

    const/4 p4, 0x1

    :cond_3
    iput-boolean p4, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 804
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "hd"

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 807
    :cond_4
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->applyWallpaper(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    if-eqz p1, :cond_5

    .line 808
    invoke-virtual {p0, p4}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 809
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_5
    return-void
.end method

.method static settingsScale(II)F
    .locals 0

    .line 446
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p0

    return p0
.end method

.method private settingsTap(FFFZ)V
    .locals 3

    .line 747
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object v0

    .line 748
    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 749
    invoke-virtual {p0, v1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    .line 752
    :cond_0
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->closeRect(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 753
    invoke-virtual {p0, v1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    :cond_1
    :goto_0
    const/4 v0, 0x4

    const/4 v2, 0x1

    if-ge v1, v0, :cond_3

    .line 757
    invoke-static {p3, v1}, Lcom/vino/car3dwall/HudLayout;->tabRect(FI)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 758
    iput v1, p0, Lcom/vino/car3dwall/Desk;->tab:I

    .line 759
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 763
    :cond_3
    iget v0, p0, Lcom/vino/car3dwall/Desk;->tab:I

    if-eqz v0, :cond_7

    if-eq v0, v2, :cond_6

    const/4 p4, 0x2

    if-eq v0, p4, :cond_5

    const/4 p4, 0x3

    if-eq v0, p4, :cond_4

    goto :goto_1

    .line 774
    :cond_4
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->systemTabTap(FFF)V

    goto :goto_1

    .line 771
    :cond_5
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->widgetsTabTap(FFF)V

    goto :goto_1

    .line 768
    :cond_6
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->lookTabTap(FFF)V

    goto :goto_1

    .line 765
    :cond_7
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/vino/car3dwall/Desk;->sceneTabTap(FFFZ)V

    .line 779
    :goto_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_8

    .line 780
    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 782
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

    .line 319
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

    .line 895
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_0

    .line 896
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    invoke-static {p2, p1, v2}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 897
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

    .line 900
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 901
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    invoke-static {p2, p1, v2}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 902
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "snowQuality"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 903
    iget p1, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-static {p1}, Lcom/vino/car3dwall/WeatherPolicy;->setParticleQuality(I)V

    return-void

    .line 906
    :cond_1
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->updateButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 907
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->check()V

    return-void

    .line 910
    :cond_2
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->diagnosticsButton(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 911
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    :cond_3
    return-void
.end method

.method private toggleBoolean(Ljava/lang/String;Z)V
    .locals 1

    .line 549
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

    .line 409
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    goto :goto_0

    .line 410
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

    .line 411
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
    const/4 v2, 0x6

    const/4 v3, 0x1

    if-ge v1, v2, :cond_6

    .line 853
    invoke-static {p3, v1}, Lcom/vino/car3dwall/HudLayout;->widgetRow(FI)Landroid/graphics/RectF;

    move-result-object v2

    .line 854
    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 856
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 857
    const-string p1, "showClock"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_1
    if-ne v1, v3, :cond_2

    .line 859
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 860
    const-string p1, "showDate"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_2
    const/4 p1, 0x2

    if-ne v1, p1, :cond_3

    .line 862
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 863
    const-string p1, "showStatus"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_3
    const/4 p1, 0x3

    if-ne v1, p1, :cond_4

    .line 865
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    .line 866
    const-string p1, "showWeather"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_4
    const/4 p1, 0x4

    if-ne v1, p1, :cond_5

    .line 868
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 869
    const-string p1, "showDock"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    .line 871
    :cond_5
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    .line 872
    const-string p1, "showTyreLabels"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_6
    move v1, v0

    .line 876
    :goto_1
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    if-ge v1, v2, :cond_9

    .line 877
    invoke-static {p3, v1, v3}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_7

    if-lez v1, :cond_7

    .line 878
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    add-int/lit8 p2, v1, -0x1

    aget p3, p1, p2

    .line 879
    aget v0, p1, v1

    aput v0, p1, p2

    .line 880
    aput p3, p1, v1

    .line 881
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->persistDockOrder()V

    return-void

    .line 884
    :cond_7
    invoke-static {p3, v1, v0}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v4, v2

    sub-int/2addr v4, v3

    if-ge v1, v4, :cond_8

    add-int/lit8 p1, v1, 0x1

    .line 885
    aget p2, v2, p1

    .line 886
    aget p3, v2, v1

    aput p3, v2, p1

    .line 887
    aput p2, v2, v1

    .line 888
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->persistDockOrder()V

    return-void

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_9
    return-void
.end method


# virtual methods
.method declared-synchronized animate(J)Z
    .locals 8

    monitor-enter p0

    .line 491
    :try_start_0
    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 492
    monitor-exit p0

    return v5

    :cond_0
    sub-long v0, p1, v0

    long-to-float v0, v0

    const/high16 v1, 0x43af0000    # 350.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 494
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

    .line 496
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v4

    .line 497
    :goto_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->start:F

    sub-float v4, v1, v0

    mul-float/2addr v4, v6

    add-float/2addr v0, v4

    iput v0, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    .line 498
    iget-wide v6, p0, Lcom/vino/car3dwall/Desk;->began:J

    sub-long/2addr p1, v6

    const-wide/16 v6, 0x15e

    cmp-long p1, p1, v6

    if-ltz p1, :cond_2

    .line 499
    iput-wide v2, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 500
    iput v1, p0, Lcom/vino/car3dwall/Desk;->reveal:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 501
    monitor-exit p0

    return v5

    .line 503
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

    .line 290
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 291
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 293
    :try_start_1
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 294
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

    .line 295
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 296
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 297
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

    .line 205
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

    .line 458
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 459
    monitor-exit p0

    return v1

    .line 461
    :cond_0
    :try_start_1
    iput-boolean v1, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 462
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 463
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

    .line 201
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

    .line 307
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->fallback(Lcom/vino/car3dwall/VehicleEntry;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 308
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v1, p1, :cond_0

    .line 309
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 310
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 311
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    .line 312
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "hanModel"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 313
    monitor-exit p0

    return v0

    .line 315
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

    .line 415
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-static {v0, v1}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method keys()Ljava/lang/String;
    .locals 2

    .line 217
    iget v0, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    if-nez v0, :cond_0

    .line 218
    const-string v0, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c"

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 220
    const-string v0, "ABCDEFGHJKLMNPQRSTUVWXYZ"

    return-object v0

    :cond_1
    const-string v0, "0123456789ABCDEFGHJKLMNPQRSTUVWXYZ"

    return-object v0
.end method

.method left(IIZ)F
    .locals 0

    .line 424
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p2

    int-to-float p1, p1

    const p3, 0x44018000    # 518.0f

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    const/4 p2, 0x0

    .line 425
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method loadPaints(Landroid/content/res/AssetManager;)V
    .locals 4

    .line 225
    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "paints.json"

    invoke-static {p1, v2}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 226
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

    .line 227
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 228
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

    .line 232
    :catch_0
    const-string p1, "HanRender"

    const-string v0, "Invalid or missing paints.json; using original colours"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method mainPanel()Z
    .locals 2

    .line 196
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

    .line 213
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Finish;->name:Ljava/lang/String;

    return-object v0
.end method

.method declared-synchronized panel(Z)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 467
    :try_start_0
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 468
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v1, :cond_0

    .line 469
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    .line 471
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v1, :cond_1

    .line 472
    invoke-virtual {v1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    :cond_1
    const/4 v1, 0x0

    .line 474
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 475
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->open:Z

    .line 476
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->dropdown:Z

    .line 477
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->models:Z

    .line 478
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 479
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 480
    iget p1, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    iput p1, p0, Lcom/vino/car3dwall/Desk;->start:F

    .line 481
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 482
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 483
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

    .line 434
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p1

    return p1
.end method

.method panelTop(IIZ)F
    .locals 0

    const/high16 p3, 0x41900000    # 18.0f

    .line 438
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

    .line 301
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v0, p1, :cond_0

    .line 302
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

    .line 304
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

    .line 323
    :try_start_0
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    .line 324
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

    .line 325
    const-string v0, "theme"

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 326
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

    .line 327
    :goto_1
    const-string v3, "light"

    sget-object v4, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v4, v4

    invoke-static {p1, v3, v0, v4}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 328
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 329
    const-string v0, "showClock"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 330
    const-string v0, "showDate"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 331
    const-string v0, "showStatus"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 332
    const-string v0, "showDock"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 333
    const-string v0, "showWeather"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    .line 334
    const-string v0, "showTyreLabels"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    .line 335
    const-string v0, "hudHidden"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 336
    iput v2, p0, Lcom/vino/car3dwall/Desk;->tab:I

    .line 337
    const-string v0, "fpsMode"

    const/4 v3, 0x3

    invoke-static {p1, v0, v2, v3}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 338
    const-string v0, "snowQuality"

    invoke-static {p1, v0, v1, v3}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 339
    const-string v0, "dockOrder"

    const-string v3, "0,1,2,3,4,5"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Desk;->loadDockOrder(Ljava/lang/String;)V

    .line 340
    iget v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-static {v0}, Lcom/vino/car3dwall/WeatherPolicy;->setParticleQuality(I)V

    .line 341
    const-string v0, "hd"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 342
    const-string v0, "plate"

    const-string v3, ""

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 343
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 344
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 345
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 346
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->agreed:Z

    .line 347
    iput-boolean v1, p0, Lcom/vino/car3dwall/Desk;->unlocked:Z

    .line 348
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 349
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
    .locals 3

    .line 528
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

    .line 529
    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v1, :cond_0

    const-string v1, " \u00b7 \u591c\u95f4"

    goto :goto_0

    :cond_0
    const-string v1, " \u00b7 \u767d\u5929"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method declared-synchronized shouldSkipFrame(J)Z
    .locals 5

    monitor-enter p0

    .line 508
    :try_start_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 509
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 510
    monitor-exit p0

    return v2

    .line 512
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

    .line 517
    :cond_2
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 518
    monitor-exit p0

    return v2

    .line 520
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

    .line 521
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 523
    :cond_4
    :try_start_3
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 524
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

    .line 553
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 554
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    .line 555
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    .line 556
    invoke-direct {v1}, Lcom/vino/car3dwall/Desk;->markInteraction()V

    .line 557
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

    .line 558
    iget-object v2, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v2, v2, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    move-object/from16 v3, p1

    move/from16 v4, p3

    invoke-virtual {v2, v3, v0, v4, v10}, Lcom/vino/car3dwall/Announcements;->touch(Landroid/view/MotionEvent;IIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 559
    monitor-exit p0

    return v11

    :cond_0
    move-object/from16 v3, p1

    move/from16 v4, p3

    .line 561
    :try_start_1
    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v5

    div-float v6, v8, v5

    div-float v5, v9, v5

    move v4, v6

    .line 564
    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/HudLayout;->vw(II)F

    move-result v6

    .line 566
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/4 v12, 0x5

    const-wide/high16 v13, 0x4032000000000000L    # 18.0

    const/4 v15, 0x3

    if-nez v7, :cond_5

    if-nez v2, :cond_1

    .line 568
    iput v8, v1, Lcom/vino/car3dwall/Desk;->x0:F

    .line 569
    iput v9, v1, Lcom/vino/car3dwall/Desk;->y0:F

    :cond_1
    if-eq v2, v15, :cond_2

    if-eq v2, v12, :cond_2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    .line 571
    iget v3, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v3, v8, v3

    float-to-double v3, v3

    iget v5, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v5, v9, v5

    float-to-double v5, v5

    .line 572
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    cmpl-double v3, v3, v13

    if-ltz v3, :cond_3

    :cond_2
    const/high16 v3, 0x7fc00000    # Float.NaN

    .line 573
    iput v3, v1, Lcom/vino/car3dwall/Desk;->x0:F

    :cond_3
    if-ne v2, v11, :cond_4

    .line 575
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

    .line 576
    invoke-static/range {p2 .. p4}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v2

    .line 577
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

    .line 580
    iget v5, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float/2addr v5, v0

    div-float/2addr v5, v2

    add-float/2addr v5, v4

    .line 581
    iget v0, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float/2addr v0, v3

    div-float/2addr v0, v2

    .line 582
    sget-object v2, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    invoke-virtual {v2, v8, v9}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2, v5, v0}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 583
    iput-boolean v11, v1, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 584
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "usageNoticeV2"

    invoke-interface {v0, v2, v11}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 585
    iput-boolean v11, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    .line 586
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v11

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    .line 587
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->consent:Ljava/lang/Runnable;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 590
    :cond_4
    monitor-exit p0

    return v11

    :cond_5
    if-nez v2, :cond_7

    .line 594
    :try_start_2
    iput v8, v1, Lcom/vino/car3dwall/Desk;->x0:F

    .line 595
    iput v9, v1, Lcom/vino/car3dwall/Desk;->y0:F

    const/4 v0, 0x0

    .line 596
    iput-object v0, v1, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 597
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v7, :cond_7

    iget-object v7, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v7, :cond_7

    .line 598
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v7, :cond_6

    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object v0

    :cond_6
    if-eqz v0, :cond_7

    move-wide/from16 v16, v13

    .line 599
    invoke-virtual {v3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v13

    invoke-virtual {v0, v13, v14}, Lcom/vino/car3dwall/UploadConfirmation;->accepts(J)Z

    move-result v7

    if-eqz v7, :cond_8

    const/high16 v7, 0x43ee0000    # 476.0f

    .line 600
    invoke-static {v6, v7}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v7

    .line 601
    sget-object v13, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    iget v14, v7, Landroid/graphics/RectF;->left:F

    sub-float v14, v4, v14

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float v7, v5, v7

    invoke-virtual {v13, v14, v7}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 602
    iput-object v0, v1, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 603
    invoke-virtual {v3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v13

    iput-wide v13, v1, Lcom/vino/car3dwall/Desk;->confirmTime:J

    goto :goto_0

    :cond_7
    move-wide/from16 v16, v13

    .line 608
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

    .line 610
    :goto_1
    iget-boolean v11, v1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v11, :cond_11

    .line 611
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_a

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v11, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-eq v0, v11, :cond_a

    .line 612
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Desk;->reportTouch(ILandroid/view/MotionEvent;FFFZ)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v0

    .line 614
    :cond_a
    :try_start_3
    iget-boolean v0, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    if-ne v2, v0, :cond_b

    if-nez v7, :cond_b

    .line 615
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->diagnosticsTap(FFF)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 616
    :cond_b
    monitor-exit p0

    return v0

    :cond_c
    const/4 v0, 0x1

    .line 618
    :try_start_4
    iget-object v3, v1, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v3, :cond_e

    if-ne v2, v0, :cond_d

    if-nez v7, :cond_d

    .line 619
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->edit(FFF)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 620
    :cond_d
    monitor-exit p0

    return v0

    .line 622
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

    .line 623
    invoke-direct/range {v1 .. v9}, Lcom/vino/car3dwall/Desk;->paintTouch(Landroid/view/MotionEvent;IFFFFFZ)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v0

    :cond_f
    if-ne v2, v0, :cond_10

    if-nez v7, :cond_10

    .line 626
    :try_start_6
    invoke-direct {v1, v4, v5, v6, v10}, Lcom/vino/car3dwall/Desk;->settingsTap(FFFZ)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 628
    :cond_10
    monitor-exit p0

    return v0

    .line 631
    :cond_11
    :try_start_7
    iget-boolean v3, v1, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    const/4 v8, -0x1

    if-eqz v3, :cond_17

    const/4 v3, -0x4

    if-nez v2, :cond_13

    .line 633
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->restorePill(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 634
    iput v3, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 635
    monitor-exit p0

    :goto_2
    const/16 v18, 0x1

    return v18

    .line 637
    :cond_12
    monitor-exit p0

    return v0

    .line 639
    :cond_13
    :try_start_8
    iget v4, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ne v4, v3, :cond_16

    const/4 v3, 0x1

    if-eq v2, v3, :cond_14

    if-ne v2, v15, :cond_15

    .line 641
    :cond_14
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ne v2, v3, :cond_15

    if-nez v7, :cond_15

    .line 643
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 644
    const-string v2, "hudHidden"

    invoke-direct {v1, v2, v0}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    .line 645
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v3

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 648
    :cond_15
    monitor-exit p0

    goto :goto_2

    .line 650
    :cond_16
    monitor-exit p0

    return v0

    :cond_17
    const/4 v3, -0x3

    const/4 v9, -0x2

    if-nez v2, :cond_1c

    .line 655
    :try_start_9
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->dockSlotAt(FFF)I

    move-result v2

    iput v2, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ltz v2, :cond_18

    const/4 v2, 0x1

    .line 657
    iput-boolean v2, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 658
    monitor-exit p0

    return v2

    .line 660
    :cond_18
    :try_start_a
    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showDock:Z

    if-nez v2, :cond_19

    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->fallbackSettings(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 661
    iput v9, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 662
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 663
    monitor-exit p0

    return v0

    .line 665
    :cond_19
    :try_start_b
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->clockRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-nez v2, :cond_1b

    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showStatus:Z

    if-eqz v2, :cond_1a

    .line 666
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1a

    goto :goto_3

    .line 671
    :cond_1a
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 672
    monitor-exit p0

    return v0

    .line 667
    :cond_1b
    :goto_3
    :try_start_c
    iput v3, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 668
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 669
    monitor-exit p0

    return v0

    .line 674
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

    .line 698
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->clockRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 699
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    .line 700
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    .line 701
    :cond_1e
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    const/16 v18, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 702
    monitor-exit p0

    return v18

    .line 704
    :cond_1f
    :try_start_e
    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showStatus:Z

    if-eqz v2, :cond_21

    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 705
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    .line 706
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    .line 707
    :cond_20
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    const/16 v18, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 708
    monitor-exit p0

    return v18

    .line 711
    :cond_21
    monitor-exit p0

    return v0

    :cond_22
    :goto_4
    const/4 v11, 0x1

    if-ne v2, v11, :cond_27

    .line 677
    :try_start_f
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 678
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    if-nez v7, :cond_26

    if-eq v10, v9, :cond_24

    if-ne v10, v3, :cond_23

    goto :goto_5

    .line 683
    :cond_23
    invoke-direct {v1, v10}, Lcom/vino/car3dwall/Desk;->activateDockSlot(I)V

    goto :goto_6

    .line 681
    :cond_24
    :goto_5
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    .line 685
    :goto_6
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    .line 686
    :cond_25
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    const/16 v18, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 688
    :cond_26
    monitor-exit p0

    goto/16 :goto_2

    :cond_27
    move/from16 v18, v11

    if-eq v2, v15, :cond_29

    const/4 v3, 0x5

    if-ne v2, v3, :cond_28

    goto :goto_7

    .line 695
    :cond_28
    monitor-exit p0

    return v18

    .line 691
    :cond_29
    :goto_7
    :try_start_10
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 692
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 693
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

    .line 393
    :try_start_0
    iput p1, p0, Lcom/vino/car3dwall/Desk;->systemNight:I

    .line 394
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 395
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

    .line 398
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 399
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 403
    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameStatus(Lcom/vino/car3dwall/CarState;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameReadings(Lcom/vino/car3dwall/CarState;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 404
    :cond_0
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 406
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

.method vehicleStatusText()Ljava/lang/String;
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 540
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "\u8f66\u51b5\u79bb\u7ebf"

    return-object v0
.end method

.method visibleLeft(IIZ)F
    .locals 1

    .line 429
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v0

    .line 430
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

.method weatherTitle()Ljava/lang/String;
    .locals 2

    .line 533
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "\u964d\u96ea"

    return-object v0

    .line 534
    :cond_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "\u6df1\u79cb \u00b7 \u6674"

    return-object v0

    .line 535
    :cond_1
    const-string v0, "\u6674\u6717"

    return-object v0
.end method
