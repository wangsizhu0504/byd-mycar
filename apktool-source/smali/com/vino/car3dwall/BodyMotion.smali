.class final Lcom/vino/car3dwall/BodyMotion;
.super Lcom/vino/car3dwall/BodyPose;
.source "BodyMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/BodyMotion$Slice;
    }
.end annotation


# instance fields
.field final identity:[F

.field private final motions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/vino/car3dwall/VehicleProfile$Motion;",
            ">;"
        }
    .end annotation
.end field

.field final sections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/vino/car3dwall/BodyMotion$Slice;",
            ">;>;"
        }
    .end annotation
.end field

.field final transforms:[[F

.field private final trunkMotion:I


# direct methods
.method constructor <init>(Lcom/vino/car3dwall/VehicleProfile;Z)V
    .locals 6

    .line 17
    invoke-direct {p0}, Lcom/vino/car3dwall/BodyPose;-><init>()V

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/BodyMotion;->sections:Ljava/util/List;

    const/16 v0, 0x10

    .line 15
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/vino/car3dwall/BodyMotion;->identity:[F

    const/4 v2, 0x0

    .line 18
    invoke-static {v1, v2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 19
    iget-object v1, p0, Lcom/vino/car3dwall/BodyMotion;->value:[F

    iget-object v3, p0, Lcom/vino/car3dwall/BodyMotion;->goal:[F

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const/16 v4, 0xa

    aput p2, v3, v4

    aput p2, v1, v4

    .line 20
    iget-object p2, p1, Lcom/vino/car3dwall/VehicleProfile;->motions:Ljava/util/List;

    iput-object p2, p0, Lcom/vino/car3dwall/BodyMotion;->motions:Ljava/util/List;

    .line 21
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v3, 0x1

    aput v0, v1, v3

    aput p2, v1, v2

    sget-object p2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {p2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[F

    iput-object p2, p0, Lcom/vino/car3dwall/BodyMotion;->transforms:[[F

    move p2, v2

    .line 23
    :goto_1
    iget-object v0, p1, Lcom/vino/car3dwall/VehicleProfile;->meshes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BodyMotion;->sections:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    move p2, v2

    .line 24
    :goto_2
    iget-object v0, p0, Lcom/vino/car3dwall/BodyMotion;->motions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_4

    .line 25
    iget-object v0, p0, Lcom/vino/car3dwall/BodyMotion;->motions:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vino/car3dwall/VehicleProfile$Motion;

    .line 26
    iget-object v1, p0, Lcom/vino/car3dwall/BodyMotion;->transforms:[[F

    aget-object v1, v1, p2

    invoke-static {v1, v2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 27
    const-string v1, "Trunk"

    iget-object v3, v0, Lcom/vino/car3dwall/VehicleProfile$Motion;->key:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move p1, p2

    .line 28
    :cond_2
    iget-object v0, v0, Lcom/vino/car3dwall/VehicleProfile$Motion;->slices:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/vino/car3dwall/VehicleProfile$Slice;

    .line 29
    iget-object v3, p0, Lcom/vino/car3dwall/BodyMotion;->sections:Ljava/util/List;

    iget v4, v1, Lcom/vino/car3dwall/VehicleProfile$Slice;->mesh:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    new-instance v4, Lcom/vino/car3dwall/BodyMotion$Slice;

    iget v5, v1, Lcom/vino/car3dwall/VehicleProfile$Slice;->start:I

    iget v1, v1, Lcom/vino/car3dwall/VehicleProfile$Slice;->count:I

    invoke-direct {v4, p2, v5, v1}, Lcom/vino/car3dwall/BodyMotion$Slice;-><init>(III)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 32
    :cond_4
    iput p1, p0, Lcom/vino/car3dwall/BodyMotion;->trunkMotion:I

    .line 33
    iget-object p1, p0, Lcom/vino/car3dwall/BodyMotion;->sections:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    new-instance v0, Lcom/vino/car3dwall/BodyMotion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/vino/car3dwall/BodyMotion$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    goto :goto_4

    :cond_5
    return-void
.end method

.method static synthetic lambda$new$0(Lcom/vino/car3dwall/BodyMotion$Slice;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/vino/car3dwall/BodyMotion$Slice;->first:I

    return p0
.end method


# virtual methods
.method partTransform(Ljava/lang/String;)[F
    .locals 1

    .line 37
    const-string v0, "trunk"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/vino/car3dwall/BodyMotion;->trunkMotion:I

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/BodyMotion;->transforms:[[F

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/vino/car3dwall/BodyMotion;->identity:[F

    :goto_0
    return-object p1
.end method

.method step(Lcom/vino/car3dwall/CarState;ZJ)Z
    .locals 10

    .line 41
    invoke-super {p0, p1, p2, p3, p4}, Lcom/vino/car3dwall/BodyPose;->step(Lcom/vino/car3dwall/CarState;ZJ)Z

    move-result p1

    const/4 p2, 0x0

    move p3, p2

    .line 42
    :goto_0
    iget-object p4, p0, Lcom/vino/car3dwall/BodyMotion;->motions:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_1

    .line 43
    iget-object p4, p0, Lcom/vino/car3dwall/BodyMotion;->motions:Ljava/util/List;

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/vino/car3dwall/VehicleProfile$Motion;

    .line 44
    iget-object v0, p0, Lcom/vino/car3dwall/BodyMotion;->transforms:[[F

    aget-object v0, v0, p3

    iget-object v7, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->pivot:[F

    .line 45
    invoke-static {v0, p2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 46
    iget-object v1, p0, Lcom/vino/car3dwall/BodyMotion;->value:[F

    iget v2, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->stateIndex:I

    aget v1, v1, v2

    .line 47
    aget v2, v7, p2

    const/4 v8, 0x1

    aget v3, v7, v8

    const/4 v9, 0x2

    aget v4, v7, v9

    invoke-static {v0, p2, v2, v3, v4}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 48
    const-string v2, "sunroof"

    iget-object v3, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 49
    iget v2, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->tilt:F

    div-float v2, v1, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 50
    iget v3, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->slide:F

    mul-float/2addr v3, v1

    iget v1, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->lift:F

    mul-float/2addr v1, v2

    const/4 v4, 0x0

    invoke-static {v0, p2, v3, v1, v4}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    .line 51
    iget v1, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->angle:F

    mul-float v3, v1, v2

    iget-object v1, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->axis:[F

    aget v4, v1, p2

    iget-object v1, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->axis:[F

    aget v5, v1, v8

    iget-object p4, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->axis:[F

    aget v6, p4, v9

    const/4 v2, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    goto :goto_1

    .line 53
    :cond_0
    iget v2, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->angle:F

    mul-float v3, v2, v1

    iget-object v1, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->axis:[F

    aget v4, v1, p2

    iget-object v1, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->axis:[F

    aget v5, v1, v8

    iget-object p4, p4, Lcom/vino/car3dwall/VehicleProfile$Motion;->axis:[F

    aget v6, p4, v9

    const/4 v2, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    .line 55
    :goto_1
    aget p4, v7, p2

    neg-float p4, p4

    aget v1, v7, v8

    neg-float v1, v1

    aget v2, v7, v9

    neg-float v2, v2

    invoke-static {v0, p2, p4, v1, v2}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    :cond_1
    return p1
.end method
