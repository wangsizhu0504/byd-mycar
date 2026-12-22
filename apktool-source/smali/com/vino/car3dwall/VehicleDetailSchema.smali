.class final Lcom/vino/car3dwall/VehicleDetailSchema;
.super Ljava/lang/Object;
.source "VehicleDetailSchema.java"


# static fields
.field private static final CONTEXT:Ljava/lang/String; = "sid seq ms host model"

.field private static final DOORS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final FIELDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PRESSURES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final WINDOWS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 9
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/vino/car3dwall/VehicleDetailSchema;->DOORS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/vino/car3dwall/VehicleDetailSchema;->WINDOWS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/vino/car3dwall/VehicleDetailSchema;->PRESSURES:Ljava/util/Set;

    .line 11
    const-string v0, "rearLeft"

    const-string v1, "rearRight"

    const-string v2, "frontLeft"

    const-string v3, "frontRight"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    aget-object v2, v0, v1

    .line 12
    sget-object v3, Lcom/vino/car3dwall/VehicleDetailSchema;->DOORS:Ljava/util/Set;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "body.doors."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".state"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v3, Lcom/vino/car3dwall/VehicleDetailSchema;->WINDOWS:Ljava/util/Set;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "body.windows."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".position"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 13
    sget-object v3, Lcom/vino/car3dwall/VehicleDetailSchema;->PRESSURES:Ljava/util/Set;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "tyre."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".pressure"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v3, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".temperature"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 15
    :cond_0
    sget-object v0, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    sget-object v1, Lcom/vino/car3dwall/VehicleDetailSchema;->DOORS:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    sget-object v1, Lcom/vino/car3dwall/VehicleDetailSchema;->WINDOWS:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    sget-object v1, Lcom/vino/car3dwall/VehicleDetailSchema;->PRESSURES:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 16
    const-string v14, "driving.gear"

    const-string v15, "display.dayNightMode"

    const-string v2, "body.sunroof.position"

    const-string v3, "body.tailgate.state"

    const-string v4, "light.turnSignal.left"

    const-string v5, "light.turnSignal.right"

    const-string v6, "light.hazard"

    const-string v7, "light.lowBeam"

    const-string v8, "light.highBeam"

    const-string v9, "light.side"

    const-string v10, "light.daytimeRunning"

    const-string v11, "light.brake"

    const-string v12, "light.frontFog"

    const-string v13, "light.rearFog"

    filled-new-array/range {v2 .. v15}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static allows(Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 14

    const/4 v0, 0x0

    if-eqz p1, :cond_16

    .line 103
    const-string v1, "sid"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-wide/16 v2, 0x1

    const-wide/32 v4, 0x7fffffff

    invoke-static {v1, v2, v3, v4, v5}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "seq"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v2, v3, v4, v5}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "ms"

    .line 104
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-wide/16 v6, 0x0

    const-wide v8, 0x7fffffffffffffffL

    invoke-static {v1, v6, v7, v8, v9}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "host"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v10, "bydmodule uisetting unknown"

    invoke-static {v1, v10}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 105
    const-string v1, "model"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v10, "han-dmi-2023 han-ev handm2020 tang-dmi-2025 tang-dmp-2024 qinl qinplusdmi songpro songplusdmi2021 songplusdmi2023 songplusev2023 quzhujian05dmi2022 haiouev2023 haitunev2023 haibaoev2023 haibao06dmi haibao07dmi2024"

    invoke-static {v1, v10}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 106
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v10, 0x1

    const/4 v11, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "session"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v11, 0x5

    goto :goto_0

    :sswitch_1
    const-string v1, "decision"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v11, 0x4

    goto :goto_0

    :sswitch_2
    const-string v1, "snapshot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v11, 0x3

    goto :goto_0

    :sswitch_3
    const-string v1, "query"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v11, 0x2

    goto :goto_0

    :sswitch_4
    const-string v1, "window_batch"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    move v11, v10

    goto :goto_0

    :sswitch_5
    const-string v1, "capabilities"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    move v11, v0

    .line 138
    :goto_0
    const-string p0, "field"

    const-string v1, "reason"

    const-string v12, "request"

    const-string v13, "phase"

    packed-switch v11, :pswitch_data_0

    return v0

    .line 108
    :pswitch_0
    const-string p0, "sid seq ms host model phase trigger"

    invoke-static {p1, v13, p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 109
    invoke-virtual {p1, v13}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "visible bind ready authorized revoked resubscribe disconnect host_closing open_failed"

    invoke-static {p0, v1}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 110
    const-string p0, "trigger"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "cold_start visibility_resume acc_wake refresh reconnect authorization resubscribe disconnect"

    invoke-static {p0, p1}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    :cond_7
    move v0, v10

    :cond_8
    return v0

    .line 124
    :pswitch_1
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 125
    const-string v6, "field source before after reason"

    const-string v7, "sid seq ms host model field source raw unit unit_status before after reason request theme_source"

    invoke-static {p1, v6, v7}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e

    sget-object v6, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    .line 126
    invoke-interface {v6, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    const-string v6, "source"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "push query"

    invoke-static {v6, v7}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e

    const-string v6, "before"

    .line 127
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/vino/car3dwall/VehicleDetailSchema;->nullable(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    const-string v6, "after"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/vino/car3dwall/VehicleDetailSchema;->nullable(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    .line 128
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v6, "first changed invalid_null invalid_value invalid_type invalid_unit calibrated filled newer_push first_after_request push_priority unverified_encoding not_requested"

    invoke-static {v1, v6}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 129
    const-string v1, "raw"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/VehicleDetailSchema;->nullable(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 130
    :cond_9
    const-string v1, "unit"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    sget-object v6, Lcom/vino/car3dwall/VehicleDetailSchema;->PRESSURES:Ljava/util/Set;

    invoke-interface {v6, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/VehicleDetailSchema;->nullable(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 131
    :cond_a
    const-string v1, "unit_status"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    sget-object v6, Lcom/vino/car3dwall/VehicleDetailSchema;->PRESSURES:Ljava/util/Set;

    invoke-interface {v6, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v6, "explicit inherited missing"

    invoke-static {v1, v6}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 132
    :cond_b
    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v2, v3, v4, v5}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 133
    :cond_c
    const-string v1, "theme_source"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    const-string v2, "display.dayNightMode"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "vehicle system time manual"

    invoke-static {p0, p1}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_e

    :cond_d
    move v0, v10

    :cond_e
    return v0

    .line 114
    :pswitch_2
    const-string p0, "stage values missing"

    const-string v1, "sid seq ms host model stage values missing"

    invoke-static {p1, p0, v1}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f

    const-string p0, "stage"

    .line 115
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "initial filled"

    invoke-static {p0, v1}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f

    const-string p0, "values"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->values(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_f

    const-string p0, "missing"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->fieldList(Lorg/json/JSONArray;)Z

    move-result p0

    if-eqz p0, :cond_f

    move v0, v10

    :cond_f
    return v0

    .line 117
    :pswitch_3
    const-string p0, "phase request"

    const-string v2, "sid seq ms host model phase request rtt_ms keys doors reason"

    invoke-static {p1, p0, v2}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 118
    invoke-virtual {p1, v13}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v2, "sent returned failed discarded"

    invoke-static {p0, v2}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v6, v7, v4, v5}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 119
    const-string p0, "rtt_ms"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v6, v7, v8, v9}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 120
    :cond_10
    const-string p0, "keys"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->fieldList(Lorg/json/JSONArray;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 121
    :cond_11
    const-string p0, "doors"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->doorMap(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 122
    :cond_12
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "stale_session stale_request stale_stream host_error send_failed bad_data replaced"

    invoke-static {p0, p1}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    :cond_13
    move v0, v10

    :cond_14
    return v0

    .line 135
    :pswitch_4
    const-string v1, "field samples end"

    const-string v2, "sid seq ms host model field samples end"

    invoke-static {p1, v1, v2}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    sget-object v1, Lcom/vino/car3dwall/VehicleDetailSchema;->WINDOWS:Ljava/util/Set;

    .line 136
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_15

    const-string p0, "samples"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->windowSamples(Lorg/json/JSONArray;)Z

    move-result p0

    if-eqz p0, :cond_15

    const-string p0, "end"

    .line 137
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "timer quiet endpoint limit export hidden revoked resubscribe disconnect"

    invoke-static {p0, p1}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_15

    move v0, v10

    :cond_15
    return v0

    .line 112
    :pswitch_5
    const-string p0, "sid seq ms host model fields"

    const-string v1, "fields"

    invoke-static {p1, v1, p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->capabilityMap(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_16

    move v0, v10

    :cond_16
    :goto_1
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x58aaf04a -> :sswitch_5
        -0x2efd9dd5 -> :sswitch_4
        0x66f18c8 -> :sswitch_3
        0x10fad5c4 -> :sswitch_2
        0x21b82fdc -> :sswitch_1
        0x76508296 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static capabilityMap(Lorg/json/JSONObject;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 54
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    sget-object v2, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-le v1, v2, :cond_0

    goto/16 :goto_2

    .line 55
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 56
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 57
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 58
    sget-object v4, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "status sub query"

    const-string v4, "status sub query allowed"

    invoke-static {v3, v2, v4}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "status"

    .line 59
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "undeclared filtered unreadable selected probe_only"

    invoke-static {v2, v4}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "sub"

    .line 60
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "none native poll unknown"

    invoke-static {v2, v4}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "query"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Boolean;

    if-nez v2, :cond_2

    goto :goto_1

    .line 61
    :cond_2
    const-string v2, "allowed"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 62
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 63
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0x20

    if-le v3, v4, :cond_3

    goto :goto_1

    :cond_3
    move v3, v0

    .line 64
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/vino/car3dwall/VehicleDetailSchema;->reading(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return v0

    :cond_6
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_2
    return v0
.end method

.method private static choice(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 3

    .line 21
    instance-of v0, p0, Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 22
    :cond_0
    check-cast p0, Ljava/lang/String;

    .line 24
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static doorMap(Lorg/json/JSONObject;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 78
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    sget-object v2, Lcom/vino/car3dwall/VehicleDetailSchema;->DOORS:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 80
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 81
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 82
    sget-object v4, Lcom/vino/car3dwall/VehicleDetailSchema;->DOORS:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "seen prior revision"

    invoke-static {v3, v2, v2}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "seen"

    .line 83
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_2

    const-string v2, "prior"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/vino/car3dwall/VehicleDetailSchema;->nullable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "revision"

    .line 84
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-wide/16 v3, 0x0

    const-wide/32 v5, 0x7fffffff

    invoke-static {v2, v3, v4, v5, v6}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_2
    return v0

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_0
    return v0
.end method

.method private static fieldList(Lorg/json/JSONArray;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 45
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    sget-object v2, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-le v1, v2, :cond_0

    goto :goto_2

    .line 46
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    move v2, v0

    .line 47
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 48
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    .line 49
    sget-object v4, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_2
    return v0
.end method

.method private static integer(Ljava/lang/Object;JJ)Z
    .locals 4

    .line 33
    instance-of v0, p0, Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_0

    return v1

    .line 34
    :cond_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    cmp-long p0, v2, p1

    if-ltz p0, :cond_1

    cmp-long p0, v2, p3

    if-gtz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static nullable(Ljava/lang/Object;)Z
    .locals 1

    .line 43
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-eq p0, v0, :cond_1

    invoke-static {p0}, Lcom/vino/car3dwall/VehicleDetailSchema;->reading(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static number(Ljava/lang/Object;DD)Z
    .locals 4

    .line 38
    instance-of v0, p0, Ljava/lang/Number;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 39
    :cond_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    cmpl-double p0, v2, p1

    if-ltz p0, :cond_1

    cmpg-double p0, v2, p3

    if-gtz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static reading(Ljava/lang/Object;)Z
    .locals 4

    const-wide/high16 v0, -0x3f20000000000000L    # -32768.0

    const-wide v2, 0x40efffe000000000L    # 65535.0

    .line 42
    invoke-static {p0, v0, v1, v2, v3}, Lcom/vino/car3dwall/VehicleDetailSchema;->number(Ljava/lang/Object;DD)Z

    move-result p0

    return p0
.end method

.method private static shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 28
    :cond_0
    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 29
    :cond_2
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/vino/car3dwall/VehicleDetailSchema;->choice(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    return v0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method private static values(Lorg/json/JSONObject;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 70
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    sget-object v2, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 72
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 73
    sget-object v3, Lcom/vino/car3dwall/VehicleDetailSchema;->FIELDS:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/vino/car3dwall/VehicleDetailSchema;->reading(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_2
    return v0

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_0
    return v0
.end method

.method private static windowSamples(Lorg/json/JSONArray;)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 89
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v2, 0x18

    if-le v1, v2, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 v1, 0x0

    move v3, v0

    move-wide v4, v1

    .line 91
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_3

    .line 92
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 93
    const-string v7, "seq ms value"

    invoke-static {v6, v7, v7}, Lcom/vino/car3dwall/VehicleDetailSchema;->shape(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 94
    const-string v7, "seq"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    const-wide/16 v9, 0x1

    add-long/2addr v4, v9

    const-wide/32 v9, 0x7fffffff

    invoke-static {v8, v4, v5, v9, v10}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "ms"

    .line 96
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-wide v8, 0x7fffffffffffffffL

    invoke-static {v4, v1, v2, v8, v9}, Lcom/vino/car3dwall/VehicleDetailSchema;->integer(Ljava/lang/Object;JJ)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "value"

    .line 97
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-wide/16 v8, 0x0

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    invoke-static {v4, v8, v9, v10, v11}, Lcom/vino/car3dwall/VehicleDetailSchema;->number(Ljava/lang/Object;DD)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 98
    :cond_1
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_2
    return v0
.end method
