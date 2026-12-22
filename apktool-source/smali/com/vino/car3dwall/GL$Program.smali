.class final Lcom/vino/car3dwall/GL$Program;
.super Ljava/lang/Object;
.source "GL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/GL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Program"
.end annotation


# instance fields
.field private final id:I

.field private final uniforms:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/GL$Program;->uniforms:Ljava/util/HashMap;

    .line 37
    invoke-static {}, Landroid/opengl/GLES30;->glCreateProgram()I

    move-result v0

    .line 38
    iput v0, p0, Lcom/vino/car3dwall/GL$Program;->id:I

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".vert"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x8b31

    invoke-static {v2, v1, p2}, Lcom/vino/car3dwall/GL$Program;->compile(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".frag"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/vino/car3dwall/Assets;->text(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const v1, 0x8b30

    invoke-static {v1, p1, p3}, Lcom/vino/car3dwall/GL$Program;->compile(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 41
    invoke-static {v0, p2}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 42
    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 43
    invoke-static {v0}, Landroid/opengl/GLES30;->glLinkProgram(I)V

    .line 44
    invoke-static {p2}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    .line 45
    invoke-static {p1}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    const/4 p1, 0x1

    .line 46
    new-array p1, p1, [I

    const p2, 0x8b82

    const/4 v1, 0x0

    .line 47
    invoke-static {v0, p2, p1, v1}, Landroid/opengl/GLES30;->glGetProgramiv(II[II)V

    .line 48
    aget p1, p1, v1

    if-eqz p1, :cond_0

    return-void

    .line 51
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {v0}, Landroid/opengl/GLES30;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static compile(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 55
    invoke-static {p0}, Landroid/opengl/GLES30;->glCreateShader(I)I

    move-result p0

    .line 56
    invoke-static {p0, p1}, Landroid/opengl/GLES30;->glShaderSource(ILjava/lang/String;)V

    .line 57
    invoke-static {p0}, Landroid/opengl/GLES30;->glCompileShader(I)V

    const/4 p1, 0x1

    .line 58
    new-array p1, p1, [I

    const v0, 0x8b81

    const/4 v1, 0x0

    .line 59
    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES30;->glGetShaderiv(II[II)V

    .line 60
    aget p1, p1, v1

    if-eqz p1, :cond_0

    return p0

    .line 63
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Landroid/opengl/GLES30;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method close()V
    .locals 2

    .line 74
    iget v0, p0, Lcom/vino/car3dwall/GL$Program;->id:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glDeleteProgram(I)V

    .line 75
    invoke-static {}, Lcom/vino/car3dwall/GL;->-$$Nest$sfgetboundProgram()I

    move-result v0

    iget v1, p0, Lcom/vino/car3dwall/GL$Program;->id:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 76
    invoke-static {v0}, Lcom/vino/car3dwall/GL;->-$$Nest$sfputboundProgram(I)V

    :cond_0
    return-void
.end method

.method integer(Ljava/lang/String;I)V
    .locals 0

    .line 94
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glUniform1i(II)V

    return-void
.end method

.method matrix(Ljava/lang/String;[F)V
    .locals 2

    .line 102
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, p2, v1}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    return-void
.end method

.method scalar(Ljava/lang/String;F)V
    .locals 0

    .line 90
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    return-void
.end method

.method u(Ljava/lang/String;)I
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/vino/car3dwall/GL$Program;->uniforms:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 83
    iget v0, p0, Lcom/vino/car3dwall/GL$Program;->id:I

    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 84
    iget-object v1, p0, Lcom/vino/car3dwall/GL$Program;->uniforms:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method use()V
    .locals 2

    .line 67
    invoke-static {}, Lcom/vino/car3dwall/GL;->-$$Nest$sfgetboundProgram()I

    move-result v0

    iget v1, p0, Lcom/vino/car3dwall/GL$Program;->id:I

    if-eq v0, v1, :cond_0

    .line 68
    invoke-static {v1}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 69
    iget v0, p0, Lcom/vino/car3dwall/GL$Program;->id:I

    invoke-static {v0}, Lcom/vino/car3dwall/GL;->-$$Nest$sfputboundProgram(I)V

    :cond_0
    return-void
.end method

.method vec3(Ljava/lang/String;[F)V
    .locals 2

    .line 98
    invoke-virtual {p0, p1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, v0, p2, v1}, Landroid/opengl/GLES30;->glUniform3fv(II[FI)V

    return-void
.end method
