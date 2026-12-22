.class final enum Lcom/vino/car3dwall/PaintMaterial$Control;
.super Ljava/lang/Enum;
.source "PaintMaterial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/PaintMaterial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Control"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/vino/car3dwall/PaintMaterial$Control;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/vino/car3dwall/PaintMaterial$Control;

.field public static final enum COAT:Lcom/vino/car3dwall/PaintMaterial$Control;

.field public static final enum METAL:Lcom/vino/car3dwall/PaintMaterial$Control;

.field public static final enum ROUGH:Lcom/vino/car3dwall/PaintMaterial$Control;


# instance fields
.field final high:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final low:Ljava/lang/String;

.field final max:I

.field final min:I


# direct methods
.method private static synthetic $values()[Lcom/vino/car3dwall/PaintMaterial$Control;
    .locals 3

    .line 14
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->ROUGH:Lcom/vino/car3dwall/PaintMaterial$Control;

    sget-object v1, Lcom/vino/car3dwall/PaintMaterial$Control;->METAL:Lcom/vino/car3dwall/PaintMaterial$Control;

    sget-object v2, Lcom/vino/car3dwall/PaintMaterial$Control;->COAT:Lcom/vino/car3dwall/PaintMaterial$Control;

    filled-new-array {v0, v1, v2}, [Lcom/vino/car3dwall/PaintMaterial$Control;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 17

    .line 15
    new-instance v8, Lcom/vino/car3dwall/PaintMaterial$Control;

    const/16 v6, 0xe

    const/16 v7, 0x3c

    const-string v1, "ROUGH"

    const/4 v2, 0x0

    const-string v3, "\u7c97\u7cd9\u5ea6"

    const-string v4, "\u5149\u6ed1"

    const-string v5, "\u78e8\u7802"

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/vino/car3dwall/PaintMaterial$Control;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    sput-object v8, Lcom/vino/car3dwall/PaintMaterial$Control;->ROUGH:Lcom/vino/car3dwall/PaintMaterial$Control;

    .line 16
    new-instance v0, Lcom/vino/car3dwall/PaintMaterial$Control;

    const/4 v15, 0x0

    const/16 v16, 0x5a

    const-string v10, "METAL"

    const/4 v11, 0x1

    const-string v12, "\u91d1\u5c5e\u5ea6"

    const-string v13, "\u7d20\u8272"

    const-string v14, "\u91d1\u5c5e"

    move-object v9, v0

    invoke-direct/range {v9 .. v16}, Lcom/vino/car3dwall/PaintMaterial$Control;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->METAL:Lcom/vino/car3dwall/PaintMaterial$Control;

    .line 17
    new-instance v0, Lcom/vino/car3dwall/PaintMaterial$Control;

    const/16 v7, 0xa

    const/16 v8, 0x64

    const-string v2, "COAT"

    const/4 v3, 0x2

    const-string v4, "\u6e05\u6f06\u5f3a\u5ea6"

    const-string v5, "\u5f31"

    const-string v6, "\u5f3a"

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/vino/car3dwall/PaintMaterial$Control;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->COAT:Lcom/vino/car3dwall/PaintMaterial$Control;

    .line 14
    invoke-static {}, Lcom/vino/car3dwall/PaintMaterial$Control;->$values()[Lcom/vino/car3dwall/PaintMaterial$Control;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->$VALUES:[Lcom/vino/car3dwall/PaintMaterial$Control;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 21
    iput-object p3, p0, Lcom/vino/car3dwall/PaintMaterial$Control;->label:Ljava/lang/String;

    iput-object p4, p0, Lcom/vino/car3dwall/PaintMaterial$Control;->low:Ljava/lang/String;

    iput-object p5, p0, Lcom/vino/car3dwall/PaintMaterial$Control;->high:Ljava/lang/String;

    iput p6, p0, Lcom/vino/car3dwall/PaintMaterial$Control;->min:I

    iput p7, p0, Lcom/vino/car3dwall/PaintMaterial$Control;->max:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/vino/car3dwall/PaintMaterial$Control;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 14
    const-class v0, Lcom/vino/car3dwall/PaintMaterial$Control;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/vino/car3dwall/PaintMaterial$Control;

    return-object p0
.end method

.method public static values()[Lcom/vino/car3dwall/PaintMaterial$Control;
    .locals 1

    .line 14
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial$Control;->$VALUES:[Lcom/vino/car3dwall/PaintMaterial$Control;

    invoke-virtual {v0}, [Lcom/vino/car3dwall/PaintMaterial$Control;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/vino/car3dwall/PaintMaterial$Control;

    return-object v0
.end method


# virtual methods
.method clamp(I)I
    .locals 2

    .line 23
    iget v0, p0, Lcom/vino/car3dwall/PaintMaterial$Control;->min:I

    iget v1, p0, Lcom/vino/car3dwall/PaintMaterial$Control;->max:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method
