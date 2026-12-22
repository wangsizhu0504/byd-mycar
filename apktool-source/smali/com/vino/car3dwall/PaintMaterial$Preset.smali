.class final enum Lcom/vino/car3dwall/PaintMaterial$Preset;
.super Ljava/lang/Enum;
.source "PaintMaterial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/PaintMaterial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Preset"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/vino/car3dwall/PaintMaterial$Preset;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/vino/car3dwall/PaintMaterial$Preset;

.field public static final enum GLOSS:Lcom/vino/car3dwall/PaintMaterial$Preset;

.field public static final enum MATTE:Lcom/vino/car3dwall/PaintMaterial$Preset;

.field public static final enum STANDARD:Lcom/vino/car3dwall/PaintMaterial$Preset;


# instance fields
.field final coat:I

.field final name:Ljava/lang/String;

.field final rough:I


# direct methods
.method private static synthetic $values()[Lcom/vino/car3dwall/PaintMaterial$Preset;
    .locals 3

    .line 8
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial$Preset;->GLOSS:Lcom/vino/car3dwall/PaintMaterial$Preset;

    sget-object v1, Lcom/vino/car3dwall/PaintMaterial$Preset;->STANDARD:Lcom/vino/car3dwall/PaintMaterial$Preset;

    sget-object v2, Lcom/vino/car3dwall/PaintMaterial$Preset;->MATTE:Lcom/vino/car3dwall/PaintMaterial$Preset;

    filled-new-array {v0, v1, v2}, [Lcom/vino/car3dwall/PaintMaterial$Preset;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 9
    new-instance v6, Lcom/vino/car3dwall/PaintMaterial$Preset;

    const/16 v4, 0x10

    const/16 v5, 0x60

    const-string v1, "GLOSS"

    const/4 v2, 0x0

    const-string v3, "\u9ad8\u5149"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/PaintMaterial$Preset;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v6, Lcom/vino/car3dwall/PaintMaterial$Preset;->GLOSS:Lcom/vino/car3dwall/PaintMaterial$Preset;

    new-instance v0, Lcom/vino/car3dwall/PaintMaterial$Preset;

    const/16 v11, 0x26

    const/16 v12, 0x32

    const-string v8, "STANDARD"

    const/4 v9, 0x1

    const-string v10, "\u6807\u51c6"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/vino/car3dwall/PaintMaterial$Preset;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial$Preset;->STANDARD:Lcom/vino/car3dwall/PaintMaterial$Preset;

    new-instance v0, Lcom/vino/car3dwall/PaintMaterial$Preset;

    const/16 v5, 0x37

    const/16 v6, 0x10

    const-string v2, "MATTE"

    const/4 v3, 0x2

    const-string v4, "\u54d1\u5149"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/vino/car3dwall/PaintMaterial$Preset;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial$Preset;->MATTE:Lcom/vino/car3dwall/PaintMaterial$Preset;

    .line 8
    invoke-static {}, Lcom/vino/car3dwall/PaintMaterial$Preset;->$values()[Lcom/vino/car3dwall/PaintMaterial$Preset;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/PaintMaterial$Preset;->$VALUES:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0
        }
        names = {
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
            "II)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/vino/car3dwall/PaintMaterial$Preset;->name:Ljava/lang/String;

    iput p4, p0, Lcom/vino/car3dwall/PaintMaterial$Preset;->rough:I

    iput p5, p0, Lcom/vino/car3dwall/PaintMaterial$Preset;->coat:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/vino/car3dwall/PaintMaterial$Preset;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 8
    const-class v0, Lcom/vino/car3dwall/PaintMaterial$Preset;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/vino/car3dwall/PaintMaterial$Preset;

    return-object p0
.end method

.method public static values()[Lcom/vino/car3dwall/PaintMaterial$Preset;
    .locals 1

    .line 8
    sget-object v0, Lcom/vino/car3dwall/PaintMaterial$Preset;->$VALUES:[Lcom/vino/car3dwall/PaintMaterial$Preset;

    invoke-virtual {v0}, [Lcom/vino/car3dwall/PaintMaterial$Preset;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/vino/car3dwall/PaintMaterial$Preset;

    return-object v0
.end method
