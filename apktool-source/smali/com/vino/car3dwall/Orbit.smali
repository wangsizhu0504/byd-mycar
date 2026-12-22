.class final Lcom/vino/car3dwall/Orbit;
.super Ljava/lang/Object;
.source "Orbit.java"


# static fields
.field static final DEFAULT_SCALE:F = 0.8464f

.field private static final MAX_ZOOM:F = 1.3f

.field private static final MIN_ZOOM:F = 0.65f

.field private static final PITCH_DECAY:F = 0.15f


# instance fields
.field final basis:[F

.field private cameraActive:Z

.field private dragMoved:Z

.field private exitInspection:J

.field final eye:[F

.field private flightMs:F

.field private frameTime:J

.field private fromInspection:F

.field private gliding:Z

.field private goalPitch:F

.field private goalYaw:F

.field private goalZoom:F

.field private homePitch:F

.field private homeTime:J

.field private homeYaw:F

.field private homeZoom:F

.field private inertiaFrame:Z

.field private inspecting:Z

.field private inspection:F

.field private lastMove:J

.field private lastTap:J

.field private lastX:F

.field private lastY:F

.field private lastYaw:F

.field final lens:[F

.field private moved:Z

.field private pitch:F

.field private prefs:Landroid/content/SharedPreferences;

.field private pressed:Z

.field private profile:Lcom/vino/car3dwall/VehicleProfile;

.field private final projection:[F

.field private returnPitch:F

.field private returnYaw:F

.field private returnZoom:F

.field private rotatingDrag:Z

.field private rotationFrame:Z

.field private rotationPending:Z

.field private savedPitch:F

.field private savedYaw:F

.field private savedZoom:F

.field private singleMoved:Z

.field private span:F

.field private tapX:F

.field private tapY:F

.field private travel:F

.field private final view:[F

.field final vp:[F

.field private vx:F

.field private vy:F

.field private final wheelPt:[F

.field private yaw:F

.field private yawDecay:F

.field private zoom:F


# direct methods
.method constructor <init>(Lcom/vino/car3dwall/VehicleProfile;Landroid/content/SharedPreferences;)V
    .locals 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 13
    iput v0, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    .line 17
    iput v0, p0, Lcom/vino/car3dwall/Orbit;->savedZoom:F

    const/4 v0, 0x4

    .line 26
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/vino/car3dwall/Orbit;->wheelPt:[F

    const/16 v1, 0x10

    .line 46
    new-array v2, v1, [F

    iput-object v2, p0, Lcom/vino/car3dwall/Orbit;->vp:[F

    const/16 v2, 0x9

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/vino/car3dwall/Orbit;->basis:[F

    const/4 v2, 0x3

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/vino/car3dwall/Orbit;->eye:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/vino/car3dwall/Orbit;->lens:[F

    .line 47
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/vino/car3dwall/Orbit;->view:[F

    new-array v0, v1, [F

    iput-object v0, p0, Lcom/vino/car3dwall/Orbit;->projection:[F

    .line 50
    iput-object p1, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    .line 51
    iget v0, p1, Lcom/vino/car3dwall/VehicleProfile;->yaw:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->lastYaw:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    .line 52
    iget p1, p1, Lcom/vino/car3dwall/VehicleProfile;->pitch:F

    iput p1, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    .line 53
    iget p1, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    invoke-static {p1}, Lcom/vino/car3dwall/Orbit;->normalizeYaw(F)F

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Orbit;->savedYaw:F

    .line 54
    iget p1, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    iput p1, p0, Lcom/vino/car3dwall/Orbit;->savedPitch:F

    .line 55
    invoke-virtual {p0, p2}, Lcom/vino/car3dwall/Orbit;->restore(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method private static clamp(FFF)F
    .locals 0

    .line 58
    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method private clearPose()V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v0, v0, Lcom/vino/car3dwall/VehicleProfile;->yaw:F

    invoke-static {v0}, Lcom/vino/car3dwall/Orbit;->normalizeYaw(F)F

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->savedYaw:F

    .line 98
    iget-object v0, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v0, v0, Lcom/vino/car3dwall/VehicleProfile;->pitch:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->savedPitch:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 99
    iput v0, p0, Lcom/vino/car3dwall/Orbit;->savedZoom:F

    .line 100
    iget-object v0, p0, Lcom/vino/car3dwall/Orbit;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "yaw"

    invoke-direct {p0, v1}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pitch"

    invoke-direct {p0, v1}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "zoom"

    invoke-direct {p0, v1}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private flyTo(JFFFZ)V
    .locals 2

    .line 131
    invoke-direct {p0}, Lcom/vino/car3dwall/Orbit;->stopMotion()V

    .line 132
    iget v0, p0, Lcom/vino/car3dwall/Orbit;->inspection:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->fromInspection:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    .line 133
    iput-boolean p6, p0, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    .line 134
    iput p3, p0, Lcom/vino/car3dwall/Orbit;->goalYaw:F

    .line 135
    iput p4, p0, Lcom/vino/car3dwall/Orbit;->goalPitch:F

    .line 136
    iput p5, p0, Lcom/vino/car3dwall/Orbit;->goalZoom:F

    .line 138
    iget p4, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    sub-float/2addr p3, p4

    float-to-double p3, p3

    const-wide p5, 0x4076800000000000L    # 360.0

    invoke-static {p3, p4, p5, p6}, Ljava/lang/Math;->IEEEremainder(DD)D

    move-result-wide p3

    double-to-float p3, p3

    const/high16 p4, 0x43340000    # 180.0f

    cmpl-float p4, p3, p4

    if-nez p4, :cond_0

    const/high16 p3, -0x3ccc0000    # -180.0f

    .line 140
    :cond_0
    iget p4, p0, Lcom/vino/car3dwall/Orbit;->goalYaw:F

    sub-float/2addr p4, p3

    iput p4, p0, Lcom/vino/car3dwall/Orbit;->homeYaw:F

    .line 141
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const p4, 0x40266666    # 2.6f

    mul-float/2addr p3, p4

    const/high16 p4, 0x444d0000    # 820.0f

    add-float/2addr p3, p4

    iput p3, p0, Lcom/vino/car3dwall/Orbit;->flightMs:F

    .line 142
    iget p3, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    iput p3, p0, Lcom/vino/car3dwall/Orbit;->homePitch:F

    .line 143
    iget p3, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    iput p3, p0, Lcom/vino/car3dwall/Orbit;->homeZoom:F

    .line 144
    iput-wide p1, p0, Lcom/vino/car3dwall/Orbit;->homeTime:J

    return-void
.end method

.method private static gap(Landroid/view/MotionEvent;)F
    .locals 5

    const/4 v0, 0x0

    .line 235
    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    float-to-double v3, v1

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    sub-float/2addr v0, p0

    float-to-double v0, v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method private hit(FFII)Z
    .locals 16

    move-object/from16 v0, p0

    .line 31
    iget-object v1, v0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile;->wheelList:[Lcom/vino/car3dwall/VehicleProfile$Wheel;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    .line 32
    iget-object v6, v0, Lcom/vino/car3dwall/Orbit;->eye:[F

    const/4 v7, 0x2

    aget v6, v6, v7

    iget v8, v5, Lcom/vino/car3dwall/VehicleProfile$Wheel;->z:F

    mul-float/2addr v6, v8

    const/4 v8, 0x0

    cmpg-float v6, v6, v8

    if-gez v6, :cond_0

    move/from16 v13, p3

    move/from16 v8, p4

    goto :goto_1

    .line 33
    :cond_0
    iget-object v8, v0, Lcom/vino/car3dwall/Orbit;->wheelPt:[F

    iget-object v10, v0, Lcom/vino/car3dwall/Orbit;->vp:[F

    iget v6, v5, Lcom/vino/car3dwall/VehicleProfile$Wheel;->x:F

    iget v9, v5, Lcom/vino/car3dwall/VehicleProfile$Wheel;->y:F

    iget v5, v5, Lcom/vino/car3dwall/VehicleProfile$Wheel;->z:F

    const v11, 0x3f8b851f    # 1.09f

    mul-float/2addr v5, v11

    const/4 v11, 0x4

    new-array v12, v11, [F

    aput v6, v12, v3

    const/4 v6, 0x1

    aput v9, v12, v6

    aput v5, v12, v7

    const/4 v5, 0x3

    const/high16 v7, 0x3f800000    # 1.0f

    aput v7, v12, v5

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Landroid/opengl/Matrix;->multiplyMV([FI[FI[FI)V

    move/from16 v8, p4

    int-to-float v9, v8

    const v10, 0x3edc28f6    # 0.43f

    mul-float/2addr v10, v9

    .line 34
    iget-object v11, v0, Lcom/vino/car3dwall/Orbit;->lens:[F

    aget v11, v11, v6

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v11, v12

    iget-object v12, v0, Lcom/vino/car3dwall/Orbit;->wheelPt:[F

    aget v5, v12, v5

    mul-float/2addr v11, v5

    div-float/2addr v10, v11

    .line 35
    aget v11, v12, v3

    div-float/2addr v11, v5

    add-float/2addr v11, v7

    move/from16 v13, p3

    int-to-float v14, v13

    mul-float/2addr v11, v14

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v11, v14

    sub-float v11, p1, v11

    .line 36
    aget v12, v12, v6

    div-float/2addr v12, v5

    sub-float/2addr v7, v12

    mul-float/2addr v7, v9

    mul-float/2addr v7, v14

    sub-float v5, p2, v7

    float-to-double v11, v11

    float-to-double v14, v5

    .line 37
    invoke-static {v11, v12, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {v5, v10}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-double v9, v5

    cmpg-double v5, v11, v9

    if-gez v5, :cond_1

    return v6

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method private inspect(J)V
    .locals 8

    .line 147
    invoke-virtual {p0}, Lcom/vino/car3dwall/Orbit;->stop()V

    .line 148
    iget v0, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->returnYaw:F

    iget v0, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->returnPitch:F

    iget v0, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->returnZoom:F

    const v6, 0x3f666666    # 0.9f

    const/4 v7, 0x1

    const/high16 v4, -0x3d4c0000    # -90.0f

    const/high16 v5, 0x42b40000    # 90.0f

    move-object v1, p0

    move-wide v2, p1

    .line 149
    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Orbit;->flyTo(JFFFZ)V

    return-void
.end method

.method private key(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "view."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget-object v1, v1, Lcom/vino/car3dwall/VehicleProfile;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private leaveInspection(J)V
    .locals 7

    .line 152
    iget v3, p0, Lcom/vino/car3dwall/Orbit;->returnYaw:F

    iget v4, p0, Lcom/vino/car3dwall/Orbit;->returnPitch:F

    iget v5, p0, Lcom/vino/car3dwall/Orbit;->returnZoom:F

    const/4 v6, 0x0

    move-object v0, p0

    move-wide v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Orbit;->flyTo(JFFFZ)V

    return-void
.end method

.method private static normalizeYaw(F)F
    .locals 4

    float-to-double v0, p0

    const-wide v2, 0x4076800000000000L    # 360.0

    .line 61
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->IEEEremainder(DD)D

    move-result-wide v0

    double-to-float p0, v0

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    const/high16 v0, 0x43b40000    # 360.0f

    add-float/2addr p0, v0

    :cond_0
    return p0
.end method

.method private static number(Ljava/lang/Object;F)F
    .locals 1

    .line 65
    instance-of v0, p0, Ljava/lang/Number;

    if-nez v0, :cond_0

    return p1

    .line 66
    :cond_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    .line 67
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_1

    move p1, p0

    :cond_1
    return p1
.end method

.method private static sameYaw(FF)Z
    .locals 2

    sub-float/2addr p0, p1

    float-to-double p0, p0

    const-wide v0, 0x4076800000000000L    # 360.0

    .line 70
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->IEEEremainder(DD)D

    move-result-wide p0

    double-to-float p0, p0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x38d1b717    # 1.0E-4f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private savePose()V
    .locals 4

    .line 86
    iget-object v0, p0, Lcom/vino/car3dwall/Orbit;->prefs:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    return-void

    .line 87
    :cond_0
    iget v0, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    invoke-static {v0}, Lcom/vino/car3dwall/Orbit;->normalizeYaw(F)F

    move-result v0

    .line 88
    iget v1, p0, Lcom/vino/car3dwall/Orbit;->savedYaw:F

    invoke-static {v0, v1}, Lcom/vino/car3dwall/Orbit;->sameYaw(FF)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    iget v2, p0, Lcom/vino/car3dwall/Orbit;->savedPitch:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x38d1b717    # 1.0E-4f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    iget v1, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    iget v2, p0, Lcom/vino/car3dwall/Orbit;->savedZoom:F

    sub-float/2addr v1, v2

    .line 89
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3727c5ac    # 1.0E-5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    return-void

    .line 90
    :cond_1
    iget-object v1, p0, Lcom/vino/car3dwall/Orbit;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "yaw"

    invoke-direct {p0, v2}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pitch"

    invoke-direct {p0, v2}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "zoom"

    .line 91
    invoke-direct {p0, v2}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 92
    iput v0, p0, Lcom/vino/car3dwall/Orbit;->savedYaw:F

    .line 93
    iget v0, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->savedPitch:F

    .line 94
    iget v0, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->savedZoom:F

    return-void
.end method

.method private static smooth(F)F
    .locals 2

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 59
    invoke-static {p0, v0, v1}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result p0

    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private stopMotion()V
    .locals 2

    const/4 v0, 0x0

    .line 115
    iput-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->rotationPending:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->rotatingDrag:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->dragMoved:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->singleMoved:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->moved:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->pressed:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->gliding:Z

    const/4 v0, 0x0

    .line 116
    iput v0, p0, Lcom/vino/car3dwall/Orbit;->vy:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->vx:F

    const-wide/16 v0, 0x0

    .line 117
    iput-wide v0, p0, Lcom/vino/car3dwall/Orbit;->homeTime:J

    return-void
.end method

.method static tyreCenter(ZII)F
    .locals 0

    if-nez p0, :cond_1

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const p0, 0x3ecf5c29    # 0.405f

    goto :goto_1

    :cond_1
    :goto_0
    const/high16 p0, 0x3f000000    # 0.5f

    :goto_1
    return p0
.end method

.method static tyreScale(ZII)F
    .locals 0

    if-nez p0, :cond_1

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const p0, 0x3f3851ec    # 0.72f

    goto :goto_1

    :cond_1
    :goto_0
    const p0, 0x3f733333    # 0.95f

    :goto_1
    return p0
.end method


# virtual methods
.method declared-synchronized cameraMoving()Z
    .locals 1

    monitor-enter p0

    .line 105
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->cameraActive:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method freezesWeather()Z
    .locals 1

    .line 103
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->rotationFrame:Z

    return v0
.end method

.method declared-synchronized held()Z
    .locals 1

    monitor-enter p0

    .line 238
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->pressed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method inertia()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->inertiaFrame:Z

    return v0
.end method

.method inspecting()Z
    .locals 1

    .line 28
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    return v0
.end method

.method declared-synchronized isAtHome()Z
    .locals 4

    monitor-enter p0

    .line 108
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/Orbit;->inspection:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/vino/car3dwall/Orbit;->homeTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->gliding:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    iget-object v1, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v1, v1, Lcom/vino/car3dwall/VehicleProfile;->yaw:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide v2, 0x4076800000000000L    # 360.0

    .line 109
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->IEEEremainder(DD)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    iget-object v2, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v2, v2, Lcom/vino/car3dwall/VehicleProfile;->pitch:F

    sub-float/2addr v0, v2

    .line 110
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    .line 111
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v1, 0x3ba3d70a    # 0.005f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 108
    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method labels()Z
    .locals 4

    .line 27
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/vino/car3dwall/Orbit;->homeTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method declared-synchronized reset(J)V
    .locals 8

    monitor-enter p0

    .line 126
    :try_start_0
    invoke-direct {p0}, Lcom/vino/car3dwall/Orbit;->clearPose()V

    .line 127
    invoke-virtual {p0}, Lcom/vino/car3dwall/Orbit;->isAtHome()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v4, v0, Lcom/vino/car3dwall/VehicleProfile;->yaw:F

    iget-object v0, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v5, v0, Lcom/vino/car3dwall/VehicleProfile;->pitch:F

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    move-object v1, p0

    move-wide v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/vino/car3dwall/Orbit;->flyTo(JFFFZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized restore(Landroid/content/SharedPreferences;)V
    .locals 3

    monitor-enter p0

    if-eqz p1, :cond_1

    .line 75
    :try_start_0
    iget-object v0, p0, Lcom/vino/car3dwall/Orbit;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    iput-object p1, p0, Lcom/vino/car3dwall/Orbit;->prefs:Landroid/content/SharedPreferences;

    .line 77
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 78
    const-string v0, "yaw"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v1, v1, Lcom/vino/car3dwall/VehicleProfile;->yaw:F

    invoke-static {v0, v1}, Lcom/vino/car3dwall/Orbit;->number(Ljava/lang/Object;F)F

    move-result v0

    invoke-static {v0}, Lcom/vino/car3dwall/Orbit;->normalizeYaw(F)F

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->lastYaw:F

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    .line 79
    const-string v0, "pitch"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v1, v1, Lcom/vino/car3dwall/VehicleProfile;->pitch:F

    invoke-static {v0, v1}, Lcom/vino/car3dwall/Orbit;->number(Ljava/lang/Object;F)F

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v0, v1, v2}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v0

    iput v0, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    .line 80
    const-string v0, "zoom"

    invoke-direct {p0, v0}, Lcom/vino/car3dwall/Orbit;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/vino/car3dwall/Orbit;->number(Ljava/lang/Object;F)F

    move-result p1

    const v0, 0x3f266666    # 0.65f

    const v1, 0x3fa66666    # 1.3f

    invoke-static {p1, v0, v1}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    .line 81
    iget p1, p0, Lcom/vino/car3dwall/Orbit;->yaw:F

    invoke-static {p1}, Lcom/vino/car3dwall/Orbit;->normalizeYaw(F)F

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/Orbit;->savedYaw:F

    .line 82
    iget p1, p0, Lcom/vino/car3dwall/Orbit;->pitch:F

    iput p1, p0, Lcom/vino/car3dwall/Orbit;->savedPitch:F

    .line 83
    iget p1, p0, Lcom/vino/car3dwall/Orbit;->zoom:F

    iput p1, p0, Lcom/vino/car3dwall/Orbit;->savedZoom:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 75
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method rotation()F
    .locals 1

    .line 29
    iget v0, p0, Lcom/vino/car3dwall/Orbit;->travel:F

    return v0
.end method

.method declared-synchronized stop()V
    .locals 4

    monitor-enter p0

    .line 120
    :try_start_0
    iget-boolean v0, p0, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/vino/car3dwall/Orbit;->homeTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 121
    :goto_0
    invoke-direct {p0}, Lcom/vino/car3dwall/Orbit;->stopMotion()V

    if-eqz v0, :cond_1

    .line 122
    invoke-direct {p0}, Lcom/vino/car3dwall/Orbit;->savePose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized touch(Landroid/view/MotionEvent;IIZ)Z
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    monitor-enter p0

    .line 156
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    .line 157
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    .line 158
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v4, :cond_1a

    const-wide/16 v11, 0x0

    if-eq v4, v10, :cond_11

    const/4 v13, 0x2

    const/4 v14, 0x0

    if-eq v4, v13, :cond_7

    const/4 v2, 0x3

    if-eq v4, v2, :cond_6

    const/4 v2, 0x5

    if-eq v4, v2, :cond_5

    const/4 v2, 0x6

    if-eq v4, v2, :cond_0

    .line 230
    monitor-exit p0

    return v9

    .line 174
    :cond_0
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    if-nez v2, :cond_1

    move v2, v10

    goto :goto_0

    :cond_1
    move v2, v9

    .line 175
    :goto_0
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    iput v3, v1, Lcom/vino/car3dwall/Orbit;->lastX:F

    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    iput v2, v1, Lcom/vino/car3dwall/Orbit;->lastY:F

    .line 176
    iput-wide v5, v1, Lcom/vino/car3dwall/Orbit;->lastMove:J

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->singleMoved:Z

    .line 177
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-le v2, v13, :cond_4

    .line 178
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    if-nez v2, :cond_2

    move v2, v10

    goto :goto_1

    :cond_2
    move v2, v9

    .line 179
    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    if-ge v3, v13, :cond_3

    move v10, v13

    .line 180
    :cond_3
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {v0, v10}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    sub-float/2addr v3, v4

    float-to-double v3, v3

    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {v0, v10}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    sub-float/2addr v2, v0

    float-to-double v5, v2

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v0, v2

    iput v0, v1, Lcom/vino/car3dwall/Orbit;->span:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 182
    :cond_4
    monitor-exit p0

    return v9

    .line 166
    :cond_5
    :try_start_2
    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    iput-wide v11, v1, Lcom/vino/car3dwall/Orbit;->homeTime:J

    iput-boolean v10, v1, Lcom/vino/car3dwall/Orbit;->moved:Z

    iput-wide v11, v1, Lcom/vino/car3dwall/Orbit;->lastTap:J

    .line 167
    iput v14, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    .line 170
    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->rotationPending:Z

    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->rotatingDrag:Z

    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->singleMoved:Z

    .line 171
    invoke-static/range {p1 .. p1}, Lcom/vino/car3dwall/Orbit;->gap(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, v1, Lcom/vino/car3dwall/Orbit;->span:F
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 172
    monitor-exit p0

    return v10

    .line 229
    :cond_6
    :try_start_3
    iput-wide v11, v1, Lcom/vino/car3dwall/Orbit;->lastTap:J

    invoke-virtual/range {p0 .. p0}, Lcom/vino/car3dwall/Orbit;->stop()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return v10

    .line 184
    :cond_7
    :try_start_4
    iget-boolean v4, v1, Lcom/vino/car3dwall/Orbit;->pressed:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v4, :cond_8

    monitor-exit p0

    return v9

    .line 185
    :cond_8
    :try_start_5
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    const v13, 0x3727c5ac    # 1.0E-5f

    const/high16 v15, 0x3f800000    # 1.0f

    if-le v4, v10, :cond_a

    .line 186
    invoke-static/range {p1 .. p1}, Lcom/vino/car3dwall/Orbit;->gap(Landroid/view/MotionEvent;)F

    move-result v0

    .line 187
    iget v2, v1, Lcom/vino/car3dwall/Orbit;->zoom:F

    mul-float/2addr v2, v0

    iget v3, v1, Lcom/vino/car3dwall/Orbit;->span:F

    invoke-static {v3, v15}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    const v3, 0x3f266666    # 0.65f

    const v4, 0x3fa66666    # 1.3f

    invoke-static {v2, v3, v4}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v2

    .line 188
    iget v3, v1, Lcom/vino/car3dwall/Orbit;->zoom:F

    sub-float v3, v2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v13

    if-lez v3, :cond_9

    iput-boolean v10, v1, Lcom/vino/car3dwall/Orbit;->dragMoved:Z

    .line 189
    :cond_9
    iput v2, v1, Lcom/vino/car3dwall/Orbit;->zoom:F

    .line 190
    iput v0, v1, Lcom/vino/car3dwall/Orbit;->span:F
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 191
    monitor-exit p0

    return v10

    .line 195
    :cond_a
    :try_start_6
    iget-boolean v0, v1, Lcom/vino/car3dwall/Orbit;->singleMoved:Z

    if-nez v0, :cond_b

    iget v0, v1, Lcom/vino/car3dwall/Orbit;->lastX:F

    sub-float v0, v7, v0

    float-to-double v13, v0

    iget v0, v1, Lcom/vino/car3dwall/Orbit;->lastY:F

    sub-float v0, v8, v0

    move-wide/from16 v16, v5

    float-to-double v4, v0

    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const-wide/high16 v13, 0x4018000000000000L    # 6.0

    cmpg-double v0, v4, v13

    if-gez v0, :cond_c

    monitor-exit p0

    return v9

    :cond_b
    move-wide/from16 v16, v5

    .line 196
    :cond_c
    :try_start_7
    iput-wide v11, v1, Lcom/vino/car3dwall/Orbit;->lastTap:J

    .line 197
    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    iput-wide v11, v1, Lcom/vino/car3dwall/Orbit;->homeTime:J

    iput-boolean v10, v1, Lcom/vino/car3dwall/Orbit;->moved:Z

    iput-boolean v10, v1, Lcom/vino/car3dwall/Orbit;->singleMoved:Z

    .line 198
    iget v0, v1, Lcom/vino/car3dwall/Orbit;->zoom:F

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v0, v4

    div-float v0, v15, v0

    .line 199
    iget v4, v1, Lcom/vino/car3dwall/Orbit;->lastX:F

    sub-float/2addr v4, v7

    const/high16 v5, 0x43960000    # 300.0f

    mul-float/2addr v4, v5

    int-to-float v2, v2

    div-float/2addr v4, v2

    mul-float v2, v4, v0

    iget v4, v1, Lcom/vino/car3dwall/Orbit;->lastY:F

    sub-float v4, v8, v4

    const/high16 v5, 0x43040000    # 132.0f

    mul-float/2addr v4, v5

    int-to-float v3, v3

    div-float/2addr v4, v3

    mul-float/2addr v0, v4

    .line 200
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3727c5ac    # 1.0E-5f

    cmpl-float v3, v3, v4

    const/high16 v5, 0x42b40000    # 90.0f

    if-gtz v3, :cond_d

    iget v3, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    add-float/2addr v3, v0

    const/4 v6, 0x0

    invoke-static {v3, v6, v5}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v3

    iget v6, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    sub-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3727c5ac    # 1.0E-5f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_e

    .line 201
    :cond_d
    iput-boolean v10, v1, Lcom/vino/car3dwall/Orbit;->rotationPending:Z

    iput-boolean v10, v1, Lcom/vino/car3dwall/Orbit;->rotatingDrag:Z

    iput-boolean v10, v1, Lcom/vino/car3dwall/Orbit;->dragMoved:Z

    .line 202
    :cond_e
    iget-wide v3, v1, Lcom/vino/car3dwall/Orbit;->lastMove:J

    sub-long v3, v16, v3

    long-to-float v3, v3

    const v4, 0x3a83126f    # 0.001f

    mul-float/2addr v3, v4

    const v4, 0x3b83126f    # 0.004f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    neg-float v4, v3

    float-to-double v11, v4

    const-wide v13, 0x3fa47ae147ae147bL    # 0.04

    div-double/2addr v11, v13

    .line 203
    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    double-to-float v4, v11

    sub-float/2addr v15, v4

    .line 204
    iget v4, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    div-float v6, v2, v3

    const/high16 v9, -0x3bf90000    # -540.0f

    const/high16 v11, 0x44070000    # 540.0f

    invoke-static {v6, v9, v11}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v6

    iget v9, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    sub-float/2addr v6, v9

    mul-float/2addr v6, v15

    add-float/2addr v4, v6

    iput v4, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    .line 205
    iget v4, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    div-float v3, v0, v3

    const/high16 v6, -0x3ce00000    # -160.0f

    const/high16 v9, 0x43200000    # 160.0f

    invoke-static {v3, v6, v9}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v3

    iget v6, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    sub-float/2addr v3, v6

    mul-float/2addr v3, v15

    add-float/2addr v4, v3

    iput v4, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    .line 206
    iget v3, v1, Lcom/vino/car3dwall/Orbit;->yaw:F

    add-float/2addr v3, v2

    const/high16 v2, 0x43b40000    # 360.0f

    rem-float/2addr v3, v2

    iput v3, v1, Lcom/vino/car3dwall/Orbit;->yaw:F

    .line 207
    iget v2, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    add-float/2addr v2, v0

    const/4 v0, 0x0

    invoke-static {v2, v0, v5}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v2

    iput v2, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    cmpl-float v3, v2, v0

    if-eqz v3, :cond_f

    cmpl-float v2, v2, v5

    if-nez v2, :cond_10

    .line 208
    :cond_f
    iput v0, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    .line 209
    :cond_10
    iput v7, v1, Lcom/vino/car3dwall/Orbit;->lastX:F

    iput v8, v1, Lcom/vino/car3dwall/Orbit;->lastY:F

    move-wide/from16 v4, v16

    iput-wide v4, v1, Lcom/vino/car3dwall/Orbit;->lastMove:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 210
    monitor-exit p0

    return v10

    :cond_11
    move-wide v4, v5

    .line 212
    :try_start_8
    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->rotatingDrag:Z

    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->pressed:Z

    .line 213
    iget-boolean v0, v1, Lcom/vino/car3dwall/Orbit;->moved:Z

    if-nez v0, :cond_17

    .line 214
    iget-wide v13, v1, Lcom/vino/car3dwall/Orbit;->lastTap:J

    cmp-long v0, v13, v11

    if-eqz v0, :cond_12

    sub-long v13, v4, v13

    const-wide/16 v15, 0x1ae

    cmp-long v0, v13, v15

    if-gez v0, :cond_12

    iget v0, v1, Lcom/vino/car3dwall/Orbit;->tapX:F

    sub-float v0, v7, v0

    float-to-double v13, v0

    iget v0, v1, Lcom/vino/car3dwall/Orbit;->tapY:F

    sub-float v0, v8, v0

    float-to-double v9, v0

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v9

    const-wide/high16 v13, 0x403a000000000000L    # 26.0

    cmpg-double v0, v9, v13

    if-gez v0, :cond_12

    const/4 v9, 0x1

    goto :goto_2

    :cond_12
    const/4 v9, 0x0

    :goto_2
    if-nez v9, :cond_13

    .line 215
    iget-boolean v0, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-eqz v0, :cond_13

    invoke-direct {v1, v4, v5}, Lcom/vino/car3dwall/Orbit;->leaveInspection(J)V

    goto :goto_3

    :cond_13
    if-nez v9, :cond_14

    if-eqz p4, :cond_14

    .line 216
    invoke-direct {v1, v7, v8, v2, v3}, Lcom/vino/car3dwall/Orbit;->hit(FFII)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct {v1, v4, v5}, Lcom/vino/car3dwall/Orbit;->inspect(J)V

    goto :goto_3

    :cond_14
    if-eqz v9, :cond_15

    .line 217
    iget-boolean v0, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-nez v0, :cond_15

    invoke-virtual {v1, v4, v5}, Lcom/vino/car3dwall/Orbit;->reset(J)V

    :cond_15
    :goto_3
    if-eqz v9, :cond_16

    goto :goto_4

    :cond_16
    move-wide v11, v4

    .line 218
    :goto_4
    iput-wide v11, v1, Lcom/vino/car3dwall/Orbit;->lastTap:J

    .line 219
    iput v7, v1, Lcom/vino/car3dwall/Orbit;->tapX:F

    iput v8, v1, Lcom/vino/car3dwall/Orbit;->tapY:F

    goto :goto_6

    .line 221
    :cond_17
    iget-wide v2, v1, Lcom/vino/car3dwall/Orbit;->lastMove:J

    sub-long v2, v4, v2

    const-wide/16 v7, 0x14

    sub-long/2addr v2, v7

    invoke-static {v11, v12, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    neg-long v2, v2

    long-to-double v2, v2

    const-wide v7, 0x4041800000000000L    # 35.0

    div-double/2addr v2, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v0, v2

    .line 222
    iget v2, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    mul-float/2addr v2, v0

    iput v2, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    iget v3, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    mul-float/2addr v3, v0

    iput v3, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    .line 223
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x420c0000    # 35.0f

    sub-float/2addr v0, v2

    const v2, 0x43c08000    # 385.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Lcom/vino/car3dwall/Orbit;->smooth(F)F

    move-result v0

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, v2

    const v2, 0x3deb851f    # 0.115f

    add-float/2addr v0, v2

    iput v0, v1, Lcom/vino/car3dwall/Orbit;->yawDecay:F

    .line 224
    iget v0, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    float-to-double v2, v0

    iget v0, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    float-to-double v7, v0

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    const-wide/high16 v7, 0x4008000000000000L    # 3.0

    cmpl-double v0, v2, v7

    if-lez v0, :cond_18

    const/4 v9, 0x1

    goto :goto_5

    :cond_18
    const/4 v9, 0x0

    :goto_5
    iput-boolean v9, v1, Lcom/vino/car3dwall/Orbit;->gliding:Z

    .line 225
    iput-wide v4, v1, Lcom/vino/car3dwall/Orbit;->frameTime:J

    if-nez v9, :cond_19

    .line 226
    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Orbit;->savePose()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 228
    :cond_19
    :goto_6
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :cond_1a
    move-wide v4, v5

    .line 161
    :try_start_9
    iget-boolean v0, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-nez v0, :cond_1b

    invoke-virtual/range {p0 .. p0}, Lcom/vino/car3dwall/Orbit;->stop()V

    :cond_1b
    const/4 v0, 0x1

    .line 162
    iput-boolean v0, v1, Lcom/vino/car3dwall/Orbit;->pressed:Z

    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/vino/car3dwall/Orbit;->singleMoved:Z

    .line 163
    iput v7, v1, Lcom/vino/car3dwall/Orbit;->lastX:F

    iput v8, v1, Lcom/vino/car3dwall/Orbit;->lastY:F

    iput-wide v4, v1, Lcom/vino/car3dwall/Orbit;->lastMove:J
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 164
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized update(JIILcom/vino/car3dwall/Desk;Z)Z
    .locals 31

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move/from16 v0, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    monitor-enter p0

    .line 241
    :try_start_0
    iget-boolean v7, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-eqz v7, :cond_0

    iget-object v7, v5, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    iget-boolean v7, v7, Lcom/vino/car3dwall/CarState;->tyres:Z

    if-nez v7, :cond_0

    invoke-direct/range {p0 .. p2}, Lcom/vino/car3dwall/Orbit;->leaveInspection(J)V

    .line 242
    :cond_0
    iget-boolean v7, v1, Lcom/vino/car3dwall/Orbit;->dragMoved:Z

    const-wide/16 v8, 0x0

    const/4 v11, 0x0

    if-nez v7, :cond_2

    iget-boolean v7, v1, Lcom/vino/car3dwall/Orbit;->gliding:Z

    if-nez v7, :cond_2

    iget-wide v12, v1, Lcom/vino/car3dwall/Orbit;->homeTime:J

    cmp-long v7, v12, v8

    if-nez v7, :cond_2

    iget-wide v12, v1, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    cmp-long v7, v12, v8

    if-eqz v7, :cond_1

    goto :goto_0

    :cond_1
    move v7, v11

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v7, 0x1

    .line 243
    :goto_1
    iget-boolean v12, v1, Lcom/vino/car3dwall/Orbit;->gliding:Z

    iput-boolean v12, v1, Lcom/vino/car3dwall/Orbit;->inertiaFrame:Z

    .line 245
    iget-boolean v13, v1, Lcom/vino/car3dwall/Orbit;->pressed:Z

    if-eqz v13, :cond_4

    iget-boolean v13, v1, Lcom/vino/car3dwall/Orbit;->rotationPending:Z

    if-nez v13, :cond_3

    iget-boolean v13, v1, Lcom/vino/car3dwall/Orbit;->rotatingDrag:Z

    if-eqz v13, :cond_4

    :cond_3
    const/4 v13, 0x1

    goto :goto_2

    :cond_4
    move v13, v11

    :goto_2
    iput-boolean v13, v1, Lcom/vino/car3dwall/Orbit;->rotationFrame:Z

    .line 246
    iput-boolean v11, v1, Lcom/vino/car3dwall/Orbit;->rotationPending:Z

    iput-boolean v11, v1, Lcom/vino/car3dwall/Orbit;->dragMoved:Z

    .line 247
    iget-wide v13, v1, Lcom/vino/car3dwall/Orbit;->homeTime:J

    cmp-long v15, v13, v8

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    if-eqz v15, :cond_5

    sub-long v12, v2, v13

    long-to-float v12, v12

    .line 248
    iget v13, v1, Lcom/vino/car3dwall/Orbit;->flightMs:F

    div-float/2addr v12, v13

    invoke-static {v12, v10, v11}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v12

    mul-float v13, v12, v12

    mul-float/2addr v13, v12

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v14, v12

    const/high16 v15, 0x41700000    # 15.0f

    sub-float/2addr v14, v15

    mul-float/2addr v14, v12

    const/high16 v15, 0x41200000    # 10.0f

    add-float/2addr v14, v15

    mul-float/2addr v13, v14

    .line 250
    iget v14, v1, Lcom/vino/car3dwall/Orbit;->homeYaw:F

    iget v15, v1, Lcom/vino/car3dwall/Orbit;->goalYaw:F

    sub-float/2addr v15, v14

    mul-float/2addr v15, v13

    add-float/2addr v14, v15

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->yaw:F

    .line 251
    iget v14, v1, Lcom/vino/car3dwall/Orbit;->homePitch:F

    iget v15, v1, Lcom/vino/car3dwall/Orbit;->goalPitch:F

    sub-float/2addr v15, v14

    mul-float/2addr v15, v13

    add-float/2addr v14, v15

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    .line 252
    iget v14, v1, Lcom/vino/car3dwall/Orbit;->homeZoom:F

    iget v15, v1, Lcom/vino/car3dwall/Orbit;->goalZoom:F

    sub-float/2addr v15, v14

    mul-float/2addr v15, v13

    add-float/2addr v14, v15

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->zoom:F

    .line 253
    iget v14, v1, Lcom/vino/car3dwall/Orbit;->fromInspection:F

    iget-boolean v15, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    int-to-float v15, v15

    sub-float/2addr v15, v14

    mul-float/2addr v15, v13

    add-float/2addr v14, v15

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->inspection:F

    cmpl-float v12, v12, v11

    if-nez v12, :cond_9

    .line 254
    iput-wide v8, v1, Lcom/vino/car3dwall/Orbit;->homeTime:J

    goto :goto_6

    :cond_5
    if-eqz v12, :cond_9

    .line 256
    iget-wide v12, v1, Lcom/vino/car3dwall/Orbit;->frameTime:J

    sub-long v12, v2, v12

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    long-to-float v12, v12

    const v13, 0x3a83126f    # 0.001f

    mul-float/2addr v12, v13

    neg-float v12, v12

    .line 257
    iget v13, v1, Lcom/vino/car3dwall/Orbit;->yawDecay:F

    div-float v13, v12, v13

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v13, v13

    const v14, 0x3e19999a    # 0.15f

    div-float/2addr v12, v14

    float-to-double v8, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 258
    iget v9, v1, Lcom/vino/car3dwall/Orbit;->yaw:F

    iget v12, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    iget v15, v1, Lcom/vino/car3dwall/Orbit;->yawDecay:F

    mul-float/2addr v12, v15

    sub-float v15, v11, v13

    mul-float/2addr v12, v15

    add-float/2addr v9, v12

    const/high16 v12, 0x43b40000    # 360.0f

    rem-float/2addr v9, v12

    iput v9, v1, Lcom/vino/car3dwall/Orbit;->yaw:F

    .line 259
    iget v9, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    iget v12, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    mul-float/2addr v12, v14

    sub-float v14, v11, v8

    mul-float/2addr v12, v14

    add-float/2addr v9, v12

    const/high16 v12, 0x42b40000    # 90.0f

    invoke-static {v9, v10, v12}, Lcom/vino/car3dwall/Orbit;->clamp(FFF)F

    move-result v9

    iput v9, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    .line 260
    iget v14, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    mul-float/2addr v14, v13

    iput v14, v1, Lcom/vino/car3dwall/Orbit;->vx:F

    cmpl-float v13, v9, v10

    if-eqz v13, :cond_7

    cmpl-float v9, v9, v12

    if-nez v9, :cond_6

    goto :goto_3

    :cond_6
    iget v9, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    mul-float/2addr v9, v8

    goto :goto_4

    :cond_7
    :goto_3
    move v9, v10

    :goto_4
    iput v9, v1, Lcom/vino/car3dwall/Orbit;->vy:F

    .line 261
    iput-wide v2, v1, Lcom/vino/car3dwall/Orbit;->frameTime:J

    float-to-double v12, v14

    float-to-double v8, v9

    .line 262
    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    const-wide v12, 0x3ff199999999999aL    # 1.1

    cmpl-double v8, v8, v12

    if-lez v8, :cond_8

    const/4 v8, 0x1

    goto :goto_5

    :cond_8
    const/4 v8, 0x0

    :goto_5
    iput-boolean v8, v1, Lcom/vino/car3dwall/Orbit;->gliding:Z

    .line 264
    :cond_9
    :goto_6
    iget-wide v8, v1, Lcom/vino/car3dwall/Orbit;->homeTime:J

    const-wide/16 v12, 0x0

    cmp-long v8, v8, v12

    if-nez v8, :cond_b

    iget-boolean v8, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-nez v8, :cond_b

    iget v8, v1, Lcom/vino/car3dwall/Orbit;->inspection:F

    cmpl-float v9, v8, v10

    if-lez v9, :cond_b

    .line 265
    iget-wide v14, v1, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    cmp-long v9, v14, v12

    if-nez v9, :cond_a

    iput-wide v2, v1, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    iput v8, v1, Lcom/vino/car3dwall/Orbit;->fromInspection:F

    .line 266
    :cond_a
    iget v8, v1, Lcom/vino/car3dwall/Orbit;->fromInspection:F

    iget-wide v12, v1, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    sub-long/2addr v2, v12

    long-to-float v2, v2

    const v3, 0x3b51b717    # 0.0032f

    mul-float/2addr v2, v3

    sub-float/2addr v8, v2

    invoke-static {v10, v8}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lcom/vino/car3dwall/Orbit;->inspection:F

    cmpl-float v2, v2, v10

    if-nez v2, :cond_b

    const-wide/16 v2, 0x0

    .line 267
    iput-wide v2, v1, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    .line 269
    :cond_b
    iget-boolean v2, v1, Lcom/vino/car3dwall/Orbit;->gliding:Z

    if-nez v2, :cond_d

    iget-wide v2, v1, Lcom/vino/car3dwall/Orbit;->homeTime:J

    const-wide/16 v8, 0x0

    cmp-long v2, v2, v8

    if-nez v2, :cond_d

    iget-wide v2, v1, Lcom/vino/car3dwall/Orbit;->exitInspection:J

    cmp-long v2, v2, v8

    if-eqz v2, :cond_c

    goto :goto_7

    :cond_c
    const/4 v2, 0x0

    goto :goto_8

    :cond_d
    :goto_7
    const/4 v2, 0x1

    :goto_8
    if-eqz v7, :cond_e

    if-nez v2, :cond_e

    .line 270
    iget-boolean v3, v1, Lcom/vino/car3dwall/Orbit;->pressed:Z

    if-nez v3, :cond_e

    iget-boolean v3, v1, Lcom/vino/car3dwall/Orbit;->inspecting:Z

    if-nez v3, :cond_e

    invoke-direct/range {p0 .. p0}, Lcom/vino/car3dwall/Orbit;->savePose()V

    .line 271
    :cond_e
    iput-boolean v7, v1, Lcom/vino/car3dwall/Orbit;->cameraActive:Z

    .line 273
    iget v3, v1, Lcom/vino/car3dwall/Orbit;->yaw:F

    iget v7, v1, Lcom/vino/car3dwall/Orbit;->lastYaw:F

    sub-float/2addr v3, v7

    float-to-double v7, v3

    const-wide v12, 0x4076800000000000L    # 360.0

    invoke-static {v7, v8, v12, v13}, Ljava/lang/Math;->IEEEremainder(DD)D

    move-result-wide v7

    double-to-float v3, v7

    iput v3, v1, Lcom/vino/car3dwall/Orbit;->travel:F

    .line 274
    iget v3, v1, Lcom/vino/car3dwall/Orbit;->yaw:F

    iput v3, v1, Lcom/vino/car3dwall/Orbit;->lastYaw:F

    float-to-double v7, v3

    .line 275
    invoke-static {v7, v8}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    iget v3, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    float-to-double v12, v3

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    iget-object v3, v1, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v3, v3, Lcom/vino/car3dwall/VehicleProfile;->pitch:F

    float-to-double v14, v3

    invoke-static {v14, v15}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v14

    .line 276
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v4, v11

    .line 277
    iget-object v8, v1, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v8, v8, Lcom/vino/car3dwall/VehicleProfile;->distance:F

    float-to-double v11, v3

    const-wide v18, 0x3fe51eb851eb851fL    # 0.66

    mul-double v18, v18, v11

    mul-float v13, v8, v8

    move/from16 v20, v10

    float-to-double v9, v13

    const-wide v21, 0x3ff51eb851eb851fL    # 1.32

    float-to-double v5, v8

    mul-double v5, v5, v21

    .line 278
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    mul-double/2addr v5, v13

    sub-double/2addr v9, v5

    const-wide v5, 0x3fdbe0ded288ce71L    # 0.43560000000000004

    mul-double/2addr v5, v11

    mul-double/2addr v5, v11

    add-double/2addr v9, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    add-double v5, v18, v5

    double-to-float v5, v5

    .line 279
    iget-object v6, v1, Lcom/vino/car3dwall/Orbit;->basis:[F

    const/4 v9, 0x0

    aput v7, v6, v9

    const/4 v9, 0x0

    const/4 v10, 0x1

    aput v9, v6, v10

    move/from16 v10, v20

    neg-float v11, v10

    const/4 v12, 0x2

    aput v11, v6, v12

    neg-float v11, v3

    mul-float v13, v11, v10

    const/4 v14, 0x3

    .line 280
    aput v13, v6, v14

    const/4 v13, 0x4

    aput v4, v6, v13

    const/4 v13, 0x5

    mul-float/2addr v11, v7

    aput v11, v6, v13

    mul-float v11, v4, v10

    const/4 v13, 0x6

    .line 281
    aput v11, v6, v13

    const/4 v11, 0x7

    aput v3, v6, v11

    mul-float v3, v4, v7

    const/16 v11, 0x8

    aput v3, v6, v11

    .line 282
    iget-object v3, v1, Lcom/vino/car3dwall/Orbit;->view:[F

    const/4 v6, 0x0

    invoke-static {v3, v6}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v14, :cond_11

    .line 284
    iget-object v6, v1, Lcom/vino/car3dwall/Orbit;->eye:[F

    iget-object v13, v1, Lcom/vino/car3dwall/Orbit;->basis:[F

    add-int/lit8 v15, v3, 0x6

    aget v13, v13, v15

    mul-float/2addr v13, v5

    const/4 v15, 0x1

    if-ne v3, v15, :cond_f

    iget-object v15, v1, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v15, v15, Lcom/vino/car3dwall/VehicleProfile;->center:F

    goto :goto_a

    :cond_f
    move v15, v9

    :goto_a
    add-float/2addr v13, v15

    aput v13, v6, v3

    const/4 v6, 0x0

    :goto_b
    if-ge v6, v14, :cond_10

    .line 285
    iget-object v13, v1, Lcom/vino/car3dwall/Orbit;->view:[F

    mul-int/lit8 v15, v3, 0x4

    add-int/2addr v15, v6

    iget-object v9, v1, Lcom/vino/car3dwall/Orbit;->basis:[F

    mul-int/lit8 v18, v6, 0x3

    add-int v18, v18, v3

    aget v9, v9, v18

    aput v9, v13, v15

    add-int/lit8 v6, v6, 0x1

    const/4 v9, 0x0

    goto :goto_b

    :cond_10
    add-int/lit8 v3, v3, 0x1

    const/4 v9, 0x0

    goto :goto_9

    .line 287
    :cond_11
    iget-object v3, v1, Lcom/vino/car3dwall/Orbit;->view:[F

    iget-object v5, v1, Lcom/vino/car3dwall/Orbit;->eye:[F

    const/4 v6, 0x0

    aget v9, v5, v6

    neg-float v9, v9

    const/4 v13, 0x1

    aget v15, v5, v13

    neg-float v13, v15

    aget v5, v5, v12

    neg-float v5, v5

    invoke-static {v3, v6, v9, v13, v5}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    move/from16 v3, p4

    if-le v0, v3, :cond_12

    move-object/from16 v5, p5

    .line 288
    iget v6, v5, Lcom/vino/car3dwall/Desk;->reveal:F

    move/from16 v13, p6

    invoke-virtual {v5, v0, v3, v13}, Lcom/vino/car3dwall/Desk;->left(IIZ)F

    move-result v9

    invoke-virtual/range {p5 .. p5}, Lcom/vino/car3dwall/Desk;->panelWidth()I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v5, v0, v3, v13}, Lcom/vino/car3dwall/Desk;->panelScale(IIZ)F

    move-result v5

    mul-float/2addr v15, v5

    add-float/2addr v9, v15

    mul-float/2addr v6, v9

    int-to-float v5, v0

    div-float v5, v6, v5

    goto :goto_c

    :cond_12
    move/from16 v13, p6

    const/4 v5, 0x0

    :goto_c
    int-to-float v6, v0

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v15, v9, v5

    mul-float v11, v6, v15

    .line 289
    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    int-to-float v9, v3

    div-float v18, v11, v9

    const v19, 0x3f59999a    # 0.85f

    sub-float v18, v18, v19

    const v19, 0x3f19999a    # 0.6f

    div-float v18, v18, v19

    .line 290
    invoke-static/range {v18 .. v18}, Lcom/vino/car3dwall/Orbit;->smooth(F)F

    move-result v18

    iget v14, v1, Lcom/vino/car3dwall/Orbit;->inspection:F

    const/high16 v20, 0x3f800000    # 1.0f

    sub-float v14, v20, v14

    mul-float v18, v18, v14

    if-ge v0, v3, :cond_13

    const v14, 0x40aa3d71    # 5.32f

    goto :goto_d

    :cond_13
    const v14, 0x40c33333    # 6.1f

    :goto_d
    mul-float/2addr v14, v9

    div-float/2addr v14, v11

    .line 291
    iget v11, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    const/high16 v21, 0x41400000    # 12.0f

    sub-float v11, v11, v21

    const/high16 v12, 0x42880000    # 68.0f

    div-float/2addr v11, v12

    .line 292
    invoke-static {v11}, Lcom/vino/car3dwall/Orbit;->smooth(F)F

    move-result v11

    const v21, 0x401d70a4    # 2.46f

    mul-float v11, v11, v21

    const v21, 0x40651eb8    # 3.58f

    add-float v11, v11, v21

    mul-float/2addr v11, v9

    const/high16 v21, 0x3e000000    # 0.125f

    move/from16 v22, v2

    mul-float v2, v9, v21

    invoke-static {v12, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float v2, v9, v2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v11, v2

    .line 291
    invoke-static {v14, v11}, Ljava/lang/Math;->max(FF)F

    move-result v2

    if-ge v0, v3, :cond_14

    const v11, 0x40be6666    # 5.95f

    goto :goto_e

    :cond_14
    const v11, 0x40d8f5c3    # 6.78f

    :goto_e
    mul-float/2addr v11, v9

    div-float/2addr v11, v6

    const v14, 0x408e6666    # 4.45f

    .line 293
    invoke-static {v11, v14}, Ljava/lang/Math;->max(FF)F

    move-result v11

    iget-object v14, v1, Lcom/vino/car3dwall/Orbit;->profile:Lcom/vino/car3dwall/VehicleProfile;

    iget v14, v14, Lcom/vino/car3dwall/VehicleProfile;->scale:F

    const v20, 0x3f666666    # 0.9f

    mul-float v14, v14, v20

    invoke-static {v13, v0, v3}, Lcom/vino/car3dwall/Orbit;->tyreScale(ZII)F

    move-result v20

    mul-float v14, v14, v20

    div-float/2addr v11, v14

    .line 294
    iget v14, v1, Lcom/vino/car3dwall/Orbit;->zoom:F

    const v20, 0x3f58adac    # 0.8464f

    mul-float v14, v14, v20

    div-float/2addr v2, v14

    iget v14, v1, Lcom/vino/car3dwall/Orbit;->inspection:F

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v20, v12, v14

    mul-float v2, v2, v20

    mul-float/2addr v11, v14

    add-float/2addr v2, v11

    const v11, 0x3e23d70a    # 0.16f

    mul-float v11, v11, v18

    add-float/2addr v11, v12

    mul-float/2addr v2, v11

    .line 295
    iget v11, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    const/high16 v14, 0x40a00000    # 5.0f

    sub-float/2addr v11, v14

    const/high16 v14, 0x41d80000    # 27.0f

    div-float/2addr v11, v14

    invoke-static {v11}, Lcom/vino/car3dwall/Orbit;->smooth(F)F

    move-result v11

    const v14, 0x3db22d0e    # 0.087f

    mul-float/2addr v11, v14

    iget v14, v1, Lcom/vino/car3dwall/Orbit;->pitch:F

    const/high16 v20, 0x42180000    # 38.0f

    sub-float v14, v14, v20

    const/high16 v20, 0x42380000    # 46.0f

    div-float v14, v14, v20

    invoke-static {v14}, Lcom/vino/car3dwall/Orbit;->smooth(F)F

    move-result v14

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v14, v12, v14

    mul-float/2addr v11, v14

    .line 296
    iget-object v14, v1, Lcom/vino/car3dwall/Orbit;->lens:[F

    const/high16 v20, 0x40000000    # 2.0f

    mul-float v8, v8, v20

    div-float v8, v2, v8

    const/16 v16, 0x1

    aput v8, v14, v16

    mul-float/2addr v8, v6

    div-float/2addr v8, v9

    const/16 v17, 0x0

    .line 297
    aput v8, v14, v17

    mul-float v11, v11, v20

    .line 298
    iget v8, v1, Lcom/vino/car3dwall/Orbit;->inspection:F

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v8, v12, v8

    mul-float/2addr v11, v8

    invoke-static {v13, v0, v3}, Lcom/vino/car3dwall/Orbit;->tyreCenter(ZII)F

    move-result v0

    mul-float v0, v0, v20

    sub-float v0, v12, v0

    iget v3, v1, Lcom/vino/car3dwall/Orbit;->inspection:F

    mul-float/2addr v0, v3

    add-float/2addr v11, v0

    const/4 v0, 0x2

    aput v11, v14, v0

    .line 299
    iget-object v0, v1, Lcom/vino/car3dwall/Orbit;->lens:[F

    iget-object v3, v1, Lcom/vino/car3dwall/Orbit;->eye:[F

    const/4 v8, 0x1

    aget v3, v3, v8

    const v8, 0x3cfdf3b6    # 0.031f

    mul-float/2addr v3, v8

    const v8, 0x3d8b4396    # 0.068f

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v8, 0x3

    aput v3, v0, v8

    .line 300
    iget-object v0, v1, Lcom/vino/car3dwall/Orbit;->projection:[F

    iget-object v3, v1, Lcom/vino/car3dwall/Orbit;->lens:[F

    const/4 v8, 0x0

    aget v8, v3, v8

    neg-float v11, v8

    const v12, 0x3dcccccd    # 0.1f

    mul-float v25, v11, v12

    mul-float v26, v8, v12

    const/4 v8, 0x1

    aget v3, v3, v8

    neg-float v8, v3

    mul-float v27, v8, v12

    mul-float v28, v3, v12

    const v29, 0x3dcccccd    # 0.1f

    const/high16 v30, 0x43700000    # 240.0f

    const/16 v24, 0x0

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v30}, Landroid/opengl/Matrix;->frustumM([FIFFFFFF)V

    const v0, 0x3f028f5c    # 0.51f

    mul-float/2addr v10, v0

    mul-float/2addr v10, v7

    mul-float/2addr v10, v4

    mul-float/2addr v10, v9

    mul-float/2addr v2, v6

    div-float/2addr v10, v2

    .line 302
    iget-object v0, v1, Lcom/vino/car3dwall/Orbit;->projection:[F

    neg-float v2, v5

    mul-float v10, v10, v20

    add-float/2addr v2, v10

    const v3, 0x3d8f5c29    # 0.07f

    mul-float/2addr v15, v3

    mul-float v15, v15, v18

    sub-float/2addr v2, v15

    const/16 v3, 0x8

    aput v2, v0, v3

    .line 303
    iget-object v2, v1, Lcom/vino/car3dwall/Orbit;->lens:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    neg-float v2, v2

    const/16 v3, 0x9

    aput v2, v0, v3

    .line 304
    iget-object v2, v1, Lcom/vino/car3dwall/Orbit;->vp:[F

    iget-object v3, v1, Lcom/vino/car3dwall/Orbit;->view:[F

    const/16 v28, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    move-object/from16 v23, v2

    move-object/from16 v25, v0

    move-object/from16 v27, v3

    invoke-static/range {v23 .. v28}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    monitor-exit p0

    return v22

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
