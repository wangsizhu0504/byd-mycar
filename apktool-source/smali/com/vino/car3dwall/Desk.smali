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

.field private static final PRESS_CLOCK:I = -0x3

.field private static final PRESS_FALLBACK:I = -0x2

.field private static final PRESS_MINI_CARD:I = -0x8

.field private static final PRESS_MINI_CENTER:I = -0x6

.field private static final PRESS_MINI_NEXT:I = -0x7

.field private static final PRESS_MINI_PREV:I = -0x5

.field private static final PRESS_NONE:I = -0x1

.field private static final PRESS_RESTORE:I = -0x4

.field private static final PRESS_TOP_STATUS:I = -0x9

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

    .line 58
    new-instance v0, Landroid/graphics/RectF;

    const v1, 0x440b8000    # 558.0f

    const/high16 v2, 0x43980000    # 304.0f

    const/high16 v3, 0x42080000    # 34.0f

    const/high16 v4, 0x437c0000    # 252.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    .line 59
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41d00000    # 26.0f

    const v2, 0x43ba8000    # 373.0f

    const/high16 v3, 0x43580000    # 216.0f

    const/high16 v4, 0x43d60000    # 428.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    .line 60
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v5, 0x43640000    # 228.0f

    const/high16 v6, 0x43d10000    # 418.0f

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    .line 61
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v1, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    .line 62
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41e00000    # 28.0f

    const/high16 v2, 0x43f60000    # 492.0f

    const/high16 v4, 0x44080000    # 544.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    .line 63
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v6, 0x43d00000    # 416.0f

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    .line 64
    new-instance v0, Landroid/graphics/RectF;

    const v2, 0x43ed8000    # 475.0f

    const v4, 0x4403c000    # 527.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    .line 65
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v5, v2, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/vino/car3dwall/Desk;->PLATE_SAVE:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Landroid/content/SharedPreferences;Lcom/vino/car3dwall/VehicleCatalog;)V
    .locals 5

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    sget-object v0, Lcom/vino/car3dwall/CarState;->OFFLINE:Lcom/vino/car3dwall/CarState;

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    const/4 v0, 0x1

    .line 116
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 117
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 118
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 119
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 120
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    .line 121
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    .line 123
    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    const/4 v1, 0x6

    .line 124
    new-array v1, v1, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    const/4 v1, 0x4

    .line 126
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->tyreX:[F

    .line 127
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->tyreY:[F

    .line 128
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->tyreWheel:[I

    .line 129
    new-array v1, v1, [Z

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->tyreVisible:[Z

    const/4 v1, -0x1

    .line 133
    iput v1, p0, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 136
    new-instance v1, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/vino/car3dwall/Desk$$ExternalSyntheticLambda0;-><init>()V

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->diagnosticConsentChanged:Ljava/lang/Runnable;

    .line 137
    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    .line 138
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, ""

    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->edition:Ljava/lang/String;

    .line 139
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->boot:Landroid/content/SharedPreferences;

    .line 140
    sget-object v2, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v2, v2

    const-string v3, "theme"

    const/4 v4, 0x0

    invoke-static {p1, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v2

    iput v2, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 141
    sget-object v2, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v2, v2

    const-string v3, "light"

    invoke-static {p1, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 142
    iget-object p1, p2, Lcom/vino/car3dwall/VehicleCatalog;->defaultModel:Lcom/vino/car3dwall/VehicleEntry;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 143
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 144
    iput v4, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 145
    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 146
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

    .line 772
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget p1, v0, p1

    if-ltz p1, :cond_0

    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    .line 774
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 776
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->openDiagnostics()V

    return-void

    :cond_1
    const/4 v0, 0x5

    if-ne p1, v0, :cond_2

    const/4 p1, 0x1

    .line 778
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 779
    const-string v0, "hudHidden"

    invoke-direct {p0, v0, p1}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    const/4 p1, 0x0

    .line 780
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

    .line 154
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

.method private cycleTheme(I)V
    .locals 2

    .line 746
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    add-int/2addr v0, p1

    sget-object p1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, p1

    add-int/2addr v0, v1

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 747
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "theme"

    iget v1, p0, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 748
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 749
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void
.end method

.method private diagnosticsTap(FFF)V
    .locals 1

    const/high16 v0, 0x43ee0000    # 476.0f

    .line 998
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p3

    .line 999
    iget v0, p3, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    .line 1000
    iget p3, p3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, p3

    const/high16 p3, 0x42a00000    # 80.0f

    cmpg-float p3, p2, p3

    if-gez p3, :cond_1

    const p2, 0x43b38000    # 359.0f

    cmpl-float p1, p1, p2

    const/4 p2, 0x0

    if-lez p1, :cond_0

    .line 1003
    invoke-virtual {p0, p2}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    .line 1005
    :cond_0
    iput-boolean p2, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 1006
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

    .line 1013
    :cond_2
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/high16 p2, 0x43580000    # 216.0f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_3

    .line 1014
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->refresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1015
    :cond_3
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1016
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->prepare()V

    :cond_4
    :goto_0
    return-void
.end method

.method private dockSlotAt(FFF)I
    .locals 4

    .line 760
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 763
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-ge v0, v3, :cond_2

    .line 764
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

    .line 1023
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p3

    .line 1024
    iget v0, p3, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    .line 1025
    iget p3, p3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, p3

    const/high16 p3, 0x42a00000    # 80.0f

    cmpg-float p3, p2, p3

    const/4 v0, 0x0

    if-gez p3, :cond_0

    const/high16 p2, 0x43b60000    # 364.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_4

    .line 1027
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

    .line 1031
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

    .line 1036
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->keys()Ljava/lang/String;

    move-result-object p1

    if-ltz p2, :cond_4

    .line 1037
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    if-ge p2, p3, :cond_4

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x8

    if-ne p3, v0, :cond_4

    .line 1038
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

    .line 1039
    iget p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    add-int/lit8 p1, p1, 0x1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    .line 1040
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    .line 1044
    :cond_2
    sget-object p3, Lcom/vino/car3dwall/Desk;->PLATE_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1045
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 1046
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    .line 1047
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

    .line 1048
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 1049
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 1050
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

    .line 1051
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

    .line 1115
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const v0, 0x43898000    # 275.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    .line 1116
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

    .line 1120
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

    .line 1123
    :cond_4
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1124
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    return-void

    .line 1127
    :cond_5
    sget-object v0, Lcom/vino/car3dwall/Desk;->PAINT_SAVE:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1128
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    const/4 p1, 0x0

    .line 1129
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 1130
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length p1, p1

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 1131
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 1134
    :cond_6
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->material:Z

    if-eqz v0, :cond_9

    .line 1135
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->presetAt(FF)I

    move-result v0

    if-ltz v0, :cond_7

    .line 1136
    sget-object v1, Lcom/vino/car3dwall/PaintMaterial;->PRESETS:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    array-length v1, v1

    if-ge v0, v1, :cond_7

    .line 1137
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

    .line 1139
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    sget-object p2, Lcom/vino/car3dwall/PaintMaterial;->DEFAULT:Lcom/vino/car3dwall/PaintMaterial;

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Paints$Editor;->apply(Lcom/vino/car3dwall/PaintMaterial;)V

    .line 1141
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

    .line 1145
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

    .line 1149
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

    .line 1150
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    :cond_b
    return-void

    .line 1111
    :cond_c
    :goto_3
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    return-void
.end method

.method static image(IZ)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 428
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

    .line 429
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

    .line 361
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 362
    aput v1, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    goto :goto_2

    .line 367
    :cond_1
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 368
    array-length v1, p1

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v3, v2

    if-eq v1, v3, :cond_2

    goto :goto_2

    .line 371
    :cond_2
    array-length v1, v2

    new-array v1, v1, [Z

    .line 372
    array-length v2, v2

    new-array v2, v2, [I

    move v3, v0

    .line 373
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_5

    .line 375
    :try_start_0
    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_4

    .line 376
    iget-object v5, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v5, v5

    if-ge v4, v5, :cond_4

    aget-boolean v5, v1, v4

    if-eqz v5, :cond_3

    goto :goto_2

    .line 379
    :cond_3
    aput v4, v2, v3

    const/4 v5, 0x1

    .line 380
    aput-boolean v5, v1, v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catch_0
    :cond_4
    :goto_2
    return-void

    .line 385
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v1, p1

    invoke-static {v2, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private lookTabTap(FFF)V
    .locals 5

    .line 859
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    .line 860
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v1

    add-int/2addr v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    .line 862
    invoke-static {p3, v3}, Lcom/vino/car3dwall/HudLayout;->swatchCell(FI)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-nez v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-ge v3, v0, :cond_1

    .line 864
    invoke-direct {p0, v3}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 865
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 866
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz p1, :cond_2

    .line 867
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Desk;->savePaint(I)V

    .line 868
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    .line 870
    :cond_2
    new-instance p1, Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-direct {p1, p2, p3}, Lcom/vino/car3dwall/Paints$Editor;-><init>(Lcom/vino/car3dwall/Paints$Finish;Z)V

    .line 871
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 872
    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 876
    :cond_3
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->customAllowed()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->customPaintButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 877
    new-instance p1, Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-direct {p1, p2, p3}, Lcom/vino/car3dwall/Paints$Editor;-><init>(Lcom/vino/car3dwall/Paints$Finish;Z)V

    .line 878
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 879
    iget-object p1, p1, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 882
    :cond_4
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->plateEditButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_7

    .line 883
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 884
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

    .line 885
    :goto_2
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 886
    iput v2, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    return-void

    .line 889
    :cond_7
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->plateClearButton(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 890
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 891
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

    .line 554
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

    .line 179
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method static noticeTop(IIZ)F
    .locals 4

    .line 183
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

    .line 188
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method private openDiagnostics()V
    .locals 2

    const/4 v0, 0x3

    .line 785
    iput v0, p0, Lcom/vino/car3dwall/Desk;->tab:I

    const/4 v0, 0x1

    .line 786
    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 787
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 788
    iget v1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void
.end method

.method private openTab(I)V
    .locals 1

    const/4 v0, 0x3

    .line 495
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->tab:I

    const/4 p1, 0x1

    .line 496
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void
.end method

.method private static option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I
    .locals 0

    .line 192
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

    .line 1057
    invoke-static {p7, p1}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p1

    .line 1058
    iget p3, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr p5, p3

    .line 1059
    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p6, p1

    const/4 p1, 0x1

    if-nez p2, :cond_1

    .line 1061
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2, p5, p6}, Lcom/vino/car3dwall/Paints$Editor;->begin(FF)V

    .line 1062
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-boolean p2, p2, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    if-eqz p2, :cond_0

    .line 1063
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2}, Lcom/vino/car3dwall/Paints$Editor;->shown()Lcom/vino/car3dwall/Paints$Finish;

    move-result-object p2

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1064
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_0
    return p1

    .line 1068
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

    .line 1071
    :cond_2
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput-boolean v1, p2, Lcom/vino/car3dwall/Paints$Editor;->comparing:Z

    .line 1072
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1073
    iput p7, p0, Lcom/vino/car3dwall/Desk;->x0:F

    .line 1074
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_3
    return p1

    :cond_4
    const/4 p3, 0x2

    if-ne p2, p3, :cond_6

    .line 1079
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget p2, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    if-eqz p2, :cond_5

    .line 1080
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    invoke-virtual {p2, p5, p6}, Lcom/vino/car3dwall/Paints$Editor;->move(FF)V

    .line 1081
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p3, p3, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    if-eq p2, p3, :cond_5

    .line 1082
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1083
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

    .line 1094
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget p2, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    if-eqz p2, :cond_9

    .line 1095
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput v1, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    .line 1096
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iget-object p2, p2, Lcom/vino/car3dwall/Paints$Editor;->preview:Lcom/vino/car3dwall/Paints$Finish;

    iput-object p2, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 1097
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 1098
    :cond_8
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return p1

    :cond_9
    if-nez p8, :cond_a

    .line 1102
    invoke-direct {p0, p5, p6}, Lcom/vino/car3dwall/Desk;->editPaintTap(FF)V

    .line 1103
    iget p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/vino/car3dwall/Desk;->revision:I

    :cond_a
    return p1

    .line 1089
    :cond_b
    :goto_0
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    iput v1, p2, Lcom/vino/car3dwall/Paints$Editor;->drag:I

    .line 1090
    iput p7, p0, Lcom/vino/car3dwall/Desk;->x0:F

    return p1
.end method

.method private persistDockOrder()V
    .locals 3

    .line 389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 390
    :goto_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const/16 v2, 0x2c

    .line 391
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 392
    :cond_0
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 394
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

    .line 398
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

    .line 961
    invoke-static {p5, p2}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object p2

    .line 962
    iget p5, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr p3, p5

    .line 963
    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p4, p2

    .line 964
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

    .line 966
    sget-object p2, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 967
    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p2}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_0

    .line 968
    :cond_0
    sget-object p2, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p2, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    if-eqz p2, :cond_1

    .line 969
    iget-object p3, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->confirmTime:J

    invoke-virtual {p3, p2, v0, v1}, Lcom/vino/car3dwall/Reports;->confirmUpload(Lcom/vino/car3dwall/UploadConfirmation;J)V

    :cond_1
    :goto_0
    if-ne p1, p5, :cond_2

    const/4 p1, 0x0

    .line 972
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

    .line 977
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    return p5

    .line 980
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

    .line 981
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    const-string p2, "https://github.com/wangsizhu0504/byd-mycar"

    invoke-virtual {p1, p2}, Lcom/vino/car3dwall/Reports;->openLink(Ljava/lang/String;)Z

    return p5

    .line 984
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p1, p1, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {p1}, Lcom/vino/car3dwall/Desk;->splitReport(Lcom/vino/car3dwall/Reports$Page;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 985
    sget-object p1, Lcom/vino/car3dwall/Desk;->UPLOAD_CANCEL:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 986
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    goto :goto_1

    .line 987
    :cond_6
    sget-object p1, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 988
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    goto :goto_1

    .line 990
    :cond_7
    sget-object p1, Lcom/vino/car3dwall/Desk;->REPORT_DONE:Landroid/graphics/RectF;

    invoke-virtual {p1, p3, p4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 991
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->action()V

    :cond_8
    :goto_1
    return p5
.end method

.method private restorePaint()V
    .locals 10

    .line 246
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 247
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 248
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->palettes:Ljava/util/Map;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, ""

    sget-object v3, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vino/car3dwall/Paints;

    .line 251
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    .line 252
    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    const-string v3, "finish"

    const/4 v4, 0x0

    if-ne v0, v2, :cond_1

    .line 253
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v2, v2, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v2

    invoke-static {v0, v3, v4, v2}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 254
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iget v2, p0, Lcom/vino/car3dwall/Desk;->finish:I

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    .line 255
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    return-void

    .line 258
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, -0x1

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_3

    .line 260
    sget-object v1, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    iget-object v1, v1, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v1, v1

    if-lt v0, v1, :cond_2

    goto :goto_0

    .line 261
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

    .line 262
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "paint."

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    .line 263
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/Paints;->index(I)I

    move-result v1

    if-ltz v1, :cond_4

    .line 264
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "paint..chosenCustom"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const/4 v4, 0x1

    .line 265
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

    .line 266
    :goto_3
    new-instance v5, Lcom/vino/car3dwall/PaintMaterial;

    iget-object v6, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "paint..rough100"

    iget v8, v3, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    .line 267
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    iget-object v7, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "paint..metal100"

    iget v9, v3, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 268
    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iget-object v8, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "paint..coat100"

    iget v3, v3, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    .line 269
    invoke-interface {v8, v9, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-direct {v5, v6, v7, v3}, Lcom/vino/car3dwall/PaintMaterial;-><init>(III)V

    if-nez v4, :cond_8

    .line 271
    iget-object v3, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 273
    :cond_8
    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    invoke-direct {v2, v0, v5}, Lcom/vino/car3dwall/Paints$Finish;-><init>(ILcom/vino/car3dwall/PaintMaterial;)V

    iput-object v2, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-eqz v4, :cond_9

    .line 274
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v0, v0

    goto :goto_4

    :cond_9
    move v0, v1

    :goto_4
    iput v0, p0, Lcom/vino/car3dwall/Desk;->finish:I

    if-eqz v4, :cond_a

    .line 275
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

    .line 279
    iput p1, p0, Lcom/vino/car3dwall/Desk;->finish:I

    .line 280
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

    .line 281
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 282
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->paints:Lcom/vino/car3dwall/Paints;

    sget-object v2, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    if-ne v1, v2, :cond_1

    .line 283
    const-string v1, "finish"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 285
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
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

    .line 287
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    if-ne p1, v1, :cond_3

    if-eqz v1, :cond_3

    .line 288
    iget-object p1, v1, Lcom/vino/car3dwall/Paints$Finish;->material:Lcom/vino/car3dwall/PaintMaterial;

    .line 289
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->custom:Lcom/vino/car3dwall/Paints$Finish;

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    const-string v2, "paint..custom"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..rough100"

    iget v3, p1, Lcom/vino/car3dwall/PaintMaterial;->rough:I

    .line 290
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..metal100"

    iget v3, p1, Lcom/vino/car3dwall/PaintMaterial;->metal:I

    .line 291
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "paint..coat100"

    iget p1, p1, Lcom/vino/car3dwall/PaintMaterial;->coat:I

    .line 292
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 295
    :cond_3
    :goto_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static scale(II)F
    .locals 0

    .line 459
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p0

    return p0
.end method

.method private sceneTabTap(FFFZ)V
    .locals 2

    const/4 p4, 0x0

    move v0, p4

    .line 831
    :goto_0
    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 832
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->wallpaperCard(FI)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 833
    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 834
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "theme"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->theme:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 835
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 836
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/high16 v0, 0x43680000    # 232.0f

    .line 840
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 841
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    const/4 p3, 0x3

    invoke-static {p2, p1, p3}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 842
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "light"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->mode:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 843
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 844
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    return-void

    :cond_2
    const/high16 v0, 0x43a10000    # 322.0f

    .line 847
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 848
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    const/4 p3, 0x2

    invoke-static {p2, p1, p3}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    if-nez p1, :cond_3

    const/4 p4, 0x1

    :cond_3
    iput-boolean p4, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 849
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "hd"

    iget-boolean p3, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 852
    :cond_4
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->applyWallpaper(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    if-eqz p1, :cond_5

    .line 853
    invoke-virtual {p0, p4}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    .line 854
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->choose:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_5
    return-void
.end method

.method static settingsScale(II)F
    .locals 0

    .line 455
    invoke-static {p0, p1}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p0

    return p0
.end method

.method private settingsTap(FFFZ)V
    .locals 3

    .line 792
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->drawer(F)Landroid/graphics/RectF;

    move-result-object v0

    .line 793
    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 794
    invoke-virtual {p0, v1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    .line 797
    :cond_0
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->closeRect(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 798
    invoke-virtual {p0, v1}, Lcom/vino/car3dwall/Desk;->panel(Z)V

    return-void

    :cond_1
    :goto_0
    const/4 v0, 0x4

    const/4 v2, 0x1

    if-ge v1, v0, :cond_3

    .line 802
    invoke-static {p3, v1}, Lcom/vino/car3dwall/HudLayout;->tabRect(FI)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 803
    iput v1, p0, Lcom/vino/car3dwall/Desk;->tab:I

    .line 804
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 808
    :cond_3
    iget v0, p0, Lcom/vino/car3dwall/Desk;->tab:I

    if-eqz v0, :cond_7

    if-eq v0, v2, :cond_6

    const/4 p4, 0x2

    if-eq v0, p4, :cond_5

    const/4 p4, 0x3

    if-eq v0, p4, :cond_4

    goto :goto_1

    .line 819
    :cond_4
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->systemTabTap(FFF)V

    goto :goto_1

    .line 816
    :cond_5
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->widgetsTabTap(FFF)V

    goto :goto_1

    .line 813
    :cond_6
    invoke-direct {p0, p1, p2, p3}, Lcom/vino/car3dwall/Desk;->lookTabTap(FFF)V

    goto :goto_1

    .line 810
    :cond_7
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/vino/car3dwall/Desk;->sceneTabTap(FFFZ)V

    .line 824
    :goto_1
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_8

    .line 825
    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 827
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

    .line 328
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

    .line 940
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_0

    .line 941
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    invoke-static {p2, p1, v2}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 942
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

    .line 945
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 946
    invoke-static {p3, v0}, Lcom/vino/car3dwall/HudLayout;->bottomSeg(FF)Landroid/graphics/RectF;

    move-result-object p2

    invoke-static {p2, p1, v2}, Lcom/vino/car3dwall/HudLayout;->segmentAt(Landroid/graphics/RectF;FI)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 947
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "snowQuality"

    iget p3, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 948
    iget p1, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-static {p1}, Lcom/vino/car3dwall/WeatherPolicy;->setParticleQuality(I)V

    return-void

    .line 951
    :cond_1
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->updateButton(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 952
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->check()V

    return-void

    .line 955
    :cond_2
    invoke-static {p3}, Lcom/vino/car3dwall/HudLayout;->diagnosticsButton(F)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 956
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    :cond_3
    return-void
.end method

.method private toggleBoolean(Ljava/lang/String;Z)V
    .locals 1

    .line 558
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private toggleDayNight()V
    .locals 3

    .line 753
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->night:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    iput v0, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 754
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "light"

    iget v2, p0, Lcom/vino/car3dwall/Desk;->mode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 755
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 756
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    return-void
.end method

.method private updateTime()V
    .locals 4

    .line 418
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/vino/car3dwall/Paints$Editor;->night:Z

    goto :goto_0

    .line 419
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

    .line 420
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

    .line 898
    invoke-static {p3, v1}, Lcom/vino/car3dwall/HudLayout;->widgetRow(FI)Landroid/graphics/RectF;

    move-result-object v2

    .line 899
    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 901
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 902
    const-string p1, "showClock"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_1
    if-ne v1, v3, :cond_2

    .line 904
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 905
    const-string p1, "showDate"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_2
    const/4 p1, 0x2

    if-ne v1, p1, :cond_3

    .line 907
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 908
    const-string p1, "showStatus"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_3
    const/4 p1, 0x3

    if-ne v1, p1, :cond_4

    .line 910
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    .line 911
    const-string p1, "showWeather"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_4
    const/4 p1, 0x4

    if-ne v1, p1, :cond_5

    .line 913
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 914
    const-string p1, "showDock"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    .line 916
    :cond_5
    iget-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    xor-int/2addr p1, v3

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    .line 917
    const-string p1, "showTyreLabels"

    iget-boolean p2, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    invoke-direct {p0, p1, p2}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_6
    move v1, v0

    .line 921
    :goto_1
    iget-object v2, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    array-length v2, v2

    if-ge v1, v2, :cond_9

    .line 922
    invoke-static {p3, v1, v3}, Lcom/vino/car3dwall/HudLayout;->dockOrderButton(FIZ)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_7

    if-lez v1, :cond_7

    .line 923
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->dockOrder:[I

    add-int/lit8 p2, v1, -0x1

    aget p3, p1, p2

    .line 924
    aget v0, p1, v1

    aput v0, p1, p2

    .line 925
    aput p3, p1, v1

    .line 926
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->persistDockOrder()V

    return-void

    .line 929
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

    .line 930
    aget p2, v2, p1

    .line 931
    aget p3, v2, v1

    aput p3, v2, p1

    .line 932
    aput p2, v2, v1

    .line 933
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

    .line 500
    :try_start_0
    iget-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 501
    monitor-exit p0

    return v5

    :cond_0
    sub-long v0, p1, v0

    long-to-float v0, v0

    const/high16 v1, 0x43af0000    # 350.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 503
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

    .line 505
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v4

    .line 506
    :goto_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->start:F

    sub-float v4, v1, v0

    mul-float/2addr v4, v6

    add-float/2addr v0, v4

    iput v0, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    .line 507
    iget-wide v6, p0, Lcom/vino/car3dwall/Desk;->began:J

    sub-long/2addr p1, v6

    const-wide/16 v6, 0x15e

    cmp-long p1, p1, v6

    if-ltz p1, :cond_2

    .line 508
    iput-wide v2, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 509
    iput v1, p0, Lcom/vino/car3dwall/Desk;->reveal:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 510
    monitor-exit p0

    return v5

    .line 512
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

    .line 299
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 300
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 302
    :try_start_1
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    .line 303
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

    .line 304
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 305
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 306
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

    .line 214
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

    .line 467
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 468
    monitor-exit p0

    return v1

    .line 470
    :cond_0
    :try_start_1
    iput-boolean v1, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 471
    iget v0, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 472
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

    .line 210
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

    .line 316
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->catalog:Lcom/vino/car3dwall/VehicleCatalog;

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/VehicleCatalog;->fallback(Lcom/vino/car3dwall/VehicleEntry;)Lcom/vino/car3dwall/VehicleEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 317
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v1, p1, :cond_0

    .line 318
    iput-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 319
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 320
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    .line 321
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "hanModel"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 322
    monitor-exit p0

    return v0

    .line 324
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

    .line 424
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    iget-boolean v1, p0, Lcom/vino/car3dwall/Desk;->night:Z

    invoke-static {v0, v1}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method keys()Ljava/lang/String;
    .locals 2

    .line 226
    iget v0, p0, Lcom/vino/car3dwall/Desk;->cursor:I

    if-nez v0, :cond_0

    .line 227
    const-string v0, "\u4eac\u6d25\u6caa\u6e1d\u5180\u8c6b\u4e91\u8fbd\u9ed1\u6e58\u7696\u9c81\u65b0\u82cf\u6d59\u8d63\u9102\u6842\u7518\u664b\u8499\u9655\u5409\u95fd\u8d35\u7ca4\u9752\u85cf\u5ddd\u5b81\u743c"

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 229
    const-string v0, "ABCDEFGHJKLMNPQRSTUVWXYZ"

    return-object v0

    :cond_1
    const-string v0, "0123456789ABCDEFGHJKLMNPQRSTUVWXYZ"

    return-object v0
.end method

.method left(IIZ)F
    .locals 0

    .line 433
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p2

    int-to-float p1, p1

    const p3, 0x44018000    # 518.0f

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    const/4 p2, 0x0

    .line 434
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method loadPaints(Landroid/content/res/AssetManager;)V
    .locals 4

    .line 234
    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "paints.json"

    invoke-static {p1, v2}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 235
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

    .line 236
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 237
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

    .line 241
    :catch_0
    const-string p1, "HanRender"

    const-string v0, "Invalid or missing paints.json; using original colours"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method mainPanel()Z
    .locals 2

    .line 205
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

    .line 222
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    iget-object v0, v0, Lcom/vino/car3dwall/Paints$Finish;->name:Ljava/lang/String;

    return-object v0
.end method

.method declared-synchronized panel(Z)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 476
    :try_start_0
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->tipping:Z

    .line 477
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->editor:Lcom/vino/car3dwall/Paints$Editor;

    if-eqz v1, :cond_0

    .line 478
    invoke-virtual {p0}, Lcom/vino/car3dwall/Desk;->cancelPaint()Z

    .line 480
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v1, :cond_1

    .line 481
    invoke-virtual {v1}, Lcom/vino/car3dwall/Reports;->dismiss()V

    :cond_1
    const/4 v1, 0x0

    .line 483
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 484
    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->open:Z

    .line 485
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->dropdown:Z

    .line 486
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->models:Z

    .line 487
    iput-object v1, p0, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    .line 488
    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    .line 489
    iget p1, p0, Lcom/vino/car3dwall/Desk;->reveal:F

    iput p1, p0, Lcom/vino/car3dwall/Desk;->start:F

    .line 490
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/vino/car3dwall/Desk;->began:J

    .line 491
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 492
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

    .line 443
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result p1

    return p1
.end method

.method panelTop(IIZ)F
    .locals 0

    const/high16 p3, 0x41900000    # 18.0f

    .line 447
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

    .line 310
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-ne v0, p1, :cond_0

    .line 311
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

    .line 313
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

    .line 332
    :try_start_0
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    .line 333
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

    .line 334
    const-string v0, "theme"

    sget-object v1, Lcom/vino/car3dwall/Desk;->SCENES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    .line 335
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

    .line 336
    :goto_1
    const-string v3, "light"

    sget-object v4, Lcom/vino/car3dwall/Desk;->MODES:[Ljava/lang/String;

    array-length v4, v4

    invoke-static {p1, v3, v0, v4}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->mode:I

    .line 337
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->restorePaint()V

    .line 338
    const-string v0, "showClock"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showClock:Z

    .line 339
    const-string v0, "showDate"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDate:Z

    .line 340
    const-string v0, "showStatus"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showStatus:Z

    .line 341
    const-string v0, "showDock"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showDock:Z

    .line 342
    const-string v0, "showWeather"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showWeather:Z

    .line 343
    const-string v0, "showTyreLabels"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->showTyreLabels:Z

    .line 344
    const-string v0, "hudHidden"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 345
    iput v2, p0, Lcom/vino/car3dwall/Desk;->tab:I

    .line 346
    const-string v0, "fpsMode"

    const/4 v3, 0x3

    invoke-static {p1, v0, v2, v3}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    .line 347
    const-string v0, "snowQuality"

    invoke-static {p1, v0, v1, v3}, Lcom/vino/car3dwall/Desk;->option(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    .line 348
    const-string v0, "dockOrder"

    const-string v3, "0,1,2,3,4,5"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Desk;->loadDockOrder(Ljava/lang/String;)V

    .line 349
    iget v0, p0, Lcom/vino/car3dwall/Desk;->snowQuality:I

    invoke-static {v0}, Lcom/vino/car3dwall/WeatherPolicy;->setParticleQuality(I)V

    .line 350
    const-string v0, "hd"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 351
    const-string v0, "plate"

    const-string v3, ""

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    .line 352
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->rememberBackground()V

    .line 353
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V

    .line 354
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 355
    iget-object p1, p0, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "usageNoticeV2"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Desk;->agreed:Z

    .line 356
    iput-boolean v1, p0, Lcom/vino/car3dwall/Desk;->unlocked:Z

    .line 357
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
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

    .line 537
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

    .line 538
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

    .line 517
    :try_start_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->fpsMode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 518
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 519
    monitor-exit p0

    return v2

    .line 521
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

    .line 526
    :cond_2
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 527
    monitor-exit p0

    return v2

    .line 529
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

    .line 530
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 532
    :cond_4
    :try_start_3
    iput-wide p1, p0, Lcom/vino/car3dwall/Desk;->lastRenderMs:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 533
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

    .line 562
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 563
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    .line 564
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    .line 565
    invoke-direct {v1}, Lcom/vino/car3dwall/Desk;->markInteraction()V

    .line 566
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

    .line 567
    iget-object v2, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v2, v2, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    move-object/from16 v3, p1

    move/from16 v4, p3

    invoke-virtual {v2, v3, v0, v4, v10}, Lcom/vino/car3dwall/Announcements;->touch(Landroid/view/MotionEvent;IIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 568
    monitor-exit p0

    return v11

    :cond_0
    move-object/from16 v3, p1

    move/from16 v4, p3

    .line 570
    :try_start_1
    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v5

    div-float v6, v8, v5

    div-float v5, v9, v5

    move v4, v6

    .line 573
    invoke-static/range {p2 .. p3}, Lcom/vino/car3dwall/HudLayout;->vw(II)F

    move-result v6

    .line 575
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    const/4 v12, 0x5

    const-wide/high16 v13, 0x4032000000000000L    # 18.0

    const/4 v15, 0x3

    if-nez v7, :cond_5

    if-nez v2, :cond_1

    .line 577
    iput v8, v1, Lcom/vino/car3dwall/Desk;->x0:F

    .line 578
    iput v9, v1, Lcom/vino/car3dwall/Desk;->y0:F

    :cond_1
    if-eq v2, v15, :cond_2

    if-eq v2, v12, :cond_2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    .line 580
    iget v3, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float v3, v8, v3

    float-to-double v3, v3

    iget v5, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float v5, v9, v5

    float-to-double v5, v5

    .line 581
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    cmpl-double v3, v3, v13

    if-ltz v3, :cond_3

    :cond_2
    const/high16 v3, 0x7fc00000    # Float.NaN

    .line 582
    iput v3, v1, Lcom/vino/car3dwall/Desk;->x0:F

    :cond_3
    if-ne v2, v11, :cond_4

    .line 584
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

    .line 585
    invoke-static/range {p2 .. p4}, Lcom/vino/car3dwall/Desk;->noticeScale(IIZ)F

    move-result v2

    .line 586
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

    .line 589
    iget v5, v1, Lcom/vino/car3dwall/Desk;->x0:F

    sub-float/2addr v5, v0

    div-float/2addr v5, v2

    add-float/2addr v5, v4

    .line 590
    iget v0, v1, Lcom/vino/car3dwall/Desk;->y0:F

    sub-float/2addr v0, v3

    div-float/2addr v0, v2

    .line 591
    sget-object v2, Lcom/vino/car3dwall/Desk;->AGREE:Landroid/graphics/RectF;

    invoke-virtual {v2, v8, v9}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2, v5, v0}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 592
    iput-boolean v11, v1, Lcom/vino/car3dwall/Desk;->onlineEnabled:Z

    .line 593
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "usageNoticeV2"

    invoke-interface {v0, v2, v11}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 594
    iput-boolean v11, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    .line 595
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v11

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    .line 596
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->consent:Ljava/lang/Runnable;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 599
    :cond_4
    monitor-exit p0

    return v11

    :cond_5
    if-nez v2, :cond_7

    .line 603
    :try_start_2
    iput v8, v1, Lcom/vino/car3dwall/Desk;->x0:F

    .line 604
    iput v9, v1, Lcom/vino/car3dwall/Desk;->y0:F

    const/4 v0, 0x0

    .line 605
    iput-object v0, v1, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 606
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v7, :cond_7

    iget-object v7, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v7, :cond_7

    .line 607
    iget-boolean v7, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v7, :cond_6

    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->prompt()Lcom/vino/car3dwall/UploadConfirmation;

    move-result-object v0

    :cond_6
    if-eqz v0, :cond_7

    move-wide/from16 v16, v13

    .line 608
    invoke-virtual {v3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v13

    invoke-virtual {v0, v13, v14}, Lcom/vino/car3dwall/UploadConfirmation;->accepts(J)Z

    move-result v7

    if-eqz v7, :cond_8

    const/high16 v7, 0x43ee0000    # 476.0f

    .line 609
    invoke-static {v6, v7}, Lcom/vino/car3dwall/HudLayout;->modal(FF)Landroid/graphics/RectF;

    move-result-object v7

    .line 610
    sget-object v13, Lcom/vino/car3dwall/Desk;->UPLOAD_SEND:Landroid/graphics/RectF;

    iget v14, v7, Landroid/graphics/RectF;->left:F

    sub-float v14, v4, v14

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float v7, v5, v7

    invoke-virtual {v13, v14, v7}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 611
    iput-object v0, v1, Lcom/vino/car3dwall/Desk;->confirmDown:Lcom/vino/car3dwall/UploadConfirmation;

    .line 612
    invoke-virtual {v3}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v13

    iput-wide v13, v1, Lcom/vino/car3dwall/Desk;->confirmTime:J

    goto :goto_0

    :cond_7
    move-wide/from16 v16, v13

    .line 617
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

    .line 619
    :goto_1
    iget-boolean v11, v1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz v11, :cond_11

    .line 620
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_a

    iget-object v0, v0, Lcom/vino/car3dwall/Reports;->page:Lcom/vino/car3dwall/Reports$Page;

    sget-object v11, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    if-eq v0, v11, :cond_a

    .line 621
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Desk;->reportTouch(ILandroid/view/MotionEvent;FFFZ)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v0

    .line 623
    :cond_a
    :try_start_3
    iget-boolean v0, v1, Lcom/vino/car3dwall/Desk;->diagnostics:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    if-ne v2, v0, :cond_b

    if-nez v7, :cond_b

    .line 624
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->diagnosticsTap(FFF)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 625
    :cond_b
    monitor-exit p0

    return v0

    :cond_c
    const/4 v0, 0x1

    .line 627
    :try_start_4
    iget-object v3, v1, Lcom/vino/car3dwall/Desk;->draft:Ljava/lang/String;

    if-eqz v3, :cond_e

    if-ne v2, v0, :cond_d

    if-nez v7, :cond_d

    .line 628
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->edit(FFF)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 629
    :cond_d
    monitor-exit p0

    return v0

    .line 631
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

    .line 632
    invoke-direct/range {v1 .. v9}, Lcom/vino/car3dwall/Desk;->paintTouch(Landroid/view/MotionEvent;IFFFFFZ)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return v0

    :cond_f
    if-ne v2, v0, :cond_10

    if-nez v7, :cond_10

    .line 635
    :try_start_6
    invoke-direct {v1, v4, v5, v6, v10}, Lcom/vino/car3dwall/Desk;->settingsTap(FFFZ)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 637
    :cond_10
    monitor-exit p0

    return v0

    .line 640
    :cond_11
    :try_start_7
    iget-boolean v3, v1, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    const/4 v8, -0x1

    if-eqz v3, :cond_17

    const/4 v3, -0x4

    if-nez v2, :cond_13

    .line 642
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->restorePill(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 643
    iput v3, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 644
    monitor-exit p0

    :goto_2
    const/16 v18, 0x1

    return v18

    .line 646
    :cond_12
    monitor-exit p0

    return v0

    .line 648
    :cond_13
    :try_start_8
    iget v4, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ne v4, v3, :cond_16

    const/4 v3, 0x1

    if-eq v2, v3, :cond_14

    if-ne v2, v15, :cond_15

    .line 650
    :cond_14
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-ne v2, v3, :cond_15

    if-nez v7, :cond_15

    .line 652
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->hudHidden:Z

    .line 653
    const-string v2, "hudHidden"

    invoke-direct {v1, v2, v0}, Lcom/vino/car3dwall/Desk;->toggleBoolean(Ljava/lang/String;Z)V

    .line 654
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/2addr v0, v3

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 657
    :cond_15
    monitor-exit p0

    goto :goto_2

    .line 659
    :cond_16
    monitor-exit p0

    return v0

    :cond_17
    const/4 v3, -0x6

    const/4 v9, -0x7

    const/16 v10, -0x9

    const/4 v11, -0x5

    const/4 v12, -0x8

    const/4 v13, -0x3

    const/4 v14, -0x2

    if-nez v2, :cond_21

    .line 664
    :try_start_9
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 665
    invoke-direct {v1, v4, v5, v6}, Lcom/vino/car3dwall/Desk;->dockSlotAt(FFF)I

    move-result v2

    if-ltz v2, :cond_18

    .line 667
    iput v2, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 668
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 669
    monitor-exit p0

    return v0

    .line 671
    :cond_18
    :try_start_a
    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showDock:Z

    if-nez v2, :cond_19

    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->fallbackSettings(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 672
    iput v14, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 673
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 674
    monitor-exit p0

    return v0

    .line 676
    :cond_19
    :try_start_b
    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showDock:Z

    if-eqz v2, :cond_1d

    .line 677
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->miniPrev(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 678
    iput v11, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 679
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 680
    monitor-exit p0

    return v0

    .line 682
    :cond_1a
    :try_start_c
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->miniCenter(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 683
    iput v3, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 684
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 685
    monitor-exit p0

    return v0

    .line 687
    :cond_1b
    :try_start_d
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->miniNext(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 688
    iput v9, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 689
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 690
    monitor-exit p0

    return v0

    .line 692
    :cond_1c
    :try_start_e
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->miniCard(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 693
    iput v12, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 694
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 695
    monitor-exit p0

    return v0

    .line 698
    :cond_1d
    :try_start_f
    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showStatus:Z

    if-eqz v2, :cond_1e

    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->topStatusRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 699
    iput v10, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 700
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 701
    monitor-exit p0

    return v0

    .line 703
    :cond_1e
    :try_start_10
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->clockRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-nez v2, :cond_20

    iget-boolean v2, v1, Lcom/vino/car3dwall/Desk;->showWeather:Z

    if-eqz v2, :cond_1f

    .line 704
    invoke-static {v6}, Lcom/vino/car3dwall/HudLayout;->statusRect(F)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    if-eqz v2, :cond_1f

    goto :goto_3

    .line 709
    :cond_1f
    monitor-exit p0

    return v0

    .line 705
    :cond_20
    :goto_3
    :try_start_11
    iput v13, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    const/4 v0, 0x1

    .line 706
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    .line 707
    monitor-exit p0

    return v0

    .line 711
    :cond_21
    :try_start_12
    iget v4, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    if-eq v4, v8, :cond_2e

    const/4 v5, 0x1

    if-ne v2, v5, :cond_2b

    .line 714
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 715
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    if-nez v7, :cond_2a

    if-ltz v4, :cond_22

    .line 718
    invoke-direct {v1, v4}, Lcom/vino/car3dwall/Desk;->activateDockSlot(I)V

    goto :goto_5

    :cond_22
    if-eq v4, v14, :cond_27

    if-eq v4, v13, :cond_27

    if-ne v4, v12, :cond_23

    goto :goto_4

    :cond_23
    if-ne v4, v10, :cond_24

    .line 722
    invoke-direct {v1}, Lcom/vino/car3dwall/Desk;->openDiagnostics()V

    goto :goto_5

    :cond_24
    if-ne v4, v11, :cond_25

    .line 724
    invoke-direct {v1, v8}, Lcom/vino/car3dwall/Desk;->cycleTheme(I)V

    goto :goto_5

    :cond_25
    if-ne v4, v9, :cond_26

    const/4 v0, 0x1

    .line 726
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->cycleTheme(I)V

    goto :goto_5

    :cond_26
    if-ne v4, v3, :cond_28

    .line 728
    invoke-direct {v1}, Lcom/vino/car3dwall/Desk;->toggleDayNight()V

    goto :goto_5

    .line 720
    :cond_27
    :goto_4
    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Desk;->openTab(I)V

    .line 730
    :cond_28
    :goto_5
    iget-object v0, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lcom/vino/car3dwall/Reports;->settings()V

    .line 731
    :cond_29
    iget v0, v1, Lcom/vino/car3dwall/Desk;->revision:I

    const/16 v18, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 733
    :cond_2a
    monitor-exit p0

    goto/16 :goto_2

    :cond_2b
    move/from16 v18, v5

    if-eq v2, v15, :cond_2d

    const/4 v3, 0x5

    if-ne v2, v3, :cond_2c

    goto :goto_6

    .line 740
    :cond_2c
    monitor-exit p0

    return v18

    .line 736
    :cond_2d
    :goto_6
    :try_start_13
    iput v8, v1, Lcom/vino/car3dwall/Desk;->pressedDock:I

    .line 737
    iput-boolean v0, v1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    .line 738
    monitor-exit p0

    return v18

    .line 742
    :cond_2e
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_14
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    throw v0
.end method

.method declared-synchronized updateTime(I)V
    .locals 0

    monitor-enter p0

    and-int/lit8 p1, p1, 0x30

    .line 402
    :try_start_0
    iput p1, p0, Lcom/vino/car3dwall/Desk;->systemNight:I

    .line 403
    invoke-direct {p0}, Lcom/vino/car3dwall/Desk;->updateTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 404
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

    .line 407
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 408
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    iput-object p1, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 412
    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameStatus(Lcom/vino/car3dwall/CarState;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Lcom/vino/car3dwall/CarState;->sameReadings(Lcom/vino/car3dwall/CarState;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 413
    :cond_0
    iget p1, p0, Lcom/vino/car3dwall/Desk;->revision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/vino/car3dwall/Desk;->revision:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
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

    .line 548
    iget-object v0, p0, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    .line 549
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "\u8f66\u51b5\u79bb\u7ebf"

    return-object v0
.end method

.method visibleLeft(IIZ)F
    .locals 1

    .line 438
    invoke-static {p1, p2}, Lcom/vino/car3dwall/HudLayout;->scale(II)F

    move-result v0

    .line 439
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

    .line 542
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "\u964d\u96ea"

    return-object v0

    .line 543
    :cond_0
    iget v0, p0, Lcom/vino/car3dwall/Desk;->theme:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "\u6df1\u79cb \u00b7 \u6674"

    return-object v0

    .line 544
    :cond_1
    const-string v0, "\u6674\u6717"

    return-object v0
.end method
