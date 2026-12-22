.class final enum Lcom/vino/car3dwall/Reports$Page;
.super Ljava/lang/Enum;
.source "Reports.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/Reports;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Page"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/vino/car3dwall/Reports$Page;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/vino/car3dwall/Reports$Page;

.field public static final enum CHECKING:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum CHECK_FAILED:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum CONFIRM:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum FAILED:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum LATEST:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum NONE:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum OPEN_FAILED:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum PACKING:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum SENT:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum UPDATE:Lcom/vino/car3dwall/Reports$Page;

.field public static final enum UPLOADING:Lcom/vino/car3dwall/Reports$Page;


# direct methods
.method private static synthetic $values()[Lcom/vino/car3dwall/Reports$Page;
    .locals 11

    .line 13
    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    sget-object v1, Lcom/vino/car3dwall/Reports$Page;->PACKING:Lcom/vino/car3dwall/Reports$Page;

    sget-object v2, Lcom/vino/car3dwall/Reports$Page;->CONFIRM:Lcom/vino/car3dwall/Reports$Page;

    sget-object v3, Lcom/vino/car3dwall/Reports$Page;->UPLOADING:Lcom/vino/car3dwall/Reports$Page;

    sget-object v4, Lcom/vino/car3dwall/Reports$Page;->SENT:Lcom/vino/car3dwall/Reports$Page;

    sget-object v5, Lcom/vino/car3dwall/Reports$Page;->FAILED:Lcom/vino/car3dwall/Reports$Page;

    sget-object v6, Lcom/vino/car3dwall/Reports$Page;->CHECKING:Lcom/vino/car3dwall/Reports$Page;

    sget-object v7, Lcom/vino/car3dwall/Reports$Page;->LATEST:Lcom/vino/car3dwall/Reports$Page;

    sget-object v8, Lcom/vino/car3dwall/Reports$Page;->UPDATE:Lcom/vino/car3dwall/Reports$Page;

    sget-object v9, Lcom/vino/car3dwall/Reports$Page;->CHECK_FAILED:Lcom/vino/car3dwall/Reports$Page;

    sget-object v10, Lcom/vino/car3dwall/Reports$Page;->OPEN_FAILED:Lcom/vino/car3dwall/Reports$Page;

    filled-new-array/range {v0 .. v10}, [Lcom/vino/car3dwall/Reports$Page;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 13
    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->NONE:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "PACKING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->PACKING:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "CONFIRM"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->CONFIRM:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "UPLOADING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->UPLOADING:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "SENT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->SENT:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "FAILED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->FAILED:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "CHECKING"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->CHECKING:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "LATEST"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->LATEST:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "UPDATE"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->UPDATE:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "CHECK_FAILED"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->CHECK_FAILED:Lcom/vino/car3dwall/Reports$Page;

    new-instance v0, Lcom/vino/car3dwall/Reports$Page;

    const-string v1, "OPEN_FAILED"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/vino/car3dwall/Reports$Page;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->OPEN_FAILED:Lcom/vino/car3dwall/Reports$Page;

    invoke-static {}, Lcom/vino/car3dwall/Reports$Page;->$values()[Lcom/vino/car3dwall/Reports$Page;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Reports$Page;->$VALUES:[Lcom/vino/car3dwall/Reports$Page;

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

    .line 13
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/vino/car3dwall/Reports$Page;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 13
    const-class v0, Lcom/vino/car3dwall/Reports$Page;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/vino/car3dwall/Reports$Page;

    return-object p0
.end method

.method public static values()[Lcom/vino/car3dwall/Reports$Page;
    .locals 1

    .line 13
    sget-object v0, Lcom/vino/car3dwall/Reports$Page;->$VALUES:[Lcom/vino/car3dwall/Reports$Page;

    invoke-virtual {v0}, [Lcom/vino/car3dwall/Reports$Page;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/vino/car3dwall/Reports$Page;

    return-object v0
.end method
