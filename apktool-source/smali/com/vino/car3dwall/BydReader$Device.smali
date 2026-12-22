.class final Lcom/vino/car3dwall/BydReader$Device;
.super Ljava/lang/Object;
.source "BydReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/BydReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Device"
.end annotation


# static fields
.field static final MISSING:I = -0x80000000


# instance fields
.field private api:Ljava/lang/Object;

.field denied:Z

.field private final methods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-string v0, "android.hardware.bydauto."

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/vino/car3dwall/BydReader$Device;->methods:Ljava/util/Map;

    .line 26
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    .line 27
    const-string v0, "getInstance"

    const-class v1, Landroid/content/Context;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p2, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    .line 29
    :goto_0
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/BydReader$Device;->failure(Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/BydReader$Device;->methods:Ljava/util/Map;

    .line 33
    iput-object p1, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000(Lcom/vino/car3dwall/BydReader$Device;)Ljava/lang/Object;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    return-object p0
.end method

.method private failure(Ljava/lang/Throwable;)V
    .locals 1

    .line 36
    instance-of v0, p1, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    .line 37
    :cond_0
    instance-of v0, p1, Ljava/lang/SecurityException;

    if-nez v0, :cond_2

    instance-of p1, p1, Ljava/lang/IllegalAccessException;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lcom/vino/car3dwall/BydReader$Device;->denied:Z

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    .line 38
    iput-object p1, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    :cond_3
    return-void
.end method


# virtual methods
.method constant(Ljava/lang/String;I)I
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    if-nez v0, :cond_0

    return p2

    .line 43
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return p2
.end method

.method varargs read(Ljava/lang/String;[I)I
    .locals 5

    .line 49
    iget-object v0, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    const/high16 v1, -0x80000000

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 51
    :try_start_0
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader$Device;->methods:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 52
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 53
    iget-object v3, p0, Lcom/vino/car3dwall/BydReader$Device;->methods:Ljava/util/Map;

    array-length v4, p2

    if-nez v4, :cond_1

    invoke-virtual {v2, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    goto :goto_0

    :cond_1
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    :goto_0
    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    :cond_2
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader$Device;->methods:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Method;

    if-nez v2, :cond_3

    return v1

    .line 57
    :cond_3
    array-length v3, p2

    if-nez v3, :cond_4

    iget-object p2, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    invoke-virtual {v2, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lcom/vino/car3dwall/BydReader$Device;->api:Ljava/lang/Object;

    const/4 v4, 0x0

    aget p2, p2, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v2, v3, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 58
    :goto_1
    instance-of v2, p2, Ljava/lang/Number;

    if-eqz v2, :cond_5

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    return v1

    :catch_0
    move-exception p2

    goto :goto_2

    :catch_1
    move-exception p2

    goto :goto_2

    :catch_2
    move-exception p2

    .line 63
    :goto_2
    instance-of v2, p2, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v2, :cond_6

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    .line 64
    :cond_6
    instance-of v2, p2, Ljava/lang/SecurityException;

    if-nez v2, :cond_7

    instance-of p2, p2, Ljava/lang/IllegalAccessException;

    if-eqz p2, :cond_8

    :cond_7
    const/4 p2, 0x1

    .line 65
    iput-boolean p2, p0, Lcom/vino/car3dwall/BydReader$Device;->denied:Z

    .line 66
    iget-object p2, p0, Lcom/vino/car3dwall/BydReader$Device;->methods:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 60
    :catch_3
    iget-object p2, p0, Lcom/vino/car3dwall/BydReader$Device;->methods:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_3
    return v1
.end method
