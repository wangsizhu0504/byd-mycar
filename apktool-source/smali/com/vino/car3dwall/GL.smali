.class final Lcom/vino/car3dwall/GL;
.super Ljava/lang/Object;
.source "GL.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/GL$Program;
    }
.end annotation


# static fields
.field private static boundProgram:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetboundProgram()I
    .locals 1

    sget v0, Lcom/vino/car3dwall/GL;->boundProgram:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputboundProgram(I)V
    .locals 0

    sput p0, Lcom/vino/car3dwall/GL;->boundProgram:I

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bitmap(Landroid/graphics/Bitmap;ZZ)I
    .locals 11

    .line 118
    invoke-static {p1}, Lcom/vino/car3dwall/GL;->texture(Z)I

    move-result v0

    const/16 v1, 0xde1

    if-eqz p2, :cond_0

    .line 120
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 121
    invoke-virtual {p0, v10}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 122
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p2

    check-cast p2, Ljava/nio/ByteBuffer;

    .line 123
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    const/16 v2, 0xde1

    const/4 v3, 0x0

    const v4, 0x8c43

    const/4 v7, 0x0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 125
    invoke-static {v1, p2, p0, p2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    :goto_0
    if-eqz p1, :cond_1

    .line 128
    invoke-static {v1}, Landroid/opengl/GLES30;->glGenerateMipmap(I)V

    .line 130
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return v0
.end method

.method static buffer(ILjava/nio/ByteBuffer;)I
    .locals 4

    const/4 v0, 0x1

    .line 141
    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 142
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenBuffers(I[II)V

    .line 143
    aget v0, v1, v2

    invoke-static {p0, v0}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 144
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const v3, 0x88e4

    invoke-static {p0, v0, p1, v3}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    .line 145
    aget p0, v1, v2

    return p0
.end method

.method static data(IIIIILjava/nio/ByteBuffer;)I
    .locals 10

    const/4 v0, 0x0

    .line 135
    invoke-static {v0}, Lcom/vino/car3dwall/GL;->texture(Z)I

    move-result v0

    const/4 v2, 0x0

    const/4 v6, 0x0

    const/16 v1, 0xde1

    move v3, p0

    move v7, p1

    move v8, p2

    move v4, p3

    move v5, p4

    move-object v9, p5

    .line 136
    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    return v0
.end method

.method static texture(Z)I
    .locals 7

    const/4 v0, 0x1

    .line 107
    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 108
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    .line 109
    aget v0, v1, v2

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v0, 0x2601

    if-eqz p0, :cond_0

    const/16 v4, 0x2703

    goto :goto_0

    :cond_0
    move v4, v0

    :goto_0
    const/16 v5, 0x2801

    .line 110
    invoke-static {v3, v5, v4}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v4, 0x2800

    .line 111
    invoke-static {v3, v4, v0}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v0, 0x2901

    const v4, 0x812f

    if-eqz p0, :cond_1

    move v5, v0

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    const/16 v6, 0x2802

    .line 112
    invoke-static {v3, v6, v5}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v4

    :goto_2
    const/16 p0, 0x2803

    .line 113
    invoke-static {v3, p0, v0}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 114
    aget p0, v1, v2

    return p0
.end method

.method static unbind()V
    .locals 1

    .line 26
    sget v0, Lcom/vino/car3dwall/GL;->boundProgram:I

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 27
    invoke-static {v0}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 28
    sput v0, Lcom/vino/car3dwall/GL;->boundProgram:I

    :cond_0
    return-void
.end method
