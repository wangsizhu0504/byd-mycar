.class final enum Lcom/vino/car3dwall/RenderSlot$Quality;
.super Ljava/lang/Enum;
.source "RenderSlot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/RenderSlot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Quality"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/vino/car3dwall/RenderSlot$Quality;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/vino/car3dwall/RenderSlot$Quality;

.field public static final enum BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

.field public static final enum FULL:Lcom/vino/car3dwall/RenderSlot$Quality;


# direct methods
.method private static synthetic $values()[Lcom/vino/car3dwall/RenderSlot$Quality;
    .locals 2

    .line 43
    sget-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->FULL:Lcom/vino/car3dwall/RenderSlot$Quality;

    sget-object v1, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    filled-new-array {v0, v1}, [Lcom/vino/car3dwall/RenderSlot$Quality;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 43
    new-instance v0, Lcom/vino/car3dwall/RenderSlot$Quality;

    const-string v1, "FULL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/RenderSlot$Quality;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->FULL:Lcom/vino/car3dwall/RenderSlot$Quality;

    new-instance v0, Lcom/vino/car3dwall/RenderSlot$Quality;

    const-string v1, "BACKGROUND"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/RenderSlot$Quality;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-static {}, Lcom/vino/car3dwall/RenderSlot$Quality;->$values()[Lcom/vino/car3dwall/RenderSlot$Quality;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->$VALUES:[Lcom/vino/car3dwall/RenderSlot$Quality;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 43
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/vino/car3dwall/RenderSlot$Quality;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 43
    const-class v0, Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/vino/car3dwall/RenderSlot$Quality;

    return-object p0
.end method

.method public static values()[Lcom/vino/car3dwall/RenderSlot$Quality;
    .locals 1

    .line 43
    sget-object v0, Lcom/vino/car3dwall/RenderSlot$Quality;->$VALUES:[Lcom/vino/car3dwall/RenderSlot$Quality;

    invoke-virtual {v0}, [Lcom/vino/car3dwall/RenderSlot$Quality;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/vino/car3dwall/RenderSlot$Quality;

    return-object v0
.end method
