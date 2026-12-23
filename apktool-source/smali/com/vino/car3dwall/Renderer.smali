.class final Lcom/vino/car3dwall/Renderer;
.super Ljava/lang/Object;
.source "Renderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Renderer$GpuAllocationException;
    }
.end annotation


# static fields
.field private static final ANISOTROPY:I = 0x84fe

.field private static final BEAM_BOX:[B

.field private static final HAN_REAR_LIGHTS:[[F

.field private static final MAX_ANISOTROPY:I = 0x84ff

.field private static final MESH_HAN_HIGH_BRAKE:I = 0x1

.field private static final MESH_HAN_REAR_GLASS_DEPTH:I = 0x2

.field private static final MESH_NORMAL:I


# instance fields
.field private final assets:Landroid/content/res/AssetManager;

.field private backdrop:I

.field private beam:Lcom/vino/car3dwall/GL$Program;

.field private beamVao:I

.field private beamVbo:I

.field private body:Lcom/vino/car3dwall/BodyMotion;

.field final budget:Lcom/vino/car3dwall/MotionQuality;

.field private buffer:I

.field private cached:Z

.field private cover:F

.field private final desk:Lcom/vino/car3dwall/Desk;

.field private environment:I

.field private finish:Lcom/vino/car3dwall/Paints$Finish;

.field private frameH:I

.field private frameW:I

.field private frostUs:J

.field private glass:Lcom/vino/car3dwall/GL$Program;

.field private glow:Lcom/vino/car3dwall/GL$Program;

.field private haloCount:I

.field private haloVao:I

.field private haloVbo:I

.field private hanDmiRearLampTest:Z

.field private height:I

.field private hud:Lcom/vino/car3dwall/Hud;

.field private lastCompact:Z

.field private maps:[I

.field private final model:[F

.field private final mvp:[F

.field private night:Z

.field private number:Ljava/lang/String;

.field private final orbit:Lcom/vino/car3dwall/Orbit;

.field private paint:Lcom/vino/car3dwall/GL$Program;

.field private final pigment:[F

.field private plate:Lcom/vino/car3dwall/GL$Program;

.field private plateMap:I

.field private profile:Lcom/vino/car3dwall/VehicleProfile;

.field private resolve:Lcom/vino/car3dwall/GL$Program;

.field private sceneUs:J

.field private shade:I

.field private shadow:Lcom/vino/car3dwall/GL$Program;

.field private final sky:Lcom/vino/car3dwall/GL$Program;

.field private final snow:Lcom/vino/car3dwall/SnowBudget;

.field private source:Lcom/vino/car3dwall/VehicleSource;

.field private final target:[I

.field private targetCover:I

.field private theme:I

.field private vaos:[I

.field private weather:Lcom/vino/car3dwall/Weather;

.field private width:I

.field private writtenH:I

.field private writtenW:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x24

    .line 22
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/vino/car3dwall/Renderer;->BEAM_BOX:[B

    const/4 v0, 0x6

    .line 50
    new-array v1, v0, [F

    fill-array-data v1, :array_1

    new-array v2, v0, [F

    fill-array-data v2, :array_2

    new-array v3, v0, [F

    fill-array-data v3, :array_3

    new-array v4, v0, [F

    fill-array-data v4, :array_4

    new-array v0, v0, [F

    fill-array-data v0, :array_5

    filled-new-array {v1, v2, v3, v4, v0}, [[F

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Renderer;->HAN_REAR_LIGHTS:[[F

    return-void

    :array_0
    .array-data 1
        0x0t
        0x2t
        0x3t
        0x0t
        0x3t
        0x1t
        0x4t
        0x5t
        0x7t
        0x4t
        0x7t
        0x6t
        0x0t
        0x4t
        0x6t
        0x0t
        0x6t
        0x2t
        0x1t
        0x3t
        0x7t
        0x1t
        0x7t
        0x5t
        0x0t
        0x1t
        0x5t
        0x0t
        0x5t
        0x4t
        0x2t
        0x6t
        0x7t
        0x2t
        0x7t
        0x3t
    .end array-data

    :array_1
    .array-data 4
        -0x3fec7ae1    # -2.305f
        0x3f71eb85    # 0.945f
        0x3f256042    # 0.646f
        0x3e051eb8    # 0.13f
        0x40400000    # 3.0f
        0x0
    .end array-data

    :array_2
    .array-data 4
        -0x3ff34396    # -2.199f
        0x3f6dd2f2    # 0.929f
        0x3f439581    # 0.764f
        0x3df5c28f    # 0.12f
        0x40400000    # 3.0f
        0x0
    .end array-data

    :array_3
    .array-data 4
        -0x3fe8d4fe    # -2.362f
        0x3f73f7cf    # 0.953f
        0x3f039581    # 0.514f
        0x3e0f5c29    # 0.14f
        0x40400000    # 3.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        -0x3fede354    # -2.283f
        0x3f74fdf4    # 0.957f
        0x3f39999a    # 0.725f
        0x3e3851ec    # 0.18f
        0x40800000    # 4.0f
        0x0
    .end array-data

    :array_5
    .array-data 4
        -0x3fe5a1cb    # -2.412f
        0x3f79999a    # 0.975f
        0x3ee147ae    # 0.44f
        0x3e3851ec    # 0.18f
        0x40800000    # 4.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/Orbit;Lcom/vino/car3dwall/Desk;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/vino/car3dwall/SnowBudget;

    invoke-direct {v0}, Lcom/vino/car3dwall/SnowBudget;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    const/4 v0, 0x4

    .line 30
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/vino/car3dwall/Renderer;->pigment:[F

    const/16 v0, 0x10

    .line 33
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->model:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/vino/car3dwall/Renderer;->mvp:[F

    const/4 v0, 0x3

    .line 34
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    .line 37
    new-instance v0, Lcom/vino/car3dwall/MotionQuality;

    invoke-direct {v0}, Lcom/vino/car3dwall/MotionQuality;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    .line 59
    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    .line 60
    iput-object p2, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    .line 61
    iput-object p3, p0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    .line 62
    monitor-enter p3

    :try_start_0
    iget-boolean p2, p3, Lcom/vino/car3dwall/Desk;->night:Z

    iput-boolean p2, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    iget p2, p3, Lcom/vino/car3dwall/Desk;->theme:I

    iput p2, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    new-instance p2, Lcom/vino/car3dwall/Hud;

    invoke-direct {p2, p1, p3}, Lcom/vino/car3dwall/Hud;-><init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/Desk;)V

    iput-object p2, p0, Lcom/vino/car3dwall/Renderer;->hud:Lcom/vino/car3dwall/Hud;

    .line 64
    new-instance p2, Lcom/vino/car3dwall/GL$Program;

    const-string p3, "screen"

    const-string v0, "scene"

    invoke-direct {p2, p1, p3, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/vino/car3dwall/Renderer;->sky:Lcom/vino/car3dwall/GL$Program;

    .line 65
    iget p2, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    iget-boolean p3, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    invoke-static {p2, p3}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p1, p2, p2}, Lcom/vino/car3dwall/GL;->bitmap(Landroid/graphics/Bitmap;ZZ)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Renderer;->backdrop:I

    const/16 p1, 0x2802

    const/16 p2, 0x2901

    const/16 p3, 0xde1

    .line 66
    invoke-static {p3, p1, p2}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    return-void

    :catchall_0
    move-exception p1

    .line 62
    :try_start_1
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private allocateFrame()V
    .locals 13

    .line 282
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    const/16 v2, 0xde1

    invoke-static {v2, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 283
    iget v6, p0, Lcom/vino/car3dwall/Renderer;->frameW:I

    iget v7, p0, Lcom/vino/car3dwall/Renderer;->frameH:I

    const/16 v10, 0x1401

    const/4 v11, 0x0

    const/16 v3, 0xde1

    const/4 v4, 0x0

    const v5, 0x8058

    const/4 v8, 0x0

    const/16 v9, 0x1908

    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 284
    const-string v0, "scene color"

    invoke-static {v0}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    .line 285
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-static {v2, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 286
    iget v7, p0, Lcom/vino/car3dwall/Renderer;->frameW:I

    iget v8, p0, Lcom/vino/car3dwall/Renderer;->frameH:I

    const/16 v11, 0x1405

    const/4 v12, 0x0

    const/16 v4, 0xde1

    const/4 v5, 0x0

    const v6, 0x81a6

    const/4 v9, 0x0

    const/16 v10, 0x1902

    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 287
    const-string v0, "scene depth"

    invoke-static {v0}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    .line 288
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    const/4 v4, 0x0

    aget v0, v0, v4

    const v5, 0x8d40

    invoke-static {v5, v0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 289
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    aget v0, v0, v1

    const v1, 0x8ce0

    invoke-static {v5, v1, v2, v0, v4}, Landroid/opengl/GLES30;->glFramebufferTexture2D(IIIII)V

    .line 290
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    aget v0, v0, v3

    const v1, 0x8d00

    invoke-static {v5, v1, v2, v0, v4}, Landroid/opengl/GLES30;->glFramebufferTexture2D(IIIII)V

    .line 291
    invoke-static {v5}, Landroid/opengl/GLES30;->glCheckFramebufferStatus(I)I

    move-result v0

    .line 292
    invoke-static {v5, v4}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    const v1, 0x8cd5

    if-ne v0, v1, :cond_0

    return-void

    .line 293
    :cond_0
    new-instance v1, Lcom/vino/car3dwall/Renderer$GpuAllocationException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "scene framebuffer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/vino/car3dwall/Renderer$GpuAllocationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private balancedSnow()Z
    .locals 2

    .line 302
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    iget-boolean v0, v0, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static checkUpload(Ljava/lang/String;)V
    .locals 3

    .line 102
    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v0

    const/16 v1, 0x505

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    return-void

    .line 104
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " GL "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 103
    :cond_1
    new-instance v0, Lcom/vino/car3dwall/Renderer$GpuAllocationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " GL_OUT_OF_MEMORY"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/vino/car3dwall/Renderer$GpuAllocationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private drawMeshes(ZZZ)V
    .locals 1

    const/4 v0, 0x0

    .line 391
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/vino/car3dwall/Renderer;->drawMeshes(ZZZI)V

    return-void
.end method

.method private drawMeshes(ZZZI)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    if-eqz v2, :cond_0

    .line 395
    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->glass:Lcom/vino/car3dwall/GL$Program;

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    .line 396
    :goto_0
    invoke-virtual {v4}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 397
    iget-object v5, v0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v5, v5, Lcom/vino/car3dwall/Orbit;->vp:[F

    const-string v6, "vp"

    invoke-virtual {v4, v6, v5}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    .line 398
    iget-object v5, v0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v5, v5, Lcom/vino/car3dwall/Orbit;->eye:[F

    const-string v6, "camera"

    invoke-virtual {v4, v6, v5}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    .line 399
    iget-object v5, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v5, v5, Lcom/vino/car3dwall/BodyMotion;->identity:[F

    const-string v6, "part"

    invoke-virtual {v4, v6, v5}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    const/high16 v5, 0x40400000    # 3.0f

    .line 400
    const-string v7, "cut"

    if-eqz v2, :cond_1

    invoke-virtual {v4, v7, v5}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    const-string v8, "cover"

    iget v9, v0, Lcom/vino/car3dwall/Renderer;->cover:F

    invoke-virtual {v4, v8, v9}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    :cond_1
    const/4 v9, 0x1

    if-eq v3, v9, :cond_3

    if-eqz v1, :cond_2

    if-eqz v2, :cond_3

    :cond_2
    move v10, v9

    goto :goto_1

    :cond_3
    const/4 v10, 0x0

    .line 401
    :goto_1
    invoke-static {v10}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    const/4 v10, 0x0

    .line 402
    :goto_2
    iget-object v11, v0, Lcom/vino/car3dwall/Renderer;->vaos:[I

    array-length v11, v11

    if-ge v10, v11, :cond_18

    .line 403
    iget-object v11, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v11, v11, Lcom/vino/car3dwall/VehicleProfile;->meshes:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;

    .line 404
    iget-boolean v12, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->blend:Z

    if-ne v12, v1, :cond_16

    iget-boolean v12, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->glass:Z

    if-eq v12, v2, :cond_4

    goto/16 :goto_b

    :cond_4
    if-ne v3, v9, :cond_5

    .line 405
    const-string v12, "highBrake"

    iget-object v13, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->emitRole:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_5

    goto/16 :goto_b

    :cond_5
    const/4 v12, 0x2

    if-eqz v2, :cond_6

    .line 406
    iget v13, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->frostRole:I

    if-ne v13, v12, :cond_6

    const-string v13, "Body_Windshield_Rear"

    iget-object v14, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    move v13, v9

    goto :goto_3

    :cond_6
    const/4 v13, 0x0

    :goto_3
    if-ne v3, v12, :cond_7

    if-nez v13, :cond_7

    goto/16 :goto_b

    :cond_7
    if-eqz v2, :cond_8

    if-nez v3, :cond_8

    .line 408
    iget-boolean v14, v0, Lcom/vino/car3dwall/Renderer;->hanDmiRearLampTest:Z

    if-eqz v14, :cond_8

    iget-object v14, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v14, v14, Lcom/vino/car3dwall/BodyMotion;->brakeLit:Z

    if-eqz v14, :cond_8

    xor-int/lit8 v13, v13, 0x1

    invoke-static {v13}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    :cond_8
    if-eqz p1, :cond_9

    .line 409
    iget v13, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->compact:I

    goto :goto_4

    :cond_9
    iget v13, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->count:I

    :goto_4
    if-nez v13, :cond_a

    goto/16 :goto_b

    .line 411
    :cond_a
    iget v14, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->first:I

    const/16 v15, 0x1405

    if-eqz p1, :cond_c

    .line 412
    iget v9, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->compact:I

    iget v12, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->count:I

    if-eq v9, v12, :cond_c

    iget v9, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->count:I

    iget v12, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->type:I

    if-ne v12, v15, :cond_b

    const/4 v12, 0x4

    goto :goto_5

    :cond_b
    const/4 v12, 0x2

    :goto_5
    mul-int/2addr v9, v12

    add-int/2addr v14, v9

    .line 413
    :cond_c
    iget-boolean v9, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->twoSided:Z

    const/16 v12, 0xb44

    if-eqz v9, :cond_d

    invoke-static {v12}, Landroid/opengl/GLES30;->glDisable(I)V

    goto :goto_6

    :cond_d
    invoke-static {v12}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 414
    :goto_6
    iget-object v9, v0, Lcom/vino/car3dwall/Renderer;->vaos:[I

    aget v9, v9, v10

    invoke-static {v9}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 415
    const-string v9, "offset"

    iget-object v12, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->offset:[F

    invoke-virtual {v4, v9, v12}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    if-eqz v2, :cond_e

    .line 416
    const-string v9, "frostRole"

    iget v12, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->frostRole:I

    invoke-virtual {v4, v9, v12}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    goto :goto_7

    .line 417
    :cond_e
    invoke-direct {v0, v11}, Lcom/vino/car3dwall/Renderer;->material(Lcom/vino/car3dwall/VehicleProfile$Mesh;)V

    .line 418
    :goto_7
    iget-object v9, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v9, v9, Lcom/vino/car3dwall/BodyMotion;->sections:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    .line 419
    iget-object v12, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v12, v12, Lcom/vino/car3dwall/BodyMotion;->exposed:Z

    if-eqz v12, :cond_15

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_f

    goto/16 :goto_a

    .line 421
    :cond_f
    iget v12, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->type:I

    if-ne v12, v15, :cond_10

    const/4 v12, 0x4

    goto :goto_8

    :cond_10
    const/4 v12, 0x2

    .line 422
    :goto_8
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v15, 0x0

    :goto_9
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_14

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Lcom/vino/car3dwall/BodyMotion$Slice;

    .line 423
    iget v8, v5, Lcom/vino/car3dwall/BodyMotion$Slice;->first:I

    if-le v8, v15, :cond_11

    iget v8, v5, Lcom/vino/car3dwall/BodyMotion$Slice;->first:I

    sub-int/2addr v8, v15

    iget v1, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->type:I

    mul-int/2addr v15, v12

    add-int/2addr v15, v14

    const/4 v3, 0x4

    invoke-static {v3, v8, v1, v15}, Landroid/opengl/GLES30;->glDrawElements(IIII)V

    .line 424
    :cond_11
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v1, v1, Lcom/vino/car3dwall/BodyMotion;->transforms:[[F

    iget v3, v5, Lcom/vino/car3dwall/BodyMotion$Slice;->part:I

    aget-object v1, v1, v3

    invoke-virtual {v4, v6, v1}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    if-eqz v2, :cond_12

    .line 425
    iget v1, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowIndex:I

    if-ltz v1, :cond_12

    .line 426
    iget v1, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowTop:F

    iget v3, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowBottom:F

    iget v8, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowTop:F

    sub-float/2addr v3, v8

    iget-object v8, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v8, v8, Lcom/vino/car3dwall/BodyMotion;->value:[F

    iget v15, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->windowIndex:I

    const/16 v16, 0x4

    add-int/lit8 v15, v15, 0x4

    aget v8, v8, v15

    mul-float/2addr v3, v8

    add-float/2addr v1, v3

    invoke-virtual {v4, v7, v1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 428
    :cond_12
    iget v1, v5, Lcom/vino/car3dwall/BodyMotion$Slice;->count:I

    iget v3, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->type:I

    iget v8, v5, Lcom/vino/car3dwall/BodyMotion$Slice;->first:I

    mul-int/2addr v8, v12

    add-int/2addr v8, v14

    const/4 v15, 0x4

    invoke-static {v15, v1, v3, v8}, Landroid/opengl/GLES30;->glDrawElements(IIII)V

    .line 429
    iget v1, v5, Lcom/vino/car3dwall/BodyMotion$Slice;->first:I

    iget v3, v5, Lcom/vino/car3dwall/BodyMotion$Slice;->count:I

    add-int v15, v1, v3

    .line 430
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v1, v1, Lcom/vino/car3dwall/BodyMotion;->identity:[F

    invoke-virtual {v4, v6, v1}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    const/high16 v1, 0x40400000    # 3.0f

    if-eqz v2, :cond_13

    .line 431
    invoke-virtual {v4, v7, v1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    :cond_13
    move/from16 v3, p4

    move v5, v1

    move/from16 v1, p2

    goto :goto_9

    :cond_14
    move v1, v5

    if-ge v15, v13, :cond_17

    sub-int/2addr v13, v15

    .line 433
    iget v3, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->type:I

    mul-int/2addr v12, v15

    add-int/2addr v14, v12

    const/4 v5, 0x4

    invoke-static {v5, v13, v3, v14}, Landroid/opengl/GLES30;->glDrawElements(IIII)V

    goto :goto_c

    :cond_15
    :goto_a
    move v1, v5

    const/4 v5, 0x4

    .line 419
    iget v3, v11, Lcom/vino/car3dwall/VehicleProfile$Mesh;->type:I

    invoke-static {v5, v13, v3, v14}, Landroid/opengl/GLES30;->glDrawElements(IIII)V

    goto :goto_c

    :cond_16
    :goto_b
    move v1, v5

    :cond_17
    :goto_c
    add-int/lit8 v10, v10, 0x1

    move/from16 v3, p4

    move v5, v1

    const/4 v9, 0x1

    move/from16 v1, p2

    goto/16 :goto_2

    :cond_18
    return-void
.end method

.method private drawScene(Z)V
    .locals 11

    .line 578
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->balancedSnow()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    goto :goto_0

    :cond_0
    move-wide v3, v1

    .line 579
    :goto_0
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->targetCover:I

    int-to-float v0, v0

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v0, v5

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->cover:F

    .line 580
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->allocateFrame()V

    .line 581
    :cond_1
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    invoke-virtual {v0}, Lcom/vino/car3dwall/MotionQuality;->width()I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    .line 582
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    invoke-virtual {v0}, Lcom/vino/car3dwall/MotionQuality;->height()I

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->writtenH:I

    .line 583
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    const/4 v5, 0x0

    aget v0, v0, v5

    const v6, 0x8d40

    invoke-static {v6, v0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 584
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    iget v7, p0, Lcom/vino/car3dwall/Renderer;->writtenH:I

    invoke-static {v5, v5, v0, v7}, Landroid/opengl/GLES30;->glViewport(IIII)V

    const/4 v0, 0x1

    .line 585
    invoke-static {v0}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    const/16 v7, 0x100

    invoke-static {v7}, Landroid/opengl/GLES30;->glClear(I)V

    .line 586
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->drawSky()V

    const/16 v7, 0x302

    const/16 v8, 0x303

    .line 587
    invoke-static {v7, v8}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    const/16 v9, 0xbe2

    .line 588
    invoke-static {v9}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 589
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->ground()V

    .line 591
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->shafts()V

    .line 592
    invoke-static {v7, v8}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 593
    invoke-static {v9}, Landroid/opengl/GLES30;->glDisable(I)V

    const/16 v7, 0xb71

    .line 594
    invoke-static {v7}, Landroid/opengl/GLES30;->glEnable(I)V

    const v8, 0x84c1

    .line 595
    invoke-static {v8}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    const/16 v8, 0xde1

    iget v10, p0, Lcom/vino/car3dwall/Renderer;->environment:I

    invoke-static {v8, v10}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const v8, 0x84c0

    .line 596
    invoke-static {v8}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 597
    invoke-direct {p0, p1, v5, v5}, Lcom/vino/car3dwall/Renderer;->drawMeshes(ZZZ)V

    .line 598
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->plates()V

    .line 599
    invoke-static {v9}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 600
    invoke-direct {p0, p1, v0, v5}, Lcom/vino/car3dwall/Renderer;->drawMeshes(ZZZ)V

    .line 601
    invoke-direct {p0, p1, v0, v0}, Lcom/vino/car3dwall/Renderer;->drawMeshes(ZZZ)V

    .line 602
    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Renderer;->hanBrakeBehindGlass(Z)V

    .line 603
    invoke-static {v5}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 604
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->halos()V

    .line 605
    invoke-static {v9}, Landroid/opengl/GLES30;->glDisable(I)V

    invoke-static {v7}, Landroid/opengl/GLES30;->glDisable(I)V

    const/16 v0, 0xb44

    invoke-static {v0}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 606
    invoke-static {v6, v5}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 607
    iput-boolean p1, p0, Lcom/vino/car3dwall/Renderer;->lastCompact:Z

    cmp-long p1, v3, v1

    if-eqz p1, :cond_2

    .line 608
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v3

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/vino/car3dwall/Renderer;->sceneUs:J

    :cond_2
    return-void
.end method

.method private drawSky()V
    .locals 4

    const/16 v0, 0xbe2

    .line 318
    invoke-static {v0}, Landroid/opengl/GLES30;->glDisable(I)V

    const/16 v0, 0xb71

    invoke-static {v0}, Landroid/opengl/GLES30;->glDisable(I)V

    const/16 v0, 0xb44

    invoke-static {v0}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 319
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->sky:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 320
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->sky:Lcom/vino/car3dwall/GL$Program;

    const-string v1, "basis"

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v1, v1, Lcom/vino/car3dwall/Orbit;->basis:[F

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1, v3}, Landroid/opengl/GLES30;->glUniformMatrix3fv(IIZ[FI)V

    .line 321
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->sky:Lcom/vino/car3dwall/GL$Program;

    const-string v1, "lens"

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v1, v1, Lcom/vino/car3dwall/Orbit;->lens:[F

    invoke-static {v0, v2, v1, v3}, Landroid/opengl/GLES30;->glUniform4fv(II[FI)V

    const/16 v0, 0xde1

    .line 322
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->backdrop:I

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/4 v0, 0x4

    const/4 v1, 0x3

    .line 323
    invoke-static {v0, v3, v1}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    return-void
.end method

.method private enableWeather()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 455
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-nez v0, :cond_0

    .line 456
    new-instance v0, Lcom/vino/car3dwall/Weather;

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    iget-object v2, p0, Lcom/vino/car3dwall/Renderer;->source:Lcom/vino/car3dwall/VehicleSource;

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v3, v3, Lcom/vino/car3dwall/VehicleProfile;->lights:Lcom/vino/car3dwall/VehicleProfile$Lights;

    iget-object v3, v3, Lcom/vino/car3dwall/VehicleProfile$Lights;->weatherLamp:[F

    invoke-direct {v0, v1, v2, v3}, Lcom/vino/car3dwall/Weather;-><init>(Landroid/content/res/AssetManager;Lcom/vino/car3dwall/VehicleSource;[F)V

    iput-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    .line 457
    const-string v0, "weather"

    invoke-static {v0}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    .line 459
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/Weather;->init(I)V

    return-void
.end method

.method private ground()V
    .locals 10

    .line 327
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    const/16 v0, 0xde1

    .line 328
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->shade:I

    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 329
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->model:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 330
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->model:[F

    const/4 v2, 0x0

    const v3, 0x3b03126f    # 0.002f

    invoke-static {v0, v1, v2, v3, v2}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 331
    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->model:[F

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/high16 v6, -0x3d4c0000    # -90.0f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static/range {v4 .. v9}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 332
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->model:[F

    const/high16 v2, 0x40c00000    # 6.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v1, v4, v2, v3}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    .line 333
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Renderer;->quad(Lcom/vino/car3dwall/GL$Program;)V

    return-void
.end method

.method private halos()V
    .locals 9

    const/4 v0, 0x0

    .line 510
    invoke-static {v0}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    const/16 v1, 0x302

    const/4 v2, 0x1

    .line 511
    invoke-static {v1, v2}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 512
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v1}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 513
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v3, v3, Lcom/vino/car3dwall/Orbit;->vp:[F

    const-string v4, "vp"

    invoke-virtual {v1, v4, v3}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    .line 514
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    const-string v4, "trunk"

    invoke-virtual {v3, v4}, Lcom/vino/car3dwall/BodyMotion;->partTransform(Ljava/lang/String;)[F

    move-result-object v3

    const-string v4, "lid"

    invoke-virtual {v1, v4, v3}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    .line 515
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v3, v3, Lcom/vino/car3dwall/Orbit;->eye:[F

    const-string v4, "eye"

    invoke-virtual {v1, v4, v3}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    .line 516
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    iget v3, p0, Lcom/vino/car3dwall/Renderer;->writtenH:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v4, v4, Lcom/vino/car3dwall/Orbit;->lens:[F

    aget v2, v4, v2

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v2, v4

    div-float/2addr v3, v2

    const-string v2, "focal"

    invoke-virtual {v1, v2, v3}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 517
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v1, v1, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    .line 518
    iget-object v2, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v2, v2, Lcom/vino/car3dwall/BodyMotion;->value:[F

    const/16 v3, 0xa

    aget v2, v2, v3

    .line 519
    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    const-string v4, "lights"

    invoke-virtual {v3, v4}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    invoke-virtual {v4}, Lcom/vino/car3dwall/BodyMotion;->daylightLit()Z

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    if-eqz v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    iget-object v7, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    invoke-virtual {v7}, Lcom/vino/car3dwall/BodyMotion;->markerLevel()F

    move-result v7

    .line 520
    iget-boolean v8, p0, Lcom/vino/car3dwall/Renderer;->hanDmiRearLampTest:Z

    if-eqz v8, :cond_2

    iget-object v8, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v8, v8, Lcom/vino/car3dwall/BodyMotion;->brakeLit:Z

    if-eqz v8, :cond_2

    iget-boolean v8, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v8, :cond_1

    const v8, 0x3f1eb852    # 0.62f

    goto :goto_1

    :cond_1
    const v8, 0x3f428f5c    # 0.76f

    goto :goto_1

    :cond_2
    move v8, v6

    .line 519
    :goto_1
    invoke-static {v3, v2, v4, v7, v8}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 521
    iget-object v2, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v3, p0, Lcom/vino/car3dwall/Renderer;->hanDmiRearLampTest:Z

    const-string v4, "hanDmiRearLampTest"

    invoke-virtual {v2, v4, v3}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    .line 522
    iget-object v2, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    const-string v3, "flash"

    invoke-virtual {v2, v3}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v3, v3, Lcom/vino/car3dwall/BodyMotion;->blink:Z

    if-eqz v3, :cond_3

    iget-boolean v3, v1, Lcom/vino/car3dwall/CarState;->left:Z

    if-eqz v3, :cond_3

    move v3, v5

    goto :goto_2

    :cond_3
    move v3, v6

    :goto_2
    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v4, v4, Lcom/vino/car3dwall/BodyMotion;->blink:Z

    if-eqz v4, :cond_4

    iget-boolean v1, v1, Lcom/vino/car3dwall/CarState;->right:Z

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    move v5, v6

    :goto_3
    invoke-static {v2, v3, v5}, Landroid/opengl/GLES30;->glUniform2f(IFF)V

    .line 523
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->haloVao:I

    invoke-static {v1}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 524
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->haloCount:I

    invoke-static {v0, v0, v1}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 525
    invoke-static {v0}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    return-void
.end method

.method private hanBrakeBehindGlass(Z)V
    .locals 4

    .line 439
    iget-boolean v0, p0, Lcom/vino/car3dwall/Renderer;->hanDmiRearLampTest:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BodyMotion;->brakeLit:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/16 v0, 0x203

    .line 443
    invoke-static {v0}, Landroid/opengl/GLES30;->glDepthFunc(I)V

    .line 444
    iget-boolean v0, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v0, :cond_1

    const v0, 0x3e8f5c29    # 0.28f

    goto :goto_0

    :cond_1
    const v0, 0x3ec28f5c    # 0.38f

    :goto_0
    const v1, 0x3ee66666    # 0.45f

    iget v2, p0, Lcom/vino/car3dwall/Renderer;->cover:F

    mul-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v1, v1, v0}, Landroid/opengl/GLES30;->glBlendColor(FFFF)V

    const v0, 0x8003

    const v1, 0x8004

    .line 445
    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 446
    invoke-direct {p0, p1, v0, v0, v1}, Lcom/vino/car3dwall/Renderer;->drawMeshes(ZZZI)V

    const/16 v2, 0x302

    const/16 v3, 0x303

    .line 447
    invoke-static {v2, v3}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 448
    invoke-static {v0, v0, v0, v0}, Landroid/opengl/GLES30;->glColorMask(ZZZZ)V

    const/4 v0, 0x2

    .line 449
    invoke-direct {p0, p1, v1, v1, v0}, Lcom/vino/car3dwall/Renderer;->drawMeshes(ZZZI)V

    .line 450
    invoke-static {v1, v1, v1, v1}, Landroid/opengl/GLES30;->glColorMask(ZZZZ)V

    const/16 p1, 0x201

    .line 451
    invoke-static {p1}, Landroid/opengl/GLES30;->glDepthFunc(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method private static lamp(Lcom/vino/car3dwall/GL$Program;Ljava/lang/String;IF)V
    .locals 7

    const/4 v0, 0x3

    .line 233
    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    mul-int/lit8 v3, v2, 0x8

    rsub-int/lit8 v3, v3, 0x10

    shr-int v3, p2, v3

    and-int/lit16 v3, v3, 0xff

    int-to-double v3, v3

    const-wide v5, 0x406fe00000000000L    # 255.0

    div-double/2addr v3, v5

    const-wide v5, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v5, v3, v5

    if-gtz v5, :cond_0

    const-wide v5, 0x4029d70a3d70a3d7L    # 12.92

    div-double/2addr v3, v5

    goto :goto_1

    :cond_0
    const-wide v5, 0x3fac28f5c28f5c29L    # 0.055

    add-double/2addr v3, v5

    const-wide v5, 0x3ff0e147ae147ae1L    # 1.055

    div-double/2addr v3, v5

    const-wide v5, 0x4003333333333333L    # 2.4

    .line 236
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    :goto_1
    double-to-float v3, v3

    mul-float/2addr v3, p3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 238
    :cond_1
    invoke-virtual {p0, p1, v1}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    return-void
.end method

.method private light()V
    .locals 14

    .line 246
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 247
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    const-string v1, "envMap"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    .line 248
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    const-string v1, "paintTail"

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile;->paintTail:[F

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Landroid/opengl/GLES30;->glUniform2fv(II[FI)V

    .line 249
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v1, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    const-string v4, "night"

    invoke-virtual {v0, v4, v1}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    .line 250
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v1, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v1, :cond_0

    const v1, 0x3f23d70a    # 0.64f

    goto :goto_0

    :cond_0
    const v1, 0x3f1c28f6    # 0.61f

    :goto_0
    const-string v5, "intensity"

    invoke-virtual {v0, v5, v1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 251
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v1, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v1, :cond_1

    const v1, 0x3f75c28f    # 0.96f

    goto :goto_1

    :cond_1
    const v1, 0x3f8ccccd    # 1.1f

    :goto_1
    const-string v5, "toneMappingExposure"

    invoke-virtual {v0, v5, v1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 252
    iget-boolean v0, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-nez v0, :cond_2

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    if-ne v1, v2, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    const/4 v5, 0x2

    if-nez v0, :cond_3

    iget v6, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    if-ne v6, v5, :cond_3

    move v3, v2

    :cond_3
    if-nez v1, :cond_5

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    const v6, 0x3f333333    # 0.7f

    goto :goto_4

    :cond_5
    :goto_3
    const v6, 0x3ecccccd    # 0.4f

    :goto_4
    if-nez v1, :cond_7

    if-eqz v3, :cond_6

    goto :goto_5

    :cond_6
    const v7, 0x3f051eb8    # 0.52f

    goto :goto_6

    :cond_7
    :goto_5
    const v7, 0x3eeb851f    # 0.46f

    .line 254
    :goto_6
    iget-object v8, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    const v9, 0xfffaf5

    if-eqz v0, :cond_8

    const v10, 0xe4ecff

    goto :goto_7

    :cond_8
    if-eqz v1, :cond_9

    const v10, 0xfff1db

    goto :goto_7

    :cond_9
    if-eqz v3, :cond_a

    move v10, v9

    goto :goto_7

    :cond_a
    const v10, 0xdde8ff

    :goto_7
    if-eqz v0, :cond_b

    const v0, 0x3ebd70a4    # 0.37f

    goto :goto_8

    :cond_b
    const v0, 0x3fe66666    # 1.8f

    :goto_8
    const-string v11, "lamps[0]"

    invoke-static {v8, v11, v10, v0}, Lcom/vino/car3dwall/Renderer;->lamp(Lcom/vino/car3dwall/GL$Program;Ljava/lang/String;IF)V

    .line 255
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v8, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v8, :cond_c

    const v10, 0xfff9f5

    goto :goto_9

    :cond_c
    if-eqz v1, :cond_d

    const v10, 0xffd6a3

    goto :goto_9

    :cond_d
    if-eqz v3, :cond_e

    const v10, 0xffe6cd

    goto :goto_9

    :cond_e
    move v10, v9

    :goto_9
    const v11, 0x3fa66666    # 1.3f

    if-eqz v8, :cond_f

    const/high16 v8, 0x3e800000    # 0.25f

    goto :goto_a

    :cond_f
    move v8, v11

    :goto_a
    const-string v12, "lamps[1]"

    invoke-static {v0, v12, v10, v8}, Lcom/vino/car3dwall/Renderer;->lamp(Lcom/vino/car3dwall/GL$Program;Ljava/lang/String;IF)V

    .line 256
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v8, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v8, :cond_10

    const v10, 0xd4dff8

    goto :goto_b

    :cond_10
    if-eqz v1, :cond_11

    const v10, 0xffe8c6

    goto :goto_b

    :cond_11
    move v10, v9

    :goto_b
    const v12, 0x3da3d70a    # 0.08f

    if-eqz v8, :cond_12

    move v8, v12

    goto :goto_c

    :cond_12
    move v8, v6

    :goto_c
    const-string v13, "lamps[2]"

    invoke-static {v0, v13, v10, v8}, Lcom/vino/car3dwall/Renderer;->lamp(Lcom/vino/car3dwall/GL$Program;Ljava/lang/String;IF)V

    .line 257
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v8, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v8, :cond_13

    const v9, 0xe2e4ed

    :cond_13
    if-eqz v8, :cond_14

    move v6, v12

    :cond_14
    const-string v8, "lamps[3]"

    invoke-static {v0, v8, v9, v6}, Lcom/vino/car3dwall/Renderer;->lamp(Lcom/vino/car3dwall/GL$Program;Ljava/lang/String;IF)V

    .line 258
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v6, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v6, :cond_15

    const v8, 0xdeebff

    goto :goto_d

    :cond_15
    const v8, 0xdeeafa

    :goto_d
    const v9, 0x3e99999a    # 0.3f

    if-eqz v6, :cond_16

    move v6, v9

    goto :goto_e

    :cond_16
    move v6, v7

    :goto_e
    const-string v10, "ambientTop"

    invoke-static {v0, v10, v8, v6}, Lcom/vino/car3dwall/Renderer;->lamp(Lcom/vino/car3dwall/GL$Program;Ljava/lang/String;IF)V

    .line 259
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v6, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v6, :cond_17

    const v8, 0x858a9b

    goto :goto_f

    :cond_17
    if-eqz v1, :cond_18

    const v8, 0xe9c29f

    goto :goto_f

    :cond_18
    if-eqz v3, :cond_19

    const v8, 0xd3e9ff

    goto :goto_f

    :cond_19
    const v8, 0x656997

    :goto_f
    if-eqz v6, :cond_1a

    move v7, v9

    :cond_1a
    const-string v6, "ambientLow"

    invoke-static {v0, v6, v8, v7}, Lcom/vino/car3dwall/Renderer;->lamp(Lcom/vino/car3dwall/GL$Program;Ljava/lang/String;IF)V

    .line 260
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->glass:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 261
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->glass:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v6, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v6, :cond_1b

    move v6, v7

    goto :goto_10

    :cond_1b
    const/4 v6, 0x0

    :goto_10
    invoke-virtual {v0, v4, v6}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 262
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->glass:Lcom/vino/car3dwall/GL$Program;

    iget v4, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    if-ne v4, v5, :cond_1c

    const v11, 0x3e4ccccd    # 0.2f

    goto :goto_11

    :cond_1c
    if-ne v4, v2, :cond_1d

    goto :goto_11

    :cond_1d
    move v11, v7

    :goto_11
    const-string v2, "amber"

    invoke-virtual {v0, v2, v11}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 263
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 264
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v2, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v2, :cond_1e

    const v1, 0x3d5d2f1b    # 0.054f

    goto :goto_12

    :cond_1e
    if-eqz v1, :cond_1f

    const v1, 0x3e666666    # 0.225f

    goto :goto_12

    :cond_1f
    if-eqz v3, :cond_20

    const v1, 0x3e23d70a    # 0.16f

    goto :goto_12

    :cond_20
    const v1, 0x3deb851f    # 0.115f

    :goto_12
    const-string v2, "sun"

    invoke-virtual {v0, v2, v1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    return-void
.end method

.method private static mapFilter()F
    .locals 7

    const/4 v0, 0x1

    .line 108
    new-array v1, v0, [I

    const v2, 0x821d

    const/4 v3, 0x0

    .line 109
    invoke-static {v2, v1, v3}, Landroid/opengl/GLES30;->glGetIntegerv(I[II)V

    move v2, v3

    .line 110
    :goto_0
    aget v4, v1, v3

    const/high16 v5, 0x3f800000    # 1.0f

    if-ge v2, v4, :cond_2

    const/16 v4, 0x1f03

    .line 111
    invoke-static {v4, v2}, Landroid/opengl/GLES30;->glGetStringi(II)Ljava/lang/String;

    move-result-object v4

    .line 112
    const-string v6, "GL_EXT_texture_filter_anisotropic"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "GL_ARB_texture_filter_anisotropic"

    .line 113
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 114
    :cond_1
    :goto_1
    new-array v0, v0, [F

    aput v5, v0, v3

    const v1, 0x84ff

    .line 115
    invoke-static {v1, v0, v3}, Landroid/opengl/GLES30;->glGetFloatv(I[FI)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 116
    aget v0, v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0

    :cond_2
    return v5
.end method

.method private material(Lcom/vino/car3dwall/VehicleProfile$Mesh;)V
    .locals 11

    .line 360
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget v1, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->tex:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const-string v4, "hasMap"

    invoke-virtual {v0, v4, v1}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    .line 361
    iget v0, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->tex:I

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->maps:[I

    iget v1, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->tex:I

    aget v0, v0, v1

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 362
    :cond_1
    iget-boolean v0, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->bodyPaint:Z

    .line 363
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    const-string v4, "factor"

    invoke-virtual {v1, v4}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v1

    if-eqz v0, :cond_2

    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->pigment:[F

    goto :goto_1

    :cond_2
    iget-object v4, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->color:[F

    :goto_1
    invoke-static {v1, v2, v4, v3}, Landroid/opengl/GLES30;->glUniform4fv(II[FI)V

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 364
    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->finish:Lcom/vino/car3dwall/Paints$Finish;

    invoke-virtual {v4}, Lcom/vino/car3dwall/Paints$Finish;->coat()F

    move-result v4

    goto :goto_2

    :cond_3
    move v4, v1

    .line 365
    :goto_2
    iget-object v5, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    const-string v6, "surface"

    invoke-virtual {v5, v6}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v5

    if-eqz v0, :cond_4

    iget-object v6, p0, Lcom/vino/car3dwall/Renderer;->finish:Lcom/vino/car3dwall/Paints$Finish;

    iget v6, v6, Lcom/vino/car3dwall/Paints$Finish;->metalness:F

    goto :goto_3

    :cond_4
    iget v6, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->metal:F

    :goto_3
    if-eqz v0, :cond_5

    iget-object v7, p0, Lcom/vino/car3dwall/Renderer;->finish:Lcom/vino/car3dwall/Paints$Finish;

    iget v7, v7, Lcom/vino/car3dwall/Paints$Finish;->roughness:F

    goto :goto_4

    :cond_5
    iget v7, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->rough:F

    :goto_4
    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v0, :cond_6

    move v9, v8

    goto :goto_5

    :cond_6
    move v9, v1

    :goto_5
    invoke-static {v5, v6, v7, v4, v9}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 366
    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/vino/car3dwall/Renderer;->cover:F

    goto :goto_6

    :cond_7
    move v0, v1

    :goto_6
    const-string v5, "cover"

    invoke-virtual {v4, v5, v0}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 367
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    iget-boolean v4, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->strip:Z

    const-string v5, "strip"

    invoke-virtual {v0, v5, v4}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    .line 368
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    const-string v4, "stripX"

    iget v6, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->stripX:F

    invoke-virtual {v0, v4, v6}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 369
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    const-string v4, "emission"

    invoke-virtual {v0, v4}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v0

    .line 370
    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v4, v4, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    .line 371
    iget-object v6, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v6, v6, Lcom/vino/car3dwall/BodyMotion;->blink:Z

    if-eqz v6, :cond_9

    iget v6, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->turnSide:I

    if-eqz v6, :cond_9

    iget v6, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->turnSide:I

    if-gez v6, :cond_8

    iget-boolean v6, v4, Lcom/vino/car3dwall/CarState;->left:Z

    if-eqz v6, :cond_9

    goto :goto_7

    :cond_8
    iget-boolean v6, v4, Lcom/vino/car3dwall/CarState;->right:Z

    if-eqz v6, :cond_9

    .line 372
    :goto_7
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {p1, v5, v3}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    const p1, 0x3ef0a3d7    # 0.47f

    const v1, 0x3c03126f    # 0.008f

    invoke-static {v0, v8, p1, v1, v8}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    return-void

    .line 374
    :cond_9
    iget-object v6, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->emitRole:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/16 v9, 0xa

    const/4 v10, -0x1

    sparse-switch v7, :sswitch_data_0

    :goto_8
    move v2, v10

    goto/16 :goto_9

    :sswitch_0
    const-string v2, "daylight"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_8

    :cond_a
    move v2, v9

    goto/16 :goto_9

    :sswitch_1
    const-string v2, "reverse"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_8

    :cond_b
    const/16 v2, 0x9

    goto/16 :goto_9

    :sswitch_2
    const-string v2, "rearFog"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_8

    :cond_c
    const/16 v2, 0x8

    goto :goto_9

    :sswitch_3
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    goto :goto_8

    :cond_d
    const/4 v2, 0x7

    goto :goto_9

    :sswitch_4
    const-string v2, "brake"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_8

    :cond_e
    const/4 v2, 0x6

    goto :goto_9

    :sswitch_5
    const-string v2, "tail"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    goto :goto_8

    :cond_f
    const/4 v2, 0x5

    goto :goto_9

    :sswitch_6
    const-string v2, "beam"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    goto :goto_8

    :cond_10
    const/4 v2, 0x4

    goto :goto_9

    :sswitch_7
    const-string v2, "tailBrake"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    goto :goto_8

    :cond_11
    const/4 v2, 0x3

    goto :goto_9

    :sswitch_8
    const-string v2, "highBrake"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_8

    :cond_12
    const/4 v2, 0x2

    goto :goto_9

    :sswitch_9
    const-string v3, "marker"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    goto :goto_8

    :sswitch_a
    const-string v2, "frontFog"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    goto :goto_8

    :cond_13
    move v2, v3

    :cond_14
    :goto_9
    const v3, 0x3e3851ec    # 0.18f

    const v5, 0x3e75c28f    # 0.24f

    const v6, 0x3d958106    # 0.073f

    const v7, 0x3d3851ec    # 0.045f

    packed-switch v2, :pswitch_data_0

    .line 386
    invoke-static {v0, v1, v1, v1, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto/16 :goto_b

    .line 385
    :pswitch_0
    iget-boolean p1, v4, Lcom/vino/car3dwall/CarState;->reverse:Z

    if-eqz p1, :cond_15

    move v1, v8

    :cond_15
    invoke-static {v0, v8, v8, v8, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto/16 :goto_b

    .line 384
    :pswitch_1
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object p1, p1, Lcom/vino/car3dwall/VehicleProfile;->id:Ljava/lang/String;

    invoke-virtual {v4, p1}, Lcom/vino/car3dwall/CarState;->rearFogFor(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_16

    move v1, v8

    :cond_16
    const p1, 0x3d99999a    # 0.075f

    invoke-static {v0, v8, p1, v7, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto/16 :goto_b

    .line 375
    :pswitch_2
    iget-object v2, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    invoke-virtual {v2}, Lcom/vino/car3dwall/BodyMotion;->daylightLit()Z

    move-result v2

    const v3, 0x3f70a3d7    # 0.94f

    if-eqz v2, :cond_18

    iget-boolean p1, p1, Lcom/vino/car3dwall/VehicleProfile$Mesh;->strip:Z

    if-eqz p1, :cond_17

    move v1, v8

    goto :goto_a

    :cond_17
    move v1, v3

    :cond_18
    :goto_a
    invoke-static {v0, v3, v8, v8, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto :goto_b

    .line 378
    :pswitch_3
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    invoke-virtual {p1}, Lcom/vino/car3dwall/BodyMotion;->markerLevel()F

    move-result p1

    invoke-static {v0, v8, v7, v6, p1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto :goto_b

    .line 376
    :pswitch_4
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object p1, p1, Lcom/vino/car3dwall/BodyMotion;->value:[F

    aget p1, p1, v9

    invoke-static {v0, v8, v8, v8, p1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto :goto_b

    .line 380
    :pswitch_5
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean p1, p1, Lcom/vino/car3dwall/BodyMotion;->brakeLit:Z

    if-nez p1, :cond_19

    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    invoke-virtual {p1}, Lcom/vino/car3dwall/BodyMotion;->markerLevel()F

    move-result p1

    invoke-static {v0, v8, v7, v6, p1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto :goto_b

    .line 381
    :cond_19
    invoke-static {v0, v8, v5, v3, v8}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto :goto_b

    .line 382
    :pswitch_6
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean p1, p1, Lcom/vino/car3dwall/BodyMotion;->brakeLit:Z

    if-eqz p1, :cond_1a

    move v1, v8

    :cond_1a
    invoke-static {v0, v8, v5, v3, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto :goto_b

    .line 377
    :pswitch_7
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    invoke-virtual {p1}, Lcom/vino/car3dwall/BodyMotion;->markerLevel()F

    move-result p1

    const v1, 0x3f28f5c3    # 0.66f

    const v2, 0x3f6147ae    # 0.88f

    invoke-static {v0, v1, v2, v8, p1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    goto :goto_b

    .line 383
    :pswitch_8
    iget-boolean p1, v4, Lcom/vino/car3dwall/CarState;->frontFog:Z

    if-eqz p1, :cond_1b

    move v1, v8

    :cond_1b
    const p1, 0x3f7ae148    # 0.98f

    const v2, 0x3f6e147b    # 0.93f

    const v3, 0x3f4ccccd    # 0.8f

    invoke-static {v0, p1, v2, v3, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    :goto_b
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4a13e62b -> :sswitch_a
        -0x40736bc6 -> :sswitch_9
        -0x2ae64d57 -> :sswitch_8
        -0x61aa745 -> :sswitch_7
        0x2e13af -> :sswitch_6
        0x363450 -> :sswitch_5
        0x59a4b2b -> :sswitch_4
        0x68b0318 -> :sswitch_3
        0x406ba87a -> :sswitch_2
        0x418e52e2 -> :sswitch_1
        0x73cf92fa -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_6
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private plates()V
    .locals 24

    move-object/from16 v0, p0

    .line 341
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v1}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 342
    iget-boolean v1, v0, Lcom/vino/car3dwall/Renderer;->night:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x3

    const-string v5, "tint"

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    invoke-virtual {v1, v5, v4}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    goto :goto_0

    .line 343
    :cond_0
    iget v1, v0, Lcom/vino/car3dwall/Renderer;->theme:I

    if-ne v1, v3, :cond_1

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    new-array v4, v4, [F

    fill-array-data v4, :array_1

    invoke-virtual {v1, v5, v4}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    goto :goto_0

    :cond_1
    if-ne v1, v2, :cond_2

    .line 344
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    new-array v4, v4, [F

    fill-array-data v4, :array_2

    invoke-virtual {v1, v5, v4}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    goto :goto_0

    .line 345
    :cond_2
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    new-array v4, v4, [F

    fill-array-data v4, :array_3

    invoke-virtual {v1, v5, v4}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    :goto_0
    const/4 v1, 0x0

    .line 346
    invoke-static {v1}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    const/16 v4, 0xb44

    .line 347
    invoke-static {v4}, Landroid/opengl/GLES30;->glDisable(I)V

    const/16 v4, 0xde1

    .line 348
    iget v5, v0, Lcom/vino/car3dwall/Renderer;->plateMap:I

    invoke-static {v4, v5}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 349
    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v4, v4, Lcom/vino/car3dwall/VehicleProfile;->plates:[Lcom/vino/car3dwall/VehicleProfile$Plate;

    array-length v5, v4

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    .line 350
    iget-object v8, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v9, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->parent:Ljava/lang/String;

    invoke-virtual {v8, v9}, Lcom/vino/car3dwall/BodyMotion;->partTransform(Ljava/lang/String;)[F

    move-result-object v8

    iget-object v9, v0, Lcom/vino/car3dwall/Renderer;->model:[F

    const/16 v10, 0x10

    invoke-static {v8, v1, v9, v1, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 351
    iget-object v8, v0, Lcom/vino/car3dwall/Renderer;->model:[F

    iget-object v9, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->pos:[F

    aget v9, v9, v1

    iget-object v10, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->pos:[F

    aget v10, v10, v3

    iget-object v11, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->pos:[F

    aget v11, v11, v2

    invoke-static {v8, v1, v9, v10, v11}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 352
    iget-object v12, v0, Lcom/vino/car3dwall/Renderer;->model:[F

    iget v14, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->yaw:F

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 353
    iget-object v8, v0, Lcom/vino/car3dwall/Renderer;->model:[F

    iget v9, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->pitch:F

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v19, 0x0

    const/high16 v21, 0x3f800000    # 1.0f

    move-object/from16 v18, v8

    move/from16 v20, v9

    invoke-static/range {v18 .. v23}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 354
    iget-object v8, v0, Lcom/vino/car3dwall/Renderer;->model:[F

    iget v9, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->width:F

    iget v7, v7, Lcom/vino/car3dwall/VehicleProfile$Plate;->height:F

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v8, v1, v9, v7, v10}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    .line 355
    iget-object v7, v0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    invoke-direct {v0, v7}, Lcom/vino/car3dwall/Renderer;->quad(Lcom/vino/car3dwall/GL$Program;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    return-void

    nop

    :array_0
    .array-data 4
        0x3ed70a3d    # 0.42f
        0x3eeb851f    # 0.46f
        0x3f0a3d71    # 0.54f
    .end array-data

    :array_1
    .array-data 4
        0x3f75c28f    # 0.96f
        0x3f68f5c3    # 0.91f
        0x3f59999a    # 0.85f
    .end array-data

    :array_2
    .array-data 4
        0x3f6e147b    # 0.93f
        0x3f733333    # 0.95f
        0x3f7ae148    # 0.98f
    .end array-data

    :array_3
    .array-data 4
        0x3f6b851f    # 0.92f
        0x3f70a3d7    # 0.94f
        0x3f7851ec    # 0.97f
    .end array-data
.end method

.method private quad(Lcom/vino/car3dwall/GL$Program;)V
    .locals 6

    .line 336
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->mvp:[F

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v2, v1, Lcom/vino/car3dwall/Orbit;->vp:[F

    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->model:[F

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 337
    const-string v0, "mvp"

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->mvp:[F

    invoke-virtual {p1, v0, v1}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    const/4 p1, 0x0

    const/4 v0, 0x4

    const/4 v1, 0x5

    .line 338
    invoke-static {v1, p1, v0}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    return-void
.end method

.method private reflection()Ljava/nio/ByteBuffer;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    iget-boolean v1, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eqz v1, :cond_0

    const-string v1, "reflection-night.bin"

    goto :goto_0

    :cond_0
    const-string v1, "reflection.bin"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Assets;->buffer(Ljava/io/InputStream;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 242
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/high16 v2, 0x180000

    if-ne v1, v2, :cond_1

    return-object v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid CubeUV reflection size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private resolveFrame()V
    .locals 5

    .line 636
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->width:I

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->height:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 637
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->resolve:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 638
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->resolve:Lcom/vino/car3dwall/GL$Program;

    const-string v1, "extent"

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    int-to-float v1, v1

    iget v3, p0, Lcom/vino/car3dwall/Renderer;->frameW:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    iget v3, p0, Lcom/vino/car3dwall/Renderer;->writtenH:I

    int-to-float v3, v3

    iget v4, p0, Lcom/vino/car3dwall/Renderer;->frameH:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES30;->glUniform2f(IFF)V

    .line 639
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/4 v0, 0x4

    const/4 v1, 0x3

    .line 640
    invoke-static {v0, v2, v1}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    return-void
.end method

.method private shafts()V
    .locals 5

    .line 529
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v0, v0, Lcom/vino/car3dwall/BodyMotion;->value:[F

    const/16 v1, 0xa

    aget v0, v0, v1

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0xb44

    .line 530
    invoke-static {v0}, Landroid/opengl/GLES30;->glEnable(I)V

    const/16 v0, 0x302

    const/4 v3, 0x1

    .line 531
    invoke-static {v0, v3}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 532
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->use()V

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v3, v3, Lcom/vino/car3dwall/Orbit;->vp:[F

    const-string v4, "vp"

    invoke-virtual {v0, v4, v3}, Lcom/vino/car3dwall/GL$Program;->matrix(Ljava/lang/String;[F)V

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v3, v3, Lcom/vino/car3dwall/Orbit;->eye:[F

    const-string v4, "cameraPosition"

    invoke-virtual {v0, v4, v3}, Lcom/vino/car3dwall/GL$Program;->vec3(Ljava/lang/String;[F)V

    .line 533
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v3, v3, Lcom/vino/car3dwall/BodyMotion;->value:[F

    aget v1, v3, v1

    const-string v3, "headlights"

    invoke-virtual {v0, v3, v1}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 534
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v1, v1, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    iget v1, v1, Lcom/vino/car3dwall/CarState;->lamps:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    :cond_1
    const-string v1, "high"

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/GL$Program;->scalar(Ljava/lang/String;F)V

    .line 535
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    invoke-virtual {v1}, Lcom/vino/car3dwall/MotionQuality;->samples()I

    move-result v1

    const-string v2, "samples"

    invoke-virtual {v0, v2, v1}, Lcom/vino/car3dwall/GL$Program;->integer(Ljava/lang/String;I)V

    .line 536
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->beamVao:I

    invoke-static {v0}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 537
    sget-object v0, Lcom/vino/car3dwall/Renderer;->BEAM_BOX:[B

    array-length v0, v0

    mul-int/2addr v0, v3

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 538
    invoke-static {v2}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    return-void
.end method

.method private updateOptions(JJI)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 466
    iget-object v2, v1, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    monitor-enter v2

    :try_start_0
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget v0, v0, Lcom/vino/car3dwall/Desk;->theme:I

    iget-object v3, v1, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v3, v3, Lcom/vino/car3dwall/Desk;->night:Z

    iget-object v4, v1, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->paint:Lcom/vino/car3dwall/Paints$Finish;

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 467
    iget v2, v1, Lcom/vino/car3dwall/Renderer;->theme:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v2, v0, :cond_0

    move v2, v5

    goto :goto_0

    :cond_0
    move v2, v6

    .line 468
    :goto_0
    iget-boolean v7, v1, Lcom/vino/car3dwall/Renderer;->night:Z

    if-eq v7, v3, :cond_1

    move v7, v5

    goto :goto_1

    :cond_1
    move v7, v6

    :goto_1
    if-nez v2, :cond_2

    if-eqz v7, :cond_4

    .line 470
    :cond_2
    iput v0, v1, Lcom/vino/car3dwall/Renderer;->theme:I

    iput-boolean v3, v1, Lcom/vino/car3dwall/Renderer;->night:Z

    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    invoke-virtual {v0}, Lcom/vino/car3dwall/SnowBudget;->reset()V

    .line 471
    iget v0, v1, Lcom/vino/car3dwall/Renderer;->backdrop:I

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {v5, v0, v6}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 472
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    iget v3, v1, Lcom/vino/car3dwall/Renderer;->theme:I

    iget-boolean v8, v1, Lcom/vino/car3dwall/Renderer;->night:Z

    invoke-static {v3, v8}, Lcom/vino/car3dwall/Desk;->image(IZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, v6, v6}, Lcom/vino/car3dwall/GL;->bitmap(Landroid/graphics/Bitmap;ZZ)I

    move-result v0

    iput v0, v1, Lcom/vino/car3dwall/Renderer;->backdrop:I

    const/16 v0, 0x2802

    const/16 v3, 0x2901

    const/16 v8, 0xde1

    .line 473
    invoke-static {v8, v0, v3}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 474
    const-string v0, "landscape"

    invoke-static {v0}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    if-eqz v7, :cond_3

    .line 477
    iget v0, v1, Lcom/vino/car3dwall/Renderer;->environment:I

    invoke-static {v8, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v16, 0x140b

    .line 478
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Renderer;->reflection()Ljava/nio/ByteBuffer;

    move-result-object v17

    const/16 v9, 0xde1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x180

    const/16 v14, 0x200

    const/16 v15, 0x1908

    invoke-static/range {v9 .. v17}, Landroid/opengl/GLES30;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 479
    const-string v0, "reflection"

    invoke-static {v0}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    .line 481
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Renderer;->light()V

    iput-boolean v6, v1, Lcom/vino/car3dwall/Renderer;->cached:Z

    .line 483
    :cond_4
    iget v0, v1, Lcom/vino/car3dwall/Renderer;->theme:I

    if-nez v0, :cond_5

    .line 484
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/vino/car3dwall/Weather;->close()V

    const/4 v0, 0x0

    iput-object v0, v1, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    goto :goto_2

    :cond_5
    if-nez v2, :cond_6

    .line 485
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-nez v0, :cond_7

    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Renderer;->enableWeather()V

    .line 486
    :cond_7
    :goto_2
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->finish:Lcom/vino/car3dwall/Paints$Finish;

    if-eq v0, v4, :cond_c

    if-eqz v0, :cond_8

    .line 487
    iget v0, v0, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    iget v2, v4, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    if-eq v0, v2, :cond_b

    .line 488
    :cond_8
    iget v0, v4, Lcom/vino/car3dwall/Paints$Finish;->rgb:I

    move v2, v6

    :goto_3
    const/4 v3, 0x3

    if-ge v2, v3, :cond_a

    mul-int/lit8 v3, v2, 0x8

    rsub-int/lit8 v3, v3, 0x10

    shr-int v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-double v7, v3

    const-wide v9, 0x406fe00000000000L    # 255.0

    div-double/2addr v7, v9

    .line 491
    iget-object v3, v1, Lcom/vino/car3dwall/Renderer;->pigment:[F

    const-wide v9, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v9, v7, v9

    if-gtz v9, :cond_9

    const-wide v9, 0x4029d70a3d70a3d7L    # 12.92

    div-double/2addr v7, v9

    goto :goto_4

    :cond_9
    const-wide v9, 0x3fac28f5c28f5c29L    # 0.055

    add-double/2addr v7, v9

    const-wide v9, 0x3ff0e147ae147ae1L    # 1.055

    div-double/2addr v7, v9

    const-wide v9, 0x4003333333333333L    # 2.4

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    :goto_4
    double-to-float v7, v7

    aput v7, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 493
    :cond_a
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->pigment:[F

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v3

    .line 495
    :cond_b
    iput-object v4, v1, Lcom/vino/car3dwall/Renderer;->finish:Lcom/vino/car3dwall/Paints$Finish;

    .line 496
    iput-boolean v6, v1, Lcom/vino/car3dwall/Renderer;->cached:Z

    .line 498
    :cond_c
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->number:Ljava/lang/String;

    iget-object v2, v1, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v2, v2, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 499
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v0, v0, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    iput-object v0, v1, Lcom/vino/car3dwall/Renderer;->number:Ljava/lang/String;

    .line 500
    iget v0, v1, Lcom/vino/car3dwall/Renderer;->plateMap:I

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {v5, v0, v6}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 501
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    iget-object v2, v1, Lcom/vino/car3dwall/Renderer;->number:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/vino/car3dwall/Hud;->plate(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, v5, v6}, Lcom/vino/car3dwall/GL;->bitmap(Landroid/graphics/Bitmap;ZZ)I

    move-result v0

    iput v0, v1, Lcom/vino/car3dwall/Renderer;->plateMap:I

    .line 502
    const-string v0, "plate"

    invoke-static {v0}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    .line 503
    iput-boolean v6, v1, Lcom/vino/car3dwall/Renderer;->cached:Z

    .line 506
    :cond_d
    iget-object v7, v1, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v7, :cond_f

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Renderer;->balancedSnow()Z

    move-result v0

    if-eqz v0, :cond_e

    move-wide/from16 v8, p3

    goto :goto_5

    :cond_e
    move-wide/from16 v8, p1

    :goto_5
    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    iget-boolean v10, v0, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    iget-object v11, v1, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget v12, v1, Lcom/vino/car3dwall/Renderer;->height:I

    move/from16 v13, p5

    invoke-virtual/range {v7 .. v13}, Lcom/vino/car3dwall/Weather;->advance(JZLcom/vino/car3dwall/Orbit;II)V

    .line 507
    :cond_f
    iget v0, v1, Lcom/vino/car3dwall/Renderer;->theme:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_10

    iget-object v0, v1, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/vino/car3dwall/Weather;->cover()F

    move-result v0

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    :cond_10
    iput v6, v1, Lcom/vino/car3dwall/Renderer;->targetCover:I

    return-void

    :catchall_0
    move-exception v0

    .line 466
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private uploadBeams()V
    .locals 19

    move-object/from16 v0, p0

    .line 183
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile;->lights:Lcom/vino/car3dwall/VehicleProfile$Lights;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile$Lights;->beamOrigins:[F

    .line 185
    sget-object v2, Lcom/vino/car3dwall/Renderer;->BEAM_BOX:[B

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x30

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 186
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x6

    const/4 v6, 0x1

    if-ge v4, v5, :cond_1

    .line 188
    aget v5, v1, v4

    add-int/lit8 v7, v4, 0x1

    aget v7, v1, v7

    add-int/lit8 v8, v4, 0x2

    aget v8, v1, v8

    .line 189
    sget-object v9, Lcom/vino/car3dwall/Renderer;->BEAM_BOX:[B

    array-length v10, v9

    move v11, v3

    :goto_1
    if-ge v11, v10, :cond_0

    aget-byte v12, v9, v11

    and-int/lit8 v13, v12, 0x1

    int-to-float v13, v13

    const v14, 0x40accccd    # 5.4f

    mul-float/2addr v13, v14

    add-float/2addr v13, v5

    .line 190
    invoke-virtual {v2, v13}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    move-result-object v13

    shr-int/lit8 v14, v12, 0x1

    and-int/2addr v14, v6

    int-to-float v14, v14

    const v15, 0x3f9c28f6    # 1.22f

    mul-float/2addr v14, v15

    invoke-virtual {v13, v14}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    move-result-object v13

    const v14, 0x3f828f5c    # 1.02f

    sub-float v14, v8, v14

    shr-int/lit8 v12, v12, 0x2

    int-to-float v12, v12

    const v15, 0x40028f5c    # 2.04f

    mul-float/2addr v12, v15

    add-float/2addr v14, v12

    .line 191
    invoke-virtual {v13, v14}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 192
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x3

    goto :goto_0

    .line 195
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 196
    new-array v1, v6, [I

    .line 197
    invoke-static {v6, v1, v3}, Landroid/opengl/GLES30;->glGenVertexArrays(I[II)V

    aget v1, v1, v3

    iput v1, v0, Lcom/vino/car3dwall/Renderer;->beamVao:I

    .line 198
    invoke-static {v1}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    const v1, 0x8892

    .line 199
    invoke-static {v1, v2}, Lcom/vino/car3dwall/GL;->buffer(ILjava/nio/ByteBuffer;)I

    move-result v2

    iput v2, v0, Lcom/vino/car3dwall/Renderer;->beamVbo:I

    .line 200
    invoke-static {v3}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/16 v9, 0x1406

    const/16 v17, 0x18

    move/from16 v11, v17

    invoke-static/range {v7 .. v12}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 201
    invoke-static {v6}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/16 v16, 0x0

    const/16 v18, 0xc

    const/4 v13, 0x1

    const/4 v14, 0x3

    const/16 v15, 0x1406

    invoke-static/range {v13 .. v18}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 202
    invoke-static {v3}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    invoke-static {v1, v3}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    return-void
.end method

.method private uploadVehicle()V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 123
    new-instance v1, Lcom/vino/car3dwall/BodyMotion;

    iget-object v2, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-boolean v3, v0, Lcom/vino/car3dwall/Renderer;->night:Z

    invoke-direct {v1, v2, v3}, Lcom/vino/car3dwall/BodyMotion;-><init>(Lcom/vino/car3dwall/VehicleProfile;Z)V

    iput-object v1, v0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    .line 124
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->source:Lcom/vino/car3dwall/VehicleSource;

    sget-object v2, Lcom/vino/car3dwall/VehicleAsset;->SHADOW:Lcom/vino/car3dwall/VehicleAsset;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Lcom/vino/car3dwall/VehicleSource;->open(Lcom/vino/car3dwall/VehicleAsset;I)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Assets;->buffer(Ljava/io/InputStream;)Ljava/nio/ByteBuffer;

    move-result-object v9

    const v4, 0x8229

    const/16 v5, 0x1903

    const/16 v6, 0x1401

    const/16 v7, 0x1f4

    const/16 v8, 0x12c

    invoke-static/range {v4 .. v9}, Lcom/vino/car3dwall/GL;->data(IIIIILjava/nio/ByteBuffer;)I

    move-result v1

    iput v1, v0, Lcom/vino/car3dwall/Renderer;->shade:I

    .line 125
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v1, v1, Lcom/vino/car3dwall/VehicleProfile;->maps:I

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/vino/car3dwall/Renderer;->maps:[I

    .line 126
    invoke-static {}, Lcom/vino/car3dwall/Renderer;->mapFilter()F

    move-result v1

    move v2, v3

    .line 127
    :goto_0
    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->maps:[I

    array-length v5, v4

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    if-ge v2, v5, :cond_1

    .line 128
    iget-object v5, v0, Lcom/vino/car3dwall/Renderer;->source:Lcom/vino/car3dwall/VehicleSource;

    sget-object v8, Lcom/vino/car3dwall/VehicleAsset;->MAP:Lcom/vino/car3dwall/VehicleAsset;

    invoke-interface {v5, v8, v2}, Lcom/vino/car3dwall/VehicleSource;->open(Lcom/vino/car3dwall/VehicleAsset;I)Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Lcom/vino/car3dwall/Assets;->image(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-static {v5, v7, v7}, Lcom/vino/car3dwall/GL;->bitmap(Landroid/graphics/Bitmap;ZZ)I

    move-result v5

    aput v5, v4, v2

    .line 129
    const-string v4, "vehicle map"

    invoke-static {v4}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    cmpl-float v4, v1, v6

    if-lez v4, :cond_0

    const/16 v4, 0xde1

    const v5, 0x84fe

    .line 130
    invoke-static {v4, v5, v1}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 132
    :cond_1
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->source:Lcom/vino/car3dwall/VehicleSource;

    sget-object v2, Lcom/vino/car3dwall/VehicleAsset;->GEOMETRY:Lcom/vino/car3dwall/VehicleAsset;

    invoke-interface {v1, v2, v3}, Lcom/vino/car3dwall/VehicleSource;->open(Lcom/vino/car3dwall/VehicleAsset;I)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Assets;->buffer(Ljava/io/InputStream;)Ljava/nio/ByteBuffer;

    move-result-object v1

    const v2, 0x8892

    invoke-static {v2, v1}, Lcom/vino/car3dwall/GL;->buffer(ILjava/nio/ByteBuffer;)I

    move-result v1

    iput v1, v0, Lcom/vino/car3dwall/Renderer;->buffer:I

    .line 133
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/vino/car3dwall/Renderer;->vaos:[I

    .line 134
    array-length v4, v1

    invoke-static {v4, v1, v3}, Landroid/opengl/GLES30;->glGenVertexArrays(I[II)V

    move v1, v3

    .line 135
    :goto_1
    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->vaos:[I

    array-length v4, v4

    const/4 v5, 0x2

    if-ge v1, v4, :cond_4

    .line 136
    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v4, v4, Lcom/vino/car3dwall/VehicleProfile;->meshes:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;

    .line 137
    iget-object v8, v0, Lcom/vino/car3dwall/Renderer;->vaos:[I

    aget v8, v8, v1

    invoke-static {v8}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    const v8, 0x8893

    .line 138
    iget v9, v0, Lcom/vino/car3dwall/Renderer;->buffer:I

    invoke-static {v8, v9}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 139
    invoke-static {v3}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 140
    iget v14, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->stride:I

    iget v15, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->pos:I

    const/4 v10, 0x0

    const/4 v11, 0x3

    const/16 v12, 0x1406

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 141
    invoke-static {v7}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 142
    iget v8, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->stride:I

    iget v9, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->norm:I

    const/16 v16, 0x1

    const/16 v17, 0x3

    const/16 v18, 0x1400

    const/16 v19, 0x1

    move/from16 v20, v8

    move/from16 v21, v9

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 143
    iget v8, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->uvType:I

    if-eqz v8, :cond_3

    .line 144
    invoke-static {v5}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 145
    iget v11, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->uvType:I

    iget v5, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->uvType:I

    const/16 v8, 0x1406

    if-eq v5, v8, :cond_2

    move v12, v7

    goto :goto_2

    :cond_2
    move v12, v3

    :goto_2
    iget v13, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->stride:I

    iget v14, v4, Lcom/vino/car3dwall/VehicleProfile$Mesh;->uv:I

    const/4 v9, 0x2

    const/4 v10, 0x2

    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 148
    :cond_4
    invoke-static {v3}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 149
    invoke-static {v2, v3}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 150
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v1}, Lcom/vino/car3dwall/GL$Program;->use()V

    .line 151
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    const-string v4, "wheels"

    invoke-virtual {v1, v4}, Lcom/vino/car3dwall/GL$Program;->u(Ljava/lang/String;)I

    move-result v1

    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v4, v4, Lcom/vino/car3dwall/VehicleProfile;->wheels:[F

    const/4 v8, 0x4

    invoke-static {v1, v8, v4, v3}, Landroid/opengl/GLES30;->glUniform2fv(II[FI)V

    .line 152
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile;->lights:Lcom/vino/car3dwall/VehicleProfile$Lights;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile$Lights;->halos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-boolean v4, v0, Lcom/vino/car3dwall/Renderer;->hanDmiRearLampTest:Z

    if-eqz v4, :cond_5

    sget-object v4, Lcom/vino/car3dwall/Renderer;->HAN_REAR_LIGHTS:[[F

    array-length v4, v4

    mul-int/2addr v4, v5

    goto :goto_3

    :cond_5
    move v4, v3

    :goto_3
    add-int/2addr v1, v4

    iput v1, v0, Lcom/vino/car3dwall/Renderer;->haloCount:I

    mul-int/lit8 v1, v1, 0x2c

    .line 153
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    .line 154
    iget-object v4, v0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v4, v4, Lcom/vino/car3dwall/VehicleProfile;->lights:Lcom/vino/car3dwall/VehicleProfile$Lights;

    iget-object v4, v4, Lcom/vino/car3dwall/VehicleProfile$Lights;->halos:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/vino/car3dwall/VehicleProfile$Halo;

    .line 155
    iget-object v11, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->pos:[F

    aget v11, v11, v3

    invoke-virtual {v1, v11}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget-object v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->pos:[F

    aget v12, v12, v7

    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget-object v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->pos:[F

    aget v12, v12, v5

    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->size:F

    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget-object v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->turnPos:[F

    aget v12, v12, v3

    .line 156
    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget-object v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->turnPos:[F

    aget v12, v12, v7

    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget-object v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->turnPos:[F

    aget v12, v12, v5

    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->turnMask:I

    int-to-float v12, v12

    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->kind:I

    int-to-float v12, v12

    .line 157
    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    iget v12, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->side:I

    int-to-float v12, v12

    invoke-virtual {v11, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    const-string v12, "trunk"

    iget-object v9, v9, Lcom/vino/car3dwall/VehicleProfile$Halo;->parent:Ljava/lang/String;

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    move v10, v6

    :cond_6
    invoke-virtual {v11, v10}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    goto :goto_4

    .line 159
    :cond_7
    iget-boolean v4, v0, Lcom/vino/car3dwall/Renderer;->hanDmiRearLampTest:Z

    if-eqz v4, :cond_9

    sget-object v4, Lcom/vino/car3dwall/Renderer;->HAN_REAR_LIGHTS:[[F

    array-length v6, v4

    move v9, v3

    :goto_5
    if-ge v9, v6, :cond_9

    aget-object v11, v4, v9

    const/4 v12, -0x1

    :goto_6
    if-gt v12, v7, :cond_8

    .line 160
    aget v13, v11, v5

    int-to-float v14, v12

    mul-float/2addr v13, v14

    .line 161
    aget v15, v11, v3

    invoke-virtual {v1, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v15

    aget v5, v11, v7

    invoke-virtual {v15, v5}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    const/4 v15, 0x3

    aget v15, v11, v15

    invoke-virtual {v5, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    aget v15, v11, v3

    .line 162
    invoke-virtual {v5, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    aget v15, v11, v7

    invoke-virtual {v5, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    aget v13, v11, v8

    invoke-virtual {v5, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v5

    const/4 v13, 0x5

    aget v13, v11, v13

    invoke-virtual {v5, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    add-int/lit8 v12, v12, 0x2

    const/4 v5, 0x2

    goto :goto_6

    :cond_8
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x2

    goto :goto_5

    .line 164
    :cond_9
    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    .line 165
    new-array v4, v7, [I

    .line 166
    invoke-static {v7, v4, v3}, Landroid/opengl/GLES30;->glGenVertexArrays(I[II)V

    aget v5, v4, v3

    iput v5, v0, Lcom/vino/car3dwall/Renderer;->haloVao:I

    .line 167
    invoke-static {v5}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 168
    invoke-static {v7, v4, v3}, Landroid/opengl/GLES30;->glGenBuffers(I[II)V

    aget v4, v4, v3

    iput v4, v0, Lcom/vino/car3dwall/Renderer;->haloVbo:I

    .line 169
    invoke-static {v2, v4}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 170
    iget v4, v0, Lcom/vino/car3dwall/Renderer;->haloCount:I

    mul-int/lit8 v4, v4, 0x2c

    const v5, 0x88e4

    invoke-static {v2, v4, v1, v5}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    .line 171
    invoke-static {v3}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/16 v12, 0x2c

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/16 v10, 0x1406

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 172
    invoke-static {v7}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/16 v21, 0x2c

    const/16 v22, 0x10

    const/16 v17, 0x1

    const/16 v18, 0x4

    const/16 v19, 0x1406

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    const/4 v1, 0x2

    .line 173
    invoke-static {v1}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    const/16 v8, 0x2c

    const/16 v9, 0x20

    const/4 v4, 0x2

    const/4 v5, 0x3

    const/16 v6, 0x1406

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 174
    invoke-static {v3}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 175
    invoke-static {v2, v3}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 176
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Renderer;->uploadBeams()V

    .line 177
    const-string v1, "vehicle"

    invoke-static {v1}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method afterSwap(JJIZ)V
    .locals 15

    move-object v0, p0

    .line 612
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->balancedSnow()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    if-eqz p6, :cond_1

    .line 615
    iget-boolean v1, v0, Lcom/vino/car3dwall/Renderer;->cached:Z

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Lcom/vino/car3dwall/Renderer;->lastCompact:Z

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    iget v2, v0, Lcom/vino/car3dwall/Renderer;->cover:F

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v0, Lcom/vino/car3dwall/Renderer;->targetCover:I

    invoke-virtual {v1, v2, v3}, Lcom/vino/car3dwall/SnowBudget;->ready(II)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget v1, v1, Lcom/vino/car3dwall/Desk;->theme:I

    iget v2, v0, Lcom/vino/car3dwall/Renderer;->theme:I

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->night:Z

    iget-boolean v2, v0, Lcom/vino/car3dwall/Renderer;->night:Z

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->hd:Z

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    .line 617
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/vino/car3dwall/Weather;->spareTime(J)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 618
    invoke-direct {p0, v1}, Lcom/vino/car3dwall/Renderer;->drawScene(Z)V

    .line 619
    invoke-static {}, Landroid/opengl/GLES30;->glFlush()V

    .line 620
    iget-wide v1, v0, Lcom/vino/car3dwall/Renderer;->sceneUs:J

    iput-wide v1, v0, Lcom/vino/car3dwall/Renderer;->frostUs:J

    .line 621
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    invoke-virtual {v1}, Lcom/vino/car3dwall/SnowBudget;->prepared()V

    .line 623
    :cond_1
    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Weather;->frozen()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    invoke-virtual {v1}, Lcom/vino/car3dwall/SnowBudget;->interrupt()V

    return-void

    .line 624
    :cond_2
    iget-object v2, v0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    invoke-virtual {v1}, Lcom/vino/car3dwall/Weather;->fresh()Z

    move-result v7

    iget-object v1, v0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    iget-wide v8, v1, Lcom/vino/car3dwall/Weather;->particleUs:J

    iget-wide v10, v0, Lcom/vino/car3dwall/Renderer;->sceneUs:J

    iget-wide v12, v0, Lcom/vino/car3dwall/Renderer;->frostUs:J

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move/from16 v14, p5

    invoke-virtual/range {v2 .. v14}, Lcom/vino/car3dwall/SnowBudget;->record(JJZJJJI)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 625
    const-string v2, "HanRender"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method background(ZZ)V
    .locals 3

    .line 313
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->width:I

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->height:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 314
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->drawSky()V

    if-eqz p2, :cond_1

    .line 315
    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p2, p2, Lcom/vino/car3dwall/Desk;->unlocked:Z

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p2, p2, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p2, p2, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p2, p2, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object p2, p2, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-eqz p2, :cond_1

    :cond_0
    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->hud:Lcom/vino/car3dwall/Hud;

    iget v0, p0, Lcom/vino/car3dwall/Renderer;->width:I

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->height:I

    invoke-virtual {p2, v0, v1, p1, v2}, Lcom/vino/car3dwall/Hud;->draw(IIZZ)V

    :cond_1
    return-void
.end method

.method close()V
    .locals 3

    .line 226
    invoke-virtual {p0}, Lcom/vino/car3dwall/Renderer;->releaseModel()V

    .line 227
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->hud:Lcom/vino/car3dwall/Hud;

    invoke-virtual {v0}, Lcom/vino/car3dwall/Hud;->close()V

    .line 228
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->sky:Lcom/vino/car3dwall/GL$Program;

    invoke-virtual {v0}, Lcom/vino/car3dwall/GL$Program;->close()V

    .line 229
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->backdrop:I

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    return-void
.end method

.method frameKiB()I
    .locals 2

    .line 298
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->frameW:I

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->frameH:I

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x8

    div-int/lit16 v0, v0, 0x400

    return v0
.end method

.method isNight()Z
    .locals 1

    .line 300
    iget-boolean v0, p0, Lcom/vino/car3dwall/Renderer;->night:Z

    return v0
.end method

.method pause()V
    .locals 2

    .line 307
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/MotionQuality;->begin(Z)V

    .line 308
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->balancedSnow()Z

    move-result v0

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/vino/car3dwall/Renderer;->cached:Z

    .line 309
    :cond_0
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    invoke-virtual {v0}, Lcom/vino/car3dwall/SnowBudget;->reset()V

    .line 310
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/vino/car3dwall/Weather;->pause()V

    :cond_1
    return-void
.end method

.method presented(J)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->hud:Lcom/vino/car3dwall/Hud;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/Hud;->presented(J)V

    return-void
.end method

.method releaseModel()V
    .locals 9

    const/4 v0, 0x0

    .line 207
    invoke-static {}, Lcom/vino/car3dwall/GL;->unbind()V

    .line 208
    invoke-static {v0}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 209
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->vaos:[I

    if-eqz v1, :cond_0

    array-length v2, v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES30;->glDeleteVertexArrays(I[II)V

    .line 210
    :cond_0
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->haloVao:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES30;->glDeleteVertexArrays(I[II)V

    .line 211
    :cond_1
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->beamVao:I

    if-eqz v1, :cond_2

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES30;->glDeleteVertexArrays(I[II)V

    .line 212
    :cond_2
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->buffer:I

    iget v3, p0, Lcom/vino/car3dwall/Renderer;->haloVbo:I

    iget v4, p0, Lcom/vino/car3dwall/Renderer;->beamVbo:I

    filled-new-array {v1, v3, v4}, [I

    move-result-object v1

    const/4 v3, 0x3

    invoke-static {v3, v1, v0}, Landroid/opengl/GLES30;->glDeleteBuffers(I[II)V

    .line 213
    iput v0, p0, Lcom/vino/car3dwall/Renderer;->beamVbo:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->beamVao:I

    .line 214
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES30;->glDeleteFramebuffers(I[II)V

    .line 215
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/vino/car3dwall/Weather;->close()V

    .line 216
    :cond_3
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->maps:[I

    if-eqz v1, :cond_4

    array-length v4, v1

    invoke-static {v4, v1, v0}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 217
    :cond_4
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    aget v4, v1, v2

    const/4 v5, 0x2

    aget v1, v1, v5

    iget v6, p0, Lcom/vino/car3dwall/Renderer;->environment:I

    iget v7, p0, Lcom/vino/car3dwall/Renderer;->shade:I

    iget v8, p0, Lcom/vino/car3dwall/Renderer;->plateMap:I

    filled-new-array {v4, v1, v6, v7, v8}, [I

    move-result-object v1

    const/4 v4, 0x5

    invoke-static {v4, v1, v0}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    const/4 v1, 0x7

    .line 218
    new-array v6, v1, [Lcom/vino/car3dwall/GL$Program;

    iget-object v7, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    aput-object v7, v6, v0

    iget-object v7, p0, Lcom/vino/car3dwall/Renderer;->glass:Lcom/vino/car3dwall/GL$Program;

    aput-object v7, v6, v2

    iget-object v7, p0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    aput-object v7, v6, v5

    iget-object v7, p0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    aput-object v7, v6, v3

    const/4 v3, 0x4

    iget-object v7, p0, Lcom/vino/car3dwall/Renderer;->resolve:Lcom/vino/car3dwall/GL$Program;

    aput-object v7, v6, v3

    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    aput-object v3, v6, v4

    const/4 v3, 0x6

    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    aput-object v4, v6, v3

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_6

    aget-object v4, v6, v3

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/vino/car3dwall/GL$Program;->close()V

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    .line 219
    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->resolve:Lcom/vino/car3dwall/GL$Program;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->glass:Lcom/vino/car3dwall/GL$Program;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    .line 220
    iget-object v3, p0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    invoke-virtual {v3}, Lcom/vino/car3dwall/SnowBudget;->reset()V

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->maps:[I

    iput-object v1, p0, Lcom/vino/car3dwall/Renderer;->vaos:[I

    .line 221
    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->haloCount:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->haloVbo:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->haloVao:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->plateMap:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->shade:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->environment:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->buffer:I

    aput v0, v1, v5

    aput v0, v1, v2

    aput v0, v1, v0

    .line 222
    iput v0, p0, Lcom/vino/car3dwall/Renderer;->writtenH:I

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    iput-boolean v0, p0, Lcom/vino/car3dwall/Renderer;->lastCompact:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Renderer;->cached:Z

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    invoke-virtual {v1, v0}, Lcom/vino/car3dwall/MotionQuality;->begin(Z)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/vino/car3dwall/Renderer;->cover:F

    return-void
.end method

.method render(ZZZZJJIZ)Z
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v6, p0

    move/from16 v7, p2

    move-object v0, p0

    move-wide/from16 v1, p5

    move-wide/from16 v3, p7

    move/from16 v5, p9

    .line 542
    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Renderer;->updateOptions(JJI)V

    .line 543
    iget-object v0, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BodyMotion;->blink:Z

    .line 544
    iget-object v1, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v1, v1, Lcom/vino/car3dwall/BodyMotion;->brakeLit:Z

    .line 545
    iget-object v2, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v2, v2, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    .line 546
    iget-object v3, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v4, v6, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v4, v4, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    iget-boolean v5, v6, Lcom/vino/car3dwall/Renderer;->night:Z

    move-wide/from16 v9, p5

    invoke-virtual {v3, v4, v5, v9, v10}, Lcom/vino/car3dwall/BodyMotion;->step(Lcom/vino/car3dwall/CarState;ZJ)Z

    move-result v3

    .line 548
    iget-object v4, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v4, v4, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    const/4 v5, 0x0

    if-eq v2, v4, :cond_0

    iget-object v4, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v4, v4, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    invoke-virtual {v4, v2}, Lcom/vino/car3dwall/CarState;->sameReadings(Lcom/vino/car3dwall/CarState;)Z

    move-result v4

    if-nez v4, :cond_0

    iput-boolean v5, v6, Lcom/vino/car3dwall/Renderer;->cached:Z

    :cond_0
    if-nez v3, :cond_2

    .line 550
    iget v2, v2, Lcom/vino/car3dwall/CarState;->lamps:I

    iget-object v4, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v4, v4, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    iget v4, v4, Lcom/vino/car3dwall/CarState;->lamps:I

    if-ne v2, v4, :cond_2

    iget-object v2, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v2, v2, Lcom/vino/car3dwall/BodyMotion;->brakeLit:Z

    if-ne v1, v2, :cond_2

    iget-object v1, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v1, v1, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    iget-boolean v1, v1, Lcom/vino/car3dwall/CarState;->left:Z

    if-nez v1, :cond_1

    iget-object v1, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v1, v1, Lcom/vino/car3dwall/BodyMotion;->state:Lcom/vino/car3dwall/CarState;

    iget-boolean v1, v1, Lcom/vino/car3dwall/CarState;->right:Z

    if-eqz v1, :cond_3

    :cond_1
    iget-object v1, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v1, v1, Lcom/vino/car3dwall/BodyMotion;->blink:Z

    if-eq v0, v1, :cond_3

    .line 551
    :cond_2
    iput-boolean v5, v6, Lcom/vino/car3dwall/Renderer;->cached:Z

    .line 552
    :cond_3
    iget-object v0, v6, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    move/from16 v1, p3

    invoke-virtual {v0, v7, v1}, Lcom/vino/car3dwall/MotionQuality;->begin(ZZ)V

    .line 553
    iget-object v0, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BodyMotion;->exposed:Z

    const/4 v1, 0x1

    if-nez v0, :cond_5

    if-eqz v3, :cond_5

    move v2, v5

    :goto_0
    const/16 v4, 0xa

    if-ge v2, v4, :cond_5

    .line 554
    iget-object v4, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v4, v4, Lcom/vino/car3dwall/BodyMotion;->goal:[F

    aget v4, v4, v2

    const/4 v8, 0x0

    cmpl-float v4, v4, v8

    if-lez v4, :cond_4

    move v4, v1

    goto :goto_1

    :cond_4
    move v4, v5

    :goto_1
    or-int/2addr v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 555
    :cond_5
    iget-object v2, v6, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    invoke-virtual {v2, v0}, Lcom/vino/car3dwall/MotionQuality;->compact(Z)Z

    move-result v0

    const-wide/16 v11, 0x0

    .line 556
    iput-wide v11, v6, Lcom/vino/car3dwall/Renderer;->frostUs:J

    iput-wide v11, v6, Lcom/vino/car3dwall/Renderer;->sceneUs:J

    .line 557
    iget-boolean v2, v6, Lcom/vino/car3dwall/Renderer;->cached:Z

    if-eqz v2, :cond_7

    if-eqz p4, :cond_7

    if-eqz v7, :cond_6

    goto :goto_2

    :cond_6
    move v2, v5

    goto :goto_3

    :cond_7
    :goto_2
    move v2, v1

    .line 559
    :goto_3
    iget v4, v6, Lcom/vino/car3dwall/Renderer;->cover:F

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 562
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->balancedSnow()Z

    move-result v8

    if-eqz v8, :cond_9

    iget-object v8, v6, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    iget v12, v6, Lcom/vino/car3dwall/Renderer;->targetCover:I

    move-wide/from16 v9, p5

    move v11, v4

    move v13, v2

    invoke-virtual/range {v8 .. v13}, Lcom/vino/car3dwall/SnowBudget;->inline(JIIZ)Z

    move-result v8

    if-eqz v8, :cond_8

    goto :goto_4

    :cond_8
    move v4, v2

    goto :goto_6

    .line 563
    :cond_9
    :goto_4
    iget v8, v6, Lcom/vino/car3dwall/Renderer;->targetCover:I

    if-eq v4, v8, :cond_a

    move v4, v1

    goto :goto_5

    :cond_a
    move v4, v5

    :goto_5
    or-int/2addr v4, v2

    :goto_6
    if-eqz v4, :cond_d

    .line 566
    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Renderer;->drawScene(Z)V

    if-nez v2, :cond_b

    .line 567
    iget-wide v8, v6, Lcom/vino/car3dwall/Renderer;->sceneUs:J

    iput-wide v8, v6, Lcom/vino/car3dwall/Renderer;->frostUs:J

    :cond_b
    if-nez p1, :cond_c

    if-nez v3, :cond_c

    if-nez v7, :cond_c

    move v5, v1

    .line 568
    :cond_c
    iput-boolean v5, v6, Lcom/vino/car3dwall/Renderer;->cached:Z

    .line 570
    :cond_d
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->resolveFrame()V

    .line 571
    iget-object v0, v6, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v0, :cond_e

    iget-object v2, v6, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget-object v4, v6, Lcom/vino/car3dwall/Renderer;->body:Lcom/vino/car3dwall/BodyMotion;

    iget-object v5, v6, Lcom/vino/car3dwall/Renderer;->target:[I

    aget v1, v5, v1

    iget v5, v6, Lcom/vino/car3dwall/Renderer;->width:I

    iget v7, v6, Lcom/vino/car3dwall/Renderer;->height:I

    iget v8, v6, Lcom/vino/car3dwall/Renderer;->writtenW:I

    int-to-float v8, v8

    iget v9, v6, Lcom/vino/car3dwall/Renderer;->frameW:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    iget v9, v6, Lcom/vino/car3dwall/Renderer;->writtenH:I

    int-to-float v9, v9

    iget v10, v6, Lcom/vino/car3dwall/Renderer;->frameH:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    move-object p1, v0

    move-object/from16 p2, v2

    move-object/from16 p3, v4

    move/from16 p4, v1

    move/from16 p5, v5

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    invoke-virtual/range {p1 .. p8}, Lcom/vino/car3dwall/Weather;->draw(Lcom/vino/car3dwall/Orbit;Lcom/vino/car3dwall/BodyMotion;IIIFF)V

    .line 572
    :cond_e
    iget-object v8, v6, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v9, v6, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v10, v6, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    iget v11, v6, Lcom/vino/car3dwall/Renderer;->width:I

    iget v12, v6, Lcom/vino/car3dwall/Renderer;->height:I

    invoke-static/range {v8 .. v12}, Lcom/vino/car3dwall/TyreProjection;->update(Lcom/vino/car3dwall/Desk;Lcom/vino/car3dwall/VehicleProfile;Lcom/vino/car3dwall/Orbit;II)V

    iget-object v0, v6, Lcom/vino/car3dwall/Renderer;->hud:Lcom/vino/car3dwall/Hud;

    iget v1, v6, Lcom/vino/car3dwall/Renderer;->width:I

    iget v2, v6, Lcom/vino/car3dwall/Renderer;->height:I

    iget-object v4, v6, Lcom/vino/car3dwall/Renderer;->orbit:Lcom/vino/car3dwall/Orbit;

    invoke-virtual {v4}, Lcom/vino/car3dwall/Orbit;->labels()Z

    move-result v4

    move/from16 v5, p10

    invoke-virtual {v0, v1, v2, v5, v4}, Lcom/vino/car3dwall/Hud;->draw(IIZZ)V

    return v3
.end method

.method renderedHeight()I
    .locals 1

    .line 296
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->writtenH:I

    return v0
.end method

.method renderedWidth()I
    .locals 1

    .line 295
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    return v0
.end method

.method resize(II)Z
    .locals 8

    .line 268
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v0, v0, Lcom/vino/car3dwall/Desk;->hd:Z

    .line 269
    iget v1, p0, Lcom/vino/car3dwall/Renderer;->width:I

    const/4 v2, 0x0

    if-ne v1, p1, :cond_0

    iget v1, p0, Lcom/vino/car3dwall/Renderer;->height:I

    if-ne v1, p2, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    iget-boolean v1, v1, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    if-ne v1, v0, :cond_0

    return v2

    .line 270
    :cond_0
    iput p1, p0, Lcom/vino/car3dwall/Renderer;->width:I

    iput p2, p0, Lcom/vino/car3dwall/Renderer;->height:I

    iput-boolean v2, p0, Lcom/vino/car3dwall/Renderer;->cached:Z

    iget-object v1, p0, Lcom/vino/car3dwall/Renderer;->snow:Lcom/vino/car3dwall/SnowBudget;

    invoke-virtual {v1}, Lcom/vino/car3dwall/SnowBudget;->reset()V

    const/4 v1, 0x2

    .line 271
    new-array v1, v1, [I

    const/4 v7, 0x1

    new-array v3, v7, [I

    const/16 v4, 0xd33

    .line 272
    invoke-static {v4, v3, v2}, Landroid/opengl/GLES30;->glGetIntegerv(I[II)V

    const/16 v4, 0xd3a

    .line 273
    invoke-static {v4, v1, v2}, Landroid/opengl/GLES30;->glGetIntegerv(I[II)V

    .line 274
    iget-object v4, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    aget v5, v1, v2

    aget v6, v3, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    aget v1, v1, v7

    aget v2, v3, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v6

    move-object v1, v4

    move v2, p1

    move v3, p2

    move v4, v5

    move v5, v6

    move v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/vino/car3dwall/MotionQuality;->configure(IIIIZ)V

    .line 275
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    invoke-virtual {p1}, Lcom/vino/car3dwall/MotionQuality;->maxWidth()I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Renderer;->frameW:I

    .line 276
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    invoke-virtual {p1}, Lcom/vino/car3dwall/MotionQuality;->maxHeight()I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Renderer;->frameH:I

    .line 277
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_1

    const-string p2, "HD"

    goto :goto_0

    :cond_1
    const-string p2, "Balanced"

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " render="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/vino/car3dwall/Renderer;->frameW:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "x"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/vino/car3dwall/Renderer;->frameH:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HanRender"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    iget p1, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->allocateFrame()V

    :cond_2
    return v7
.end method

.method scene()I
    .locals 1

    .line 299
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->theme:I

    return v0
.end method

.method showSwitch(ZLcom/vino/car3dwall/VehicleEntry;)V
    .locals 3

    .line 629
    iget v0, p0, Lcom/vino/car3dwall/Renderer;->writtenW:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->resolveFrame()V

    goto :goto_0

    .line 630
    :cond_0
    invoke-virtual {p0, p1, v1}, Lcom/vino/car3dwall/Renderer;->background(ZZ)V

    .line 631
    :goto_0
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->hud:Lcom/vino/car3dwall/Hud;

    iput-object p2, v0, Lcom/vino/car3dwall/Hud;->loading:Lcom/vino/car3dwall/VehicleEntry;

    .line 632
    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->hud:Lcom/vino/car3dwall/Hud;

    iget v0, p0, Lcom/vino/car3dwall/Renderer;->width:I

    iget v2, p0, Lcom/vino/car3dwall/Renderer;->height:I

    invoke-virtual {p2, v0, v2, p1, v1}, Lcom/vino/car3dwall/Hud;->draw(IIZZ)V

    return-void
.end method

.method upload(Lcom/vino/car3dwall/VehicleSource;Lcom/vino/car3dwall/VehicleProfile;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->source:Lcom/vino/car3dwall/VehicleSource;

    .line 73
    iput-object p2, p0, Lcom/vino/car3dwall/Renderer;->profile:Lcom/vino/car3dwall/VehicleProfile;

    .line 74
    const-string p1, "han-dmi-2023"

    iget-object p2, p2, Lcom/vino/car3dwall/VehicleProfile;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/vino/car3dwall/Renderer;->hanDmiRearLampTest:Z

    .line 75
    new-instance p1, Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    const-string v0, "beam"

    invoke-direct {p1, p2, v0, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->beam:Lcom/vino/car3dwall/GL$Program;

    .line 76
    new-instance p1, Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    const-string v0, "glow"

    invoke-direct {p1, p2, v0, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->glow:Lcom/vino/car3dwall/GL$Program;

    .line 77
    new-instance p1, Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    const-string v0, "pbr"

    const-string v1, "car"

    invoke-direct {p1, p2, v1, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->paint:Lcom/vino/car3dwall/GL$Program;

    .line 78
    new-instance p1, Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    const-string v0, "glass"

    invoke-direct {p1, p2, v1, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->glass:Lcom/vino/car3dwall/GL$Program;

    .line 79
    new-instance p1, Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    const-string v0, "shadow"

    const-string v1, "quad"

    invoke-direct {p1, p2, v1, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->shadow:Lcom/vino/car3dwall/GL$Program;

    .line 80
    new-instance p1, Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    const-string v0, "plate"

    invoke-direct {p1, p2, v1, v0}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->plate:Lcom/vino/car3dwall/GL$Program;

    .line 81
    new-instance p1, Lcom/vino/car3dwall/GL$Program;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    const-string v0, "screen"

    const-string v1, "resolve"

    invoke-direct {p1, p2, v0, v1}, Lcom/vino/car3dwall/GL$Program;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->resolve:Lcom/vino/car3dwall/GL$Program;

    const/16 v6, 0x200

    .line 82
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->reflection()Ljava/nio/ByteBuffer;

    move-result-object v7

    const v2, 0x881a

    const/16 v3, 0x1908

    const/16 v4, 0x140b

    const/16 v5, 0x180

    invoke-static/range {v2 .. v7}, Lcom/vino/car3dwall/GL;->data(IIIIILjava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Renderer;->environment:I

    .line 83
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->plate:Ljava/lang/String;

    iput-object p1, p0, Lcom/vino/car3dwall/Renderer;->number:Ljava/lang/String;

    iget-object p2, p0, Lcom/vino/car3dwall/Renderer;->assets:Landroid/content/res/AssetManager;

    invoke-static {p2, p1}, Lcom/vino/car3dwall/Hud;->plate(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/vino/car3dwall/GL;->bitmap(Landroid/graphics/Bitmap;ZZ)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Renderer;->plateMap:I

    .line 84
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    invoke-static {p2, p1, v0}, Landroid/opengl/GLES30;->glGenFramebuffers(I[II)V

    .line 85
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    invoke-static {v0}, Lcom/vino/car3dwall/GL;->texture(Z)I

    move-result v1

    aput v1, p1, p2

    const/16 p1, 0xde1

    const/16 p2, 0x2801

    const/16 v1, 0x2600

    .line 86
    invoke-static {p1, p2, v1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 p2, 0x2800

    .line 87
    invoke-static {p1, p2, v1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 88
    iget-object p1, p0, Lcom/vino/car3dwall/Renderer;->target:[I

    const/4 p2, 0x2

    invoke-static {v0}, Lcom/vino/car3dwall/GL;->texture(Z)I

    move-result v0

    aput v0, p1, p2

    .line 89
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->light()V

    .line 90
    const-string p1, "setup"

    invoke-static {p1}, Lcom/vino/car3dwall/Renderer;->checkUpload(Ljava/lang/String;)V

    .line 91
    :try_start_0
    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->uploadVehicle()V
    :try_end_0
    .catch Lcom/vino/car3dwall/Renderer$GpuAllocationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 93
    new-instance p2, Lcom/vino/car3dwall/VehicleLoadException;

    invoke-direct {p2, p1}, Lcom/vino/car3dwall/VehicleLoadException;-><init>(Ljava/lang/Exception;)V

    throw p2

    :catch_1
    move-exception p1

    .line 92
    throw p1
.end method

.method usedCompact()Z
    .locals 1

    .line 297
    iget-boolean v0, p0, Lcom/vino/car3dwall/Renderer;->lastCompact:Z

    return v0
.end method

.method weatherActive()Z
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/vino/car3dwall/Weather;->frozen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method weatherDue(JJ)Z
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->budget:Lcom/vino/car3dwall/MotionQuality;

    iget-boolean v0, v0, Lcom/vino/car3dwall/MotionQuality;->hd:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/vino/car3dwall/Renderer;->weather:Lcom/vino/car3dwall/Weather;

    invoke-direct {p0}, Lcom/vino/car3dwall/Renderer;->balancedSnow()Z

    move-result v1

    if-eqz v1, :cond_0

    move-wide p1, p3

    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/Weather;->due(J)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
