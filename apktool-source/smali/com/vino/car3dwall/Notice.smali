.class final Lcom/vino/car3dwall/Notice;
.super Ljava/lang/Object;
.source "Notice.java"


# instance fields
.field final body:Ljava/lang/String;

.field final forced:Z

.field final id:Ljava/lang/String;

.field final image:Ljava/lang/String;

.field final imageLink:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final level:Ljava/lang/String;

.field final link:Ljava/lang/String;

.field final once:Z

.field final title:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lorg/json/JSONObject;)V
    .locals 6

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Notice;->id:Ljava/lang/String;

    .line 13
    const-string v0, "title"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Notice;->title:Ljava/lang/String;

    .line 14
    const-string v0, "body"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Notice;->body:Ljava/lang/String;

    .line 15
    const-string v0, "level"

    const-string v2, "info"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Notice;->level:Ljava/lang/String;

    .line 16
    const-string v3, "force"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/vino/car3dwall/Notice;->forced:Z

    .line 17
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "show_once"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/vino/car3dwall/Notice;->once:Z

    .line 18
    const-string v0, "image_url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Notice;->https(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Notice;->image:Ljava/lang/String;

    .line 19
    const-string v0, "link_url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Notice;->https(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vino/car3dwall/Notice;->link:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v3, :cond_1

    move-object v4, v2

    goto :goto_1

    .line 20
    :cond_1
    const-string v4, "image_link_url"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/vino/car3dwall/Notice;->https(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_1
    iput-object v4, p0, Lcom/vino/car3dwall/Notice;->imageLink:Ljava/lang/String;

    .line 21
    const-string v4, "link_text"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_2
    if-nez v0, :cond_3

    goto :goto_3

    .line 22
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    move-object v2, v1

    goto :goto_3

    :cond_4
    if-eqz v3, :cond_5

    const-string v2, "\u524d\u5f80\u66f4\u65b0"

    :cond_5
    :goto_3
    iput-object v2, p0, Lcom/vino/car3dwall/Notice;->label:Ljava/lang/String;

    return-void
.end method

.method private static https(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 34
    :try_start_0
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    .line 35
    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    return-object p0

    :catch_0
    return-object v0
.end method

.method static parse(Lorg/json/JSONObject;)Lcom/vino/car3dwall/Notice;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 26
    :cond_0
    new-instance v1, Lcom/vino/car3dwall/Notice;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/Notice;-><init>(Lorg/json/JSONObject;)V

    .line 27
    iget-object p0, v1, Lcom/vino/car3dwall/Notice;->id:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    iget-boolean p0, v1, Lcom/vino/car3dwall/Notice;->forced:Z

    if-eqz p0, :cond_1

    iget-object v2, v1, Lcom/vino/car3dwall/Notice;->link:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    if-nez p0, :cond_2

    .line 28
    iget-object p0, v1, Lcom/vino/car3dwall/Notice;->level:Ljava/lang/String;

    const-string v2, "info"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    iget-object p0, v1, Lcom/vino/car3dwall/Notice;->level:Ljava/lang/String;

    const-string v2, "important"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    return-object v1

    :cond_3
    :goto_0
    return-object v0
.end method


# virtual methods
.method shouldShow(Ljava/util/Set;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 31
    iget-boolean v0, p0, Lcom/vino/car3dwall/Notice;->once:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Notice;->id:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
