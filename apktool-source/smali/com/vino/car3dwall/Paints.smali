.class final Lcom/vino/car3dwall/Paints;
.super Ljava/lang/Object;
.source "Paints.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Paints$Finish;,
        Lcom/vino/car3dwall/Paints$Editor;
    }
.end annotation


# static fields
.field static final LEGACY:Lcom/vino/car3dwall/Paints;


# instance fields
.field final colors:[Lcom/vino/car3dwall/Paints$Finish;

.field final defaultIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 35
    new-instance v0, Lcom/vino/car3dwall/Paints;

    const/4 v1, 0x7

    new-array v1, v1, [Lcom/vino/car3dwall/Paints$Finish;

    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    const v3, 0x3f3851ec    # 0.72f

    const/high16 v4, 0x3e800000    # 0.25f

    const-string v5, "\u51b0\u5ddd\u84dd"

    const v6, 0x88a6c4

    invoke-direct {v2, v5, v6, v3, v4}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    const-string v4, "\u96ea\u57df\u767d"

    const v5, 0xf4f5f6

    const v6, 0x3e99999a    # 0.3f

    const v7, 0x3e75c28f    # 0.24f

    invoke-direct {v2, v4, v5, v6, v7}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    const v4, 0x82868b

    const v5, 0x3f47ae14    # 0.78f

    const-string v6, "\u65f6\u5149\u7070"

    invoke-direct {v2, v6, v4, v5, v7}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    const/4 v4, 0x2

    aput-object v2, v1, v4

    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    const v4, 0x3e570a3d    # 0.21f

    const-string v5, "\u7384\u7a7a\u9ed1"

    const v6, 0x303336

    const v7, 0x3f28f5c3    # 0.66f

    invoke-direct {v2, v5, v6, v7, v4}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    const/4 v4, 0x3

    aput-object v2, v1, v4

    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    const-string v4, "\u8d64\u5e1d\u7ea2"

    const v5, 0xb51626

    const v6, 0x3f1eb852    # 0.62f

    const v8, 0x3e6b851f    # 0.23f

    invoke-direct {v2, v4, v5, v6, v8}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    const/4 v4, 0x4

    aput-object v2, v1, v4

    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    const-string v4, "\u6781\u5149\u84dd"

    const v5, 0x164586

    invoke-direct {v2, v4, v5, v7, v8}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    const/4 v4, 0x5

    aput-object v2, v1, v4

    new-instance v2, Lcom/vino/car3dwall/Paints$Finish;

    const v4, 0x3f3d70a4    # 0.74f

    const v5, 0x3e5c28f6    # 0.215f

    const-string v6, "\u5343\u5c71\u7fe0"

    const v7, 0x23564c

    invoke-direct {v2, v6, v7, v4, v5}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    const/4 v4, 0x6

    aput-object v2, v1, v4

    invoke-direct {v0, v1, v3}, Lcom/vino/car3dwall/Paints;-><init>([Lcom/vino/car3dwall/Paints$Finish;I)V

    sput-object v0, Lcom/vino/car3dwall/Paints;->LEGACY:Lcom/vino/car3dwall/Paints;

    return-void
.end method

.method private constructor <init>([Lcom/vino/car3dwall/Paints$Finish;I)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    iput p2, p0, Lcom/vino/car3dwall/Paints;->defaultIndex:I

    return-void
.end method

.method static parse(Ljava/lang/String;)I
    .locals 1

    if-eqz p0, :cond_0

    .line 51
    const-string v0, "#[0-9a-fA-F]{6}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 52
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 51
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid paint"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static read(Lorg/json/JSONObject;)Lcom/vino/car3dwall/Paints;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 55
    const-string v0, "default"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    const-string v1, "colors"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 57
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_6

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x6

    if-gt v1, v2, :cond_6

    .line 59
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v2, v1, [Lcom/vino/car3dwall/Paints$Finish;

    const/4 v3, 0x0

    const/4 v4, -0x1

    move v5, v3

    :goto_0
    if-ge v5, v1, :cond_4

    .line 61
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 62
    const-string v7, "name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 63
    const-string v8, "color"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/vino/car3dwall/Paints;->parse(Ljava/lang/String;)I

    move-result v8

    .line 64
    const-string v9, "metalness"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    double-to-float v9, v9

    const-string v10, "roughness"

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v6, v10

    .line 65
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    const/4 v10, 0x0

    cmpl-float v11, v9, v10

    if-ltz v11, :cond_3

    const/high16 v11, 0x3f800000    # 1.0f

    cmpg-float v12, v9, v11

    if-gtz v12, :cond_3

    cmpl-float v10, v6, v10

    if-ltz v10, :cond_3

    cmpg-float v10, v6, v11

    if-gtz v10, :cond_3

    move v10, v3

    :goto_1
    if-ge v10, v5, :cond_1

    .line 66
    aget-object v11, v2, v10

    iget-object v11, v11, Lcom/vino/car3dwall/Paints$Finish;->name:Ljava/lang/String;

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    aget-object v11, v2, v10

    iget v11, v11, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    if-eq v11, v8, :cond_0

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_0
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Duplicate finish"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 67
    :cond_1
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    move v4, v5

    .line 68
    :cond_2
    new-instance v10, Lcom/vino/car3dwall/Paints$Finish;

    invoke-direct {v10, v7, v8, v9, v6}, Lcom/vino/car3dwall/Paints$Finish;-><init>(Ljava/lang/String;IFF)V

    aput-object v10, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 65
    :cond_3
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Invalid finish"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    if-ltz v4, :cond_5

    .line 71
    new-instance p0, Lcom/vino/car3dwall/Paints;

    invoke-direct {p0, v2, v4}, Lcom/vino/car3dwall/Paints;-><init>([Lcom/vino/car3dwall/Paints$Finish;I)V

    return-object p0

    .line 70
    :cond_5
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Missing default finish"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 57
    :cond_6
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Expected 1\u20136 factory finishes"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method index(I)I
    .locals 3

    const/4 v0, 0x0

    .line 74
    :goto_0
    iget-object v1, p0, Lcom/vino/car3dwall/Paints;->colors:[Lcom/vino/car3dwall/Paints$Finish;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    aget-object v1, v1, v0

    iget v1, v1, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method
