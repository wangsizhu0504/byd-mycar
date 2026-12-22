.class final Lcom/vino/car3dwall/BydReader;
.super Ljava/lang/Object;
.source "BydReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/BydReader$Device;
    }
.end annotation


# static fields
.field private static final AREAS:[Ljava/lang/String;

.field private static final TEMPERATURE_AREAS:[I


# instance fields
.field private final area:[I

.field private final body:Lcom/vino/car3dwall/BydReader$Device;

.field private final gearbox:Lcom/vino/car3dwall/BydReader$Device;

.field private final instrument:Lcom/vino/car3dwall/BydReader$Device;

.field private final invalid:I

.field private final lights:Lcom/vino/car3dwall/BydReader$Device;

.field private final tyres:Lcom/vino/car3dwall/BydReader$Device;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 12
    const-string v0, "LEFT_REAR"

    const-string v1, "RIGHT_REAR"

    const-string v2, "LEFT_FRONT"

    const-string v3, "RIGHT_FRONT"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/BydReader;->AREAS:[Ljava/lang/String;

    const/4 v0, 0x4

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, 0x1

    .line 14
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/BydReader;->TEMPERATURE_AREAS:[I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 74
    new-instance v1, Lcom/vino/car3dwall/BydReader$Device;

    const-string v0, "bodywork.BYDAutoBodyworkDevice"

    invoke-direct {v1, p1, v0}, Lcom/vino/car3dwall/BydReader$Device;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v2, Lcom/vino/car3dwall/BydReader$Device;

    const-string v0, "light.BYDAutoLightDevice"

    invoke-direct {v2, p1, v0}, Lcom/vino/car3dwall/BydReader$Device;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v3, Lcom/vino/car3dwall/BydReader$Device;

    const-string v0, "tyre.BYDAutoTyreDevice"

    invoke-direct {v3, p1, v0}, Lcom/vino/car3dwall/BydReader$Device;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v4, Lcom/vino/car3dwall/BydReader$Device;

    const-string v0, "instrument.BYDAutoInstrumentDevice"

    invoke-direct {v4, p1, v0}, Lcom/vino/car3dwall/BydReader$Device;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v5, Lcom/vino/car3dwall/BydReader$Device;

    const-string v0, "gearbox.BYDAutoGearboxDevice"

    invoke-direct {v5, p1, v0}, Lcom/vino/car3dwall/BydReader$Device;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/BydReader;-><init>(Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;)V

    return-void
.end method

.method constructor <init>(Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;Lcom/vino/car3dwall/BydReader$Device;)V
    .locals 2

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 16
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/vino/car3dwall/BydReader;->area:[I

    .line 82
    iput-object p1, p0, Lcom/vino/car3dwall/BydReader;->body:Lcom/vino/car3dwall/BydReader$Device;

    iput-object p2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    iput-object p3, p0, Lcom/vino/car3dwall/BydReader;->tyres:Lcom/vino/car3dwall/BydReader$Device;

    iput-object p4, p0, Lcom/vino/car3dwall/BydReader;->instrument:Lcom/vino/car3dwall/BydReader$Device;

    .line 83
    iput-object p5, p0, Lcom/vino/car3dwall/BydReader;->gearbox:Lcom/vino/car3dwall/BydReader$Device;

    const/4 p1, 0x0

    :goto_0
    if-ge p1, v0, :cond_0

    .line 84
    iget-object p2, p0, Lcom/vino/car3dwall/BydReader;->area:[I

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "TYRE_COMMAND_AREA_"

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p5, Lcom/vino/car3dwall/BydReader;->AREAS:[Ljava/lang/String;

    aget-object p5, p5, p1

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4, p1}, Lcom/vino/car3dwall/BydReader$Device;->constant(Ljava/lang/String;I)I

    move-result p4

    aput p4, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 85
    :cond_0
    const-string p1, "TYRE_COMMAND_INVALID_VALUE"

    const/4 p2, -0x1

    invoke-virtual {p3, p1, p2}, Lcom/vino/car3dwall/BydReader$Device;->constant(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/vino/car3dwall/BydReader;->invalid:I

    return-void
.end method

.method private static put(Ljava/util/Map;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Number;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 98
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/vino/car3dwall/Readings;->value(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 99
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method available()Z
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->body:Lcom/vino/car3dwall/BydReader$Device;

    invoke-static {v0}, Lcom/vino/car3dwall/BydReader$Device;->access$000(Lcom/vino/car3dwall/BydReader$Device;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    invoke-static {v0}, Lcom/vino/car3dwall/BydReader$Device;->access$000(Lcom/vino/car3dwall/BydReader$Device;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->tyres:Lcom/vino/car3dwall/BydReader$Device;

    invoke-static {v0}, Lcom/vino/car3dwall/BydReader$Device;->access$000(Lcom/vino/car3dwall/BydReader$Device;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->instrument:Lcom/vino/car3dwall/BydReader$Device;

    invoke-static {v0}, Lcom/vino/car3dwall/BydReader$Device;->access$000(Lcom/vino/car3dwall/BydReader$Device;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->gearbox:Lcom/vino/car3dwall/BydReader$Device;

    invoke-static {v0}, Lcom/vino/car3dwall/BydReader$Device;->access$000(Lcom/vino/car3dwall/BydReader$Device;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method read()Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Number;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    .line 104
    const-string v4, "getDoorState"

    if-ge v2, v3, :cond_2

    .line 105
    sget-object v3, Lcom/vino/car3dwall/CarState;->SIDES:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 106
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "body.doors."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".state"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/vino/car3dwall/BydReader;->body:Lcom/vino/car3dwall/BydReader$Device;

    add-int/lit8 v7, v2, 0x1

    filled-new-array {v7}, [I

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v4

    invoke-static {v0, v5, v4}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 107
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "body.windows."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".position"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/vino/car3dwall/BydReader;->body:Lcom/vino/car3dwall/BydReader$Device;

    const-string v6, "getWindowOpenPercent"

    filled-new-array {v7}, [I

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v5

    invoke-static {v0, v4, v5}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 108
    iget-object v4, p0, Lcom/vino/car3dwall/BydReader;->instrument:Lcom/vino/car3dwall/BydReader$Device;

    sget-object v5, Lcom/vino/car3dwall/BydReader;->TEMPERATURE_AREAS:[I

    aget v5, v5, v2

    filled-new-array {v5}, [I

    move-result-object v5

    const-string v6, "getWheelTemperature"

    invoke-virtual {v4, v6, v5}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v4

    .line 109
    const-string v5, "tyre."

    if-ltz v4, :cond_0

    const/16 v6, 0x96

    if-gt v4, v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".temperature"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    :cond_0
    iget-object v4, p0, Lcom/vino/car3dwall/BydReader;->tyres:Lcom/vino/car3dwall/BydReader$Device;

    iget-object v6, p0, Lcom/vino/car3dwall/BydReader;->area:[I

    aget v2, v6, v2

    filled-new-array {v2}, [I

    move-result-object v2

    const-string v6, "getTyrePressureValue"

    invoke-virtual {v4, v6, v2}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    if-lez v2, :cond_1

    .line 111
    iget v4, p0, Lcom/vino/car3dwall/BydReader;->invalid:I

    if-eq v2, v4, :cond_1

    const/16 v4, 0xffc

    if-ge v2, v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".pressure"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    int-to-double v4, v2

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    move v2, v7

    goto/16 :goto_0

    .line 113
    :cond_2
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->body:Lcom/vino/car3dwall/BydReader$Device;

    const/4 v3, 0x6

    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v4, "body.tailgate.state"

    invoke-static {v0, v4, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 114
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->body:Lcom/vino/car3dwall/BydReader$Device;

    const-string v4, "getSunroofPosition"

    new-array v5, v1, [I

    invoke-virtual {v2, v4, v5}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v4, "body.sunroof.position"

    invoke-static {v0, v4, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 115
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const/4 v4, 0x1

    filled-new-array {v4}, [I

    move-result-object v5

    const-string v6, "getLightStatus"

    invoke-virtual {v2, v6, v5}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v5, "light.side"

    invoke-static {v0, v5, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 116
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const/4 v5, 0x2

    filled-new-array {v5}, [I

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v7, "light.lowBeam"

    invoke-static {v0, v7, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 117
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const/4 v7, 0x3

    filled-new-array {v7}, [I

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v7, "light.highBeam"

    invoke-static {v0, v7, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 118
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v2, v6, v3}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v3, "light.frontFog"

    invoke-static {v0, v3, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 119
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const/4 v3, 0x7

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v2, v6, v3}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v3, "light.rearFog"

    invoke-static {v0, v3, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 120
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const-string v3, "getStopLightState"

    new-array v6, v1, [I

    invoke-virtual {v2, v3, v6}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v3, "light.brake"

    invoke-static {v0, v3, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 121
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->gearbox:Lcom/vino/car3dwall/BydReader$Device;

    const-string v3, "getCurrentGear"

    new-array v6, v1, [I

    invoke-virtual {v2, v3, v6}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v3, "driving.gear"

    invoke-static {v0, v3, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 122
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const-string v3, "getDoubleFlashLightState"

    new-array v6, v1, [I

    invoke-virtual {v2, v3, v6}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    const-string v3, "light.hazard"

    invoke-static {v0, v3, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    .line 123
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const-string v3, "getDayRunningLightState"

    new-array v6, v1, [I

    invoke-virtual {v2, v3, v6}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    if-gez v2, :cond_3

    .line 124
    iget-object v2, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const-string v3, "getDayTimeLightState"

    new-array v6, v1, [I

    invoke-virtual {v2, v3, v6}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v2

    .line 125
    :cond_3
    const-string v3, "light.daytimeRunning"

    invoke-static {v0, v3, v2}, Lcom/vino/car3dwall/BydReader;->put(Ljava/util/Map;Ljava/lang/String;I)V

    move v2, v4

    :goto_1
    if-gt v2, v5, :cond_7

    .line 127
    iget-object v3, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    const-string v6, "getTurnLightState"

    filled-new-array {v2}, [I

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lcom/vino/car3dwall/BydReader$Device;->read(Ljava/lang/String;[I)I

    move-result v3

    if-lt v3, v4, :cond_6

    const/16 v6, 0x9

    if-gt v3, v6, :cond_6

    if-ne v2, v4, :cond_4

    .line 129
    const-string v6, "left"

    goto :goto_2

    :cond_4
    const-string v6, "right"

    :goto_2
    const-string v7, "light.turnSignal."

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-ne v3, v4, :cond_5

    move v3, v1

    goto :goto_3

    :cond_5
    move v3, v4

    :goto_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_7
    return-object v0
.end method

.method status(I)Ljava/lang/String;
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->body:Lcom/vino/car3dwall/BydReader$Device;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BydReader$Device;->denied:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->lights:Lcom/vino/car3dwall/BydReader$Device;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BydReader$Device;->denied:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->tyres:Lcom/vino/car3dwall/BydReader$Device;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BydReader$Device;->denied:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->instrument:Lcom/vino/car3dwall/BydReader$Device;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BydReader$Device;->denied:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/vino/car3dwall/BydReader;->gearbox:Lcom/vino/car3dwall/BydReader$Device;

    iget-boolean v0, v0, Lcom/vino/car3dwall/BydReader$Device;->denied:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-lez p1, :cond_3

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u9879"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_2

    const-string p1, " \u00b7 \u90e8\u5206\u53d7\u9650"

    goto :goto_2

    :cond_2
    const-string p1, ""

    :goto_2
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    if-eqz v0, :cond_4

    .line 93
    const-string p1, "\u6743\u9650\u53d7\u9650"

    return-object p1

    .line 94
    :cond_4
    invoke-virtual {p0}, Lcom/vino/car3dwall/BydReader;->available()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "\u65e0\u6709\u6548\u8bfb\u6570"

    goto :goto_3

    :cond_5
    const-string p1, "\u63a5\u53e3\u4e0d\u53ef\u7528"

    :goto_3
    return-object p1
.end method
