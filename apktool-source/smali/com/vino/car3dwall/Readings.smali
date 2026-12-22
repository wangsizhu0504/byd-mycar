.class final Lcom/vino/car3dwall/Readings;
.super Ljava/lang/Object;
.source "Readings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vino/car3dwall/Readings$Query;,
        Lcom/vino/car3dwall/Readings$Datum;
    }
.end annotation


# static fields
.field private static final INVALID_TYPE:Ljava/lang/Object;

.field private static final NEEDED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private accepted:Z

.field private final calibrated:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private capabilitySummary:Lorg/json/JSONObject;

.field private current:Lorg/json/JSONObject;

.field private fogProbe:Lorg/json/JSONObject;

.field private final lastInvalid:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lost:Z

.field private final paths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pending:Lcom/vino/car3dwall/Readings$Query;

.field private pressures:Lorg/json/JSONObject;

.field private probeChanged:Z

.field private probeLost:Z

.field private final pushed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final queryable:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rearFog12:Z

.field private rearFogHanOnly:Z

.field private repeatDoor:Z

.field private final revisions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private streamGeneration:J

.field private final subscriptions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private trace:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private units:Lorg/json/JSONObject;

.field private final unmappedFog:Ljava/util/Set;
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
    .locals 1

    .line 35
    invoke-static {}, Lcom/vino/car3dwall/Readings;->keys()Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/vino/car3dwall/Readings;->NEEDED:Ljava/util/Set;

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/vino/car3dwall/Readings;->INVALID_TYPE:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->paths:Ljava/util/Map;

    .line 16
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->subscriptions:Ljava/util/Set;

    .line 17
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    .line 18
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->calibrated:Ljava/util/Set;

    .line 19
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->unmappedFog:Ljava/util/Set;

    .line 22
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->revisions:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->lastInvalid:Ljava/util/Map;

    .line 28
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    .line 29
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    .line 30
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->units:Lorg/json/JSONObject;

    .line 31
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->pressures:Lorg/json/JSONObject;

    .line 32
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->fogProbe:Lorg/json/JSONObject;

    return-void
.end method

.method private apply(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    move-object v7, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v0, 0x0

    const/4 v3, 0x1

    if-eqz p3, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v0

    .line 412
    :goto_0
    const-string v5, ".pressure"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    .line 413
    iget-object v6, v7, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/vino/car3dwall/Readings;->number(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v6

    if-nez v4, :cond_1

    .line 414
    invoke-direct/range {p0 .. p1}, Lcom/vino/car3dwall/Readings;->observe(Ljava/lang/String;)V

    .line 415
    :cond_1
    iget-object v8, v7, Lcom/vino/car3dwall/Readings;->unmappedFog:Ljava/util/Set;

    invoke-interface {v8, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 416
    iget-object v0, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-direct {p0, v1, v0, v4}, Lcom/vino/car3dwall/Readings;->probe(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 417
    iget-object v0, v7, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz v0, :cond_3

    iget-object v0, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/Number;

    if-eqz v0, :cond_2

    const-string v0, "unverified_encoding"

    goto :goto_1

    :cond_2
    iget-object v0, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->invalid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Readings;->decision(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)V

    :cond_3
    return-void

    .line 423
    :cond_4
    iget-boolean v8, v2, Lcom/vino/car3dwall/Readings$Datum;->parentFault:Z

    const/4 v9, 0x0

    if-eqz v8, :cond_7

    if-eqz v4, :cond_5

    .line 424
    iget-object v5, v7, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 425
    :cond_5
    invoke-direct {p0, v1, v4}, Lcom/vino/car3dwall/Readings;->clear(Ljava/lang/String;Z)V

    .line 426
    iget-object v5, v7, Lcom/vino/car3dwall/Readings;->pressures:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 427
    iget-object v5, v7, Lcom/vino/car3dwall/Readings;->units:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 429
    :cond_6
    iget-object v5, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-static {v5}, Lcom/vino/car3dwall/Readings;->invalid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move v10, v0

    move-object v11, v9

    :goto_2
    move-object v9, v5

    goto/16 :goto_8

    :cond_7
    if-eqz v5, :cond_12

    .line 431
    iget-boolean v5, v2, Lcom/vino/car3dwall/Readings$Datum;->hasRaw:Z

    if-eqz v5, :cond_8

    iget-object v5, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-static {v5}, Lcom/vino/car3dwall/Readings;->numericCell(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    goto :goto_3

    :cond_8
    move-object v5, v9

    .line 432
    :goto_3
    iget-boolean v8, v2, Lcom/vino/car3dwall/Readings$Datum;->hasUnit:Z

    if-eqz v8, :cond_9

    iget-object v8, v2, Lcom/vino/car3dwall/Readings$Datum;->unit:Ljava/lang/Object;

    invoke-static {v8}, Lcom/vino/car3dwall/Readings;->numericCell(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    goto :goto_4

    :cond_9
    move-object v8, v9

    .line 433
    :goto_4
    iget-object v10, v7, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz v10, :cond_c

    iget-boolean v10, v2, Lcom/vino/car3dwall/Readings$Datum;->hasRaw:Z

    if-eqz v10, :cond_a

    iget-object v10, v7, Lcom/vino/car3dwall/Readings;->pressures:Lorg/json/JSONObject;

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    :cond_a
    iget-boolean v10, v2, Lcom/vino/car3dwall/Readings$Datum;->hasUnit:Z

    if-eqz v10, :cond_c

    iget-object v10, v7, Lcom/vino/car3dwall/Readings;->units:Lorg/json/JSONObject;

    .line 434
    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    :cond_b
    move v10, v3

    goto :goto_5

    :cond_c
    move v10, v0

    .line 435
    :goto_5
    iget-boolean v11, v2, Lcom/vino/car3dwall/Readings$Datum;->hasRaw:Z

    if-eqz v11, :cond_d

    iget-object v11, v7, Lcom/vino/car3dwall/Readings;->pressures:Lorg/json/JSONObject;

    invoke-virtual {v11, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 436
    :cond_d
    iget-boolean v5, v2, Lcom/vino/car3dwall/Readings$Datum;->hasUnit:Z

    if-eqz v5, :cond_e

    iget-object v5, v7, Lcom/vino/car3dwall/Readings;->units:Lorg/json/JSONObject;

    invoke-virtual {v5, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 437
    :cond_e
    iget-object v5, v7, Lcom/vino/car3dwall/Readings;->units:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x3

    if-nez v5, :cond_f

    move v5, v8

    goto :goto_6

    .line 438
    :cond_f
    instance-of v11, v5, Ljava/lang/Number;

    if-eqz v11, :cond_10

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v13

    int-to-double v13, v13

    cmpl-double v11, v11, v13

    if-nez v11, :cond_10

    .line 439
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    goto :goto_6

    :cond_10
    const/4 v5, -0x1

    .line 440
    :goto_6
    iget-object v11, v7, Lcom/vino/car3dwall/Readings;->pressures:Lorg/json/JSONObject;

    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11, v5}, Lcom/vino/car3dwall/Readings;->bar(Ljava/lang/Object;I)Ljava/lang/Double;

    move-result-object v11

    if-nez v11, :cond_15

    if-lt v5, v3, :cond_11

    if-gt v5, v8, :cond_11

    .line 441
    iget-object v5, v7, Lcom/vino/car3dwall/Readings;->pressures:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/vino/car3dwall/Readings;->invalid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_2

    :cond_11
    const-string v5, "invalid_unit"

    goto/16 :goto_2

    .line 443
    :cond_12
    iget-boolean v5, v7, Lcom/vino/car3dwall/Readings;->rearFog12:Z

    if-eqz v5, :cond_13

    const-string v5, "light.rearFog"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    iget-object v5, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-static {v5}, Lcom/vino/car3dwall/Readings;->rearFog12Reading(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v5

    goto :goto_7

    :cond_13
    iget-object v5, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-static {v1, v5}, Lcom/vino/car3dwall/Readings;->value(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v5

    :goto_7
    if-nez v5, :cond_14

    .line 444
    iget-object v8, v2, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-static {v8}, Lcom/vino/car3dwall/Readings;->invalid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    move v10, v0

    move-object v11, v5

    move-object v9, v8

    goto :goto_8

    :cond_14
    move v10, v0

    move-object v11, v5

    :cond_15
    :goto_8
    if-nez v11, :cond_19

    if-eqz v4, :cond_16

    .line 447
    iget-object v0, v7, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    :cond_16
    invoke-direct {p0, v1, v4}, Lcom/vino/car3dwall/Readings;->clear(Ljava/lang/String;Z)V

    .line 448
    :cond_17
    iget-object v0, v7, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz v0, :cond_18

    iget-object v0, v7, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->number(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v8

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object v4, v9

    move-object v5, v6

    move-object v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Readings;->decision(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)V

    :cond_18
    return-void

    .line 451
    :cond_19
    iget-object v5, v7, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v5, v3

    if-eqz v6, :cond_1b

    .line 452
    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    invoke-virtual {v11}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    cmpl-double v8, v8, v12

    if-eqz v8, :cond_1a

    goto :goto_9

    :cond_1a
    move v8, v0

    goto :goto_a

    :cond_1b
    :goto_9
    move v8, v3

    .line 453
    :goto_a
    invoke-static/range {p1 .. p1}, Lcom/vino/car3dwall/Readings;->door(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1c

    if-eqz v4, :cond_1c

    invoke-static/range {p3 .. p3}, Lcom/vino/car3dwall/Readings$Query;->access$200(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1c

    move v0, v3

    .line 455
    :cond_1c
    invoke-static/range {p1 .. p1}, Lcom/vino/car3dwall/Readings;->door(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1e

    if-nez v0, :cond_1d

    if-nez v4, :cond_1e

    if-eqz v6, :cond_1e

    if-eqz v8, :cond_1e

    :cond_1d
    iget-object v9, v7, Lcom/vino/car3dwall/Readings;->calibrated:Ljava/util/Set;

    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 456
    :cond_1e
    iget-object v9, v7, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {v9, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez v4, :cond_1f

    .line 457
    iget-object v9, v7, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v9, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 458
    :cond_1f
    iput-boolean v3, v7, Lcom/vino/car3dwall/Readings;->accepted:Z

    .line 459
    iget-object v3, v7, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz v3, :cond_25

    if-nez v8, :cond_21

    if-nez v0, :cond_21

    if-nez v4, :cond_20

    if-nez v5, :cond_21

    :cond_20
    if-eqz v10, :cond_25

    :cond_21
    if-eqz v0, :cond_22

    .line 460
    const-string v0, "calibrated"

    :goto_b
    move-object v4, v0

    goto :goto_c

    :cond_22
    if-eqz v4, :cond_23

    const-string v0, "filled"

    goto :goto_b

    :cond_23
    if-eqz v5, :cond_24

    const-string v0, "first"

    goto :goto_b

    :cond_24
    const-string v0, "changed"

    goto :goto_b

    :goto_c
    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object v5, v6

    move-object v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/vino/car3dwall/Readings;->decision(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)V

    :cond_25
    return-void
.end method

.method private static bar(Ljava/lang/Object;I)Ljava/lang/Double;
    .locals 6

    .line 464
    instance-of v0, p0, Ljava/lang/Number;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 465
    :cond_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 466
    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_5

    const-wide/16 v4, 0x0

    cmpg-double p0, v2, v4

    if-ltz p0, :cond_5

    const-wide v4, 0x40aff80000000000L    # 4092.0

    cmpl-double p0, v2, v4

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    if-eq p1, p0, :cond_4

    const/4 p0, 0x2

    if-eq p1, p0, :cond_3

    const/4 p0, 0x3

    if-eq p1, p0, :cond_2

    return-object v1

    :cond_2
    const-wide/high16 p0, 0x4059000000000000L    # 100.0

    div-double/2addr v2, p0

    .line 471
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_3
    const-wide p0, 0x3f7c3dad3d430a1eL    # 0.006894757

    mul-double/2addr v2, p0

    .line 470
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_4
    const-wide/high16 p0, 0x4024000000000000L    # 10.0

    div-double/2addr v2, p0

    .line 469
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_0
    return-object v1
.end method

.method static bounded(Ljava/lang/Object;)Ljava/lang/Number;
    .locals 6

    .line 88
    instance-of v0, p0, Ljava/lang/Number;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 89
    :cond_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 90
    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_1

    const-wide/high16 v4, -0x3f20000000000000L    # -32768.0

    cmpl-double p0, v2, v4

    if-ltz p0, :cond_1

    const-wide v4, 0x40efffe000000000L    # 65535.0

    cmpg-double p0, v2, v4

    if-gtz p0, :cond_1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_1
    return-object v1
.end method

.method private canFill(Ljava/lang/String;)Z
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/vino/car3dwall/Readings;->door(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->calibrated:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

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

.method private clear(Ljava/lang/String;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 383
    iget-object p2, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/vino/car3dwall/Readings;->lost:Z

    .line 384
    :cond_0
    iget-object p2, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 385
    iget-object p2, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private static compatible(Lorg/json/JSONObject;ZZ)Z
    .locals 8

    .line 142
    const-string v0, "name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    const-string v1, "driving.gear"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "display.dayNightMode"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    .line 144
    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->fog(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    return v3

    :cond_0
    const/4 v4, 0x0

    if-eqz p1, :cond_b

    .line 146
    const-string p1, "type"

    const-string v5, "number"

    invoke-virtual {p0, p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_4

    .line 147
    :cond_1
    const-string v6, "allowedValues"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-nez v7, :cond_4

    .line 149
    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-static {v0}, Lcom/vino/car3dwall/Readings;->fog(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 150
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "subscriptionMode"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "native"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move v3, v4

    :cond_3
    :goto_0
    return v3

    .line 152
    :cond_4
    const-string p1, "light.rearFog"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {p0}, Lcom/vino/car3dwall/Readings;->rearFog12(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_5

    return p2

    :cond_5
    move p0, v4

    move p1, p0

    .line 154
    :goto_1
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge p0, p2, :cond_8

    .line 155
    invoke-virtual {v7, p0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/vino/car3dwall/Readings;->value(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p2

    if-nez p2, :cond_6

    return v4

    .line 157
    :cond_6
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-eqz v2, :cond_7

    .line 158
    div-int/lit8 p2, p2, 0x10

    sub-int/2addr p2, v3

    :cond_7
    shl-int p2, v3, p2

    or-int/2addr p1, p2

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_8
    if-eqz v1, :cond_9

    const/16 p0, 0xf

    goto :goto_2

    :cond_9
    const/4 p0, 0x3

    :goto_2
    if-ne p1, p0, :cond_a

    goto :goto_3

    :cond_a
    move v3, v4

    :goto_3
    return v3

    :cond_b
    :goto_4
    return v4
.end method

.method static count()I
    .locals 1

    .line 72
    sget-object v0, Lcom/vino/car3dwall/Readings;->NEEDED:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    return v0
.end method

.method private decision(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p4

    .line 394
    iget-object v1, v0, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-nez v1, :cond_0

    return-void

    :cond_0
    if-nez v13, :cond_1

    .line 395
    const-string v1, "push"

    goto :goto_0

    :cond_1
    const-string v1, "query"

    :goto_0
    move-object v4, v1

    const-string v7, "before"

    const-string v9, "after"

    const-string v1, "field"

    const-string v3, "source"

    const-string v5, "reason"

    move-object/from16 v2, p1

    move-object/from16 v6, p4

    move-object/from16 v8, p5

    move-object/from16 v10, p6

    filled-new-array/range {v1 .. v10}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v13, :cond_2

    .line 397
    iget v2, v13, Lcom/vino/car3dwall/Readings$Query;->diagnosticId:I

    if-lez v2, :cond_2

    iget v2, v13, Lcom/vino/car3dwall/Readings$Query;->diagnosticId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "request"

    invoke-static {v1, v3, v2}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 398
    :cond_2
    iget-boolean v2, v12, Lcom/vino/car3dwall/Readings$Datum;->hasRaw:Z

    if-eqz v2, :cond_3

    iget-object v2, v12, Lcom/vino/car3dwall/Readings$Datum;->raw:Ljava/lang/Object;

    invoke-static {v2}, Lcom/vino/car3dwall/Readings;->bounded(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v2

    const-string v3, "raw"

    invoke-static {v1, v3, v2}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 399
    :cond_3
    const-string v2, ".pressure"

    invoke-virtual {v11, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 400
    iget-boolean v2, v12, Lcom/vino/car3dwall/Readings$Datum;->hasUnit:Z

    if-eqz v2, :cond_4

    iget-object v2, v12, Lcom/vino/car3dwall/Readings$Datum;->unit:Ljava/lang/Object;

    goto :goto_1

    :cond_4
    iget-object v2, v0, Lcom/vino/car3dwall/Readings;->units:Lorg/json/JSONObject;

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 401
    :goto_1
    iget-boolean v3, v12, Lcom/vino/car3dwall/Readings$Datum;->hasUnit:Z

    if-eqz v3, :cond_5

    const-string v3, "explicit"

    goto :goto_2

    :cond_5
    if-nez v2, :cond_6

    const-string v3, "missing"

    goto :goto_2

    :cond_6
    const-string v3, "inherited"

    :goto_2
    const-string v4, "unit_status"

    invoke-static {v1, v4, v3}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 402
    iget-boolean v3, v12, Lcom/vino/car3dwall/Readings$Datum;->hasUnit:Z

    if-nez v3, :cond_7

    if-eqz v2, :cond_8

    :cond_7
    const-string v3, "unit"

    invoke-static {v2}, Lcom/vino/car3dwall/Readings;->bounded(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v2

    invoke-static {v1, v3, v2}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_8
    if-nez v13, :cond_a

    .line 404
    const-string v2, "invalid_"

    invoke-virtual {v14, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "unverified_encoding"

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 405
    :cond_9
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    .line 406
    iget-object v3, v0, Lcom/vino/car3dwall/Readings;->lastInvalid:Ljava/util/Map;

    invoke-interface {v3, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    return-void

    :cond_a
    if-nez v13, :cond_b

    .line 407
    iget-object v2, v0, Lcom/vino/car3dwall/Readings;->lastInvalid:Ljava/util/Map;

    invoke-interface {v2, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    :cond_b
    iget-object v2, v0, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    const-string v3, "decision"

    invoke-interface {v2, v3, v1}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private static door(Ljava/lang/String;)Z
    .locals 1

    .line 125
    const-string v0, "body.doors."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static fog(Ljava/lang/String;)Z
    .locals 1

    .line 122
    const-string v0, "light.frontFog"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "light.rearFog"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private input(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/vino/car3dwall/Readings$Datum;
    .locals 13

    .line 364
    const-string v0, ".pressure"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    .line 367
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "Unit"

    const/4 v5, 0x1

    if-nez v1, :cond_5

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 368
    :cond_0
    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->paths:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    if-nez p1, :cond_1

    return-object v3

    :cond_1
    move v1, v2

    .line 370
    :goto_0
    array-length v6, p1

    sub-int/2addr v6, v5

    if-ge v1, v6, :cond_4

    .line 371
    aget-object v6, p1, v1

    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    return-object v3

    .line 372
    :cond_2
    aget-object v6, p1, v1

    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 373
    instance-of p2, v9, Lorg/json/JSONObject;

    if-nez p2, :cond_3

    new-instance p1, Lcom/vino/car3dwall/Readings$Datum;

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v8, 0x1

    const/4 v10, 0x0

    move-object v7, p1

    invoke-direct/range {v7 .. v12}, Lcom/vino/car3dwall/Readings$Datum;-><init>(ZLjava/lang/Object;ZLjava/lang/Object;Z)V

    return-object p1

    .line 374
    :cond_3
    move-object p2, v9

    check-cast p2, Lorg/json/JSONObject;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 376
    :cond_4
    array-length v1, p1

    sub-int/2addr v1, v5

    aget-object p1, p1, v1

    .line 378
    :cond_5
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    move v9, v5

    goto :goto_1

    :cond_6
    move v9, v2

    :goto_1
    if-nez v7, :cond_7

    if-eqz v9, :cond_8

    .line 379
    :cond_7
    new-instance v3, Lcom/vino/car3dwall/Readings$Datum;

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x0

    move-object v6, v3

    invoke-direct/range {v6 .. v11}, Lcom/vino/car3dwall/Readings$Datum;-><init>(ZLjava/lang/Object;ZLjava/lang/Object;Z)V

    :cond_8
    return-object v3
.end method

.method private static invalid(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_2

    .line 390
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    instance-of p0, p0, Ljava/lang/Number;

    if-eqz p0, :cond_1

    const-string p0, "invalid_value"

    goto :goto_1

    :cond_1
    const-string p0, "invalid_type"

    goto :goto_1

    :cond_2
    :goto_0
    const-string p0, "invalid_null"

    :goto_1
    return-object p0
.end method

.method static varargs json([Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 4

    .line 76
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    .line 77
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-object v2, p0, v1

    check-cast v2, Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    aget-object v3, p0, v3

    invoke-static {v0, v2, v3}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static keys()Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 48
    const-string v1, "rearLeft"

    const-string v2, "rearRight"

    const-string v3, "frontLeft"

    const-string v4, "frontRight"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    aget-object v3, v1, v2

    .line 49
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "body.doors."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".state"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 50
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "body.windows."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".position"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 51
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "tyre."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".pressure"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 52
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".temperature"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    :cond_0
    const-string v1, "body.sunroof.position"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 55
    const-string v1, "body.tailgate.state"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 56
    const-string v1, "light.turnSignal.left"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 57
    const-string v1, "light.turnSignal.right"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 58
    const-string v1, "light.lowBeam"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 59
    const-string v1, "light.highBeam"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 60
    const-string v1, "light.hazard"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 61
    const-string v1, "light.daytimeRunning"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 62
    const-string v1, "light.side"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 63
    const-string v1, "light.brake"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 64
    const-string v1, "light.frontFog"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 65
    const-string v1, "light.rearFog"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 66
    const-string v1, "driving.gear"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 67
    const-string v1, "display.dayNightMode"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static number(Ljava/lang/Object;)Ljava/lang/Number;
    .locals 1

    .line 388
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static numericCell(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    if-eqz p0, :cond_3

    .line 40
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    instance-of v0, p0, Ljava/lang/Number;

    if-nez v0, :cond_1

    sget-object p0, Lcom/vino/car3dwall/Readings;->INVALID_TYPE:Ljava/lang/Object;

    return-object p0

    .line 42
    :cond_1
    invoke-static {p0}, Lcom/vino/car3dwall/Readings;->bounded(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p0

    if-nez p0, :cond_2

    const p0, 0x7fffffff

    .line 43
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    :cond_2
    return-object p0

    .line 40
    :cond_3
    :goto_0
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private observe(Ljava/lang/String;)V
    .locals 5

    .line 290
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->revisions:Ljava/util/Map;

    invoke-direct {p0, p1}, Lcom/vino/car3dwall/Readings;->revision(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private probe(Ljava/lang/String;Ljava/lang/Object;Z)V
    .locals 1

    .line 344
    invoke-static {p1, p2}, Lcom/vino/car3dwall/Readings;->value(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p2

    const/4 v0, 0x1

    if-nez p3, :cond_1

    if-eqz p2, :cond_0

    .line 346
    iget-object p3, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 347
    :cond_0
    iget-object p3, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeLost:Z

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    .line 349
    sget-object p2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 350
    :goto_1
    iget-object p3, p0, Lcom/vino/car3dwall/Readings;->fogProbe:Lorg/json/JSONObject;

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    iget-object p3, p0, Lcom/vino/car3dwall/Readings;->fogProbe:Lorg/json/JSONObject;

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    return-void

    .line 351
    :cond_3
    :try_start_0
    iget-object p3, p0, Lcom/vino/car3dwall/Readings;->fogProbe:Lorg/json/JSONObject;

    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeChanged:Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 352
    new-instance p2, Ljava/lang/AssertionError;

    invoke-direct {p2, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p2
.end method

.method static put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    if-nez p2, :cond_0

    .line 82
    :try_start_0
    sget-object p2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_0

    :catch_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 83
    :goto_1
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method private static rearFog12(Lorg/json/JSONObject;)Z
    .locals 9

    .line 128
    const-string v0, "allowedValues"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 129
    const-string v2, "type"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "number"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    move p0, v1

    move v2, p0

    .line 131
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge p0, v3, :cond_3

    .line 132
    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    .line 133
    instance-of v5, v3, Ljava/lang/Number;

    if-nez v5, :cond_1

    return v1

    .line 134
    :cond_1
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v3, v5, v7

    if-eqz v3, :cond_2

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    cmpl-double v3, v5, v7

    if-eqz v3, :cond_2

    return v1

    :cond_2
    double-to-int v3, v5

    shl-int v3, v4, v3

    or-int/2addr v2, v3

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x6

    if-ne v2, p0, :cond_4

    move v1, v4

    :cond_4
    :goto_1
    return v1
.end method

.method private static rearFog12Reading(Ljava/lang/Object;)Ljava/lang/Number;
    .locals 6

    .line 479
    instance-of v0, p0, Ljava/lang/Number;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 480
    :cond_0
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double p0, v2, v4

    if-nez p0, :cond_1

    const/4 p0, 0x1

    .line 481
    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    cmpl-double p0, v2, v4

    if-nez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    :goto_1
    return-object v1
.end method

.method private revision(Ljava/lang/String;)J
    .locals 3

    .line 289
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->revisions:Ljava/util/Map;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method static snapshotData(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3

    .line 267
    const-string v0, "data"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 268
    const-string v2, "result"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez v1, :cond_3

    if-nez p0, :cond_0

    goto :goto_1

    .line 270
    :cond_0
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    .line 271
    const-string v0, "values"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p0, v0

    :goto_0
    return-object p0

    :cond_3
    :goto_1
    return-object v1
.end method

.method static value(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Number;
    .locals 12

    .line 485
    instance-of v0, p1, Ljava/lang/Number;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 486
    :cond_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 487
    const-string p1, ".temperature"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-wide/high16 p0, -0x3fcc000000000000L    # -20.0

    cmpl-double p0, v2, p0

    if-ltz p0, :cond_1

    const-wide/high16 p0, 0x405e000000000000L    # 120.0

    cmpg-double p0, v2, p0

    if-gtz p0, :cond_1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_1
    return-object v1

    .line 488
    :cond_2
    const-string p1, ".position"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    const-wide/16 v4, 0x0

    if-eqz p1, :cond_4

    cmpl-double p0, v2, v4

    if-ltz p0, :cond_3

    const-wide/high16 p0, 0x4059000000000000L    # 100.0

    cmpg-double p0, v2, p0

    if-gtz p0, :cond_3

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_3
    return-object v1

    .line 489
    :cond_4
    const-string p1, "light.hazard"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    if-nez p1, :cond_11

    const-string p1, "light.daytimeRunning"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_0

    .line 490
    :cond_5
    const-string p1, "light.brake"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-wide/high16 v10, 0x4008000000000000L    # 3.0

    if-eqz p1, :cond_8

    cmpl-double p0, v2, v8

    if-eqz p0, :cond_6

    cmpl-double p0, v2, v6

    if-eqz p0, :cond_6

    cmpl-double p0, v2, v10

    if-nez p0, :cond_7

    :cond_6
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_7
    return-object v1

    .line 491
    :cond_8
    const-string p1, "driving.gear"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    cmpl-double p0, v2, v4

    if-eqz p0, :cond_9

    cmpl-double p0, v2, v8

    if-eqz p0, :cond_9

    cmpl-double p0, v2, v6

    if-eqz p0, :cond_9

    cmpl-double p0, v2, v10

    if-nez p0, :cond_a

    :cond_9
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_a
    return-object v1

    .line 492
    :cond_b
    const-string p1, "display.dayNightMode"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const-wide/high16 p0, 0x4030000000000000L    # 16.0

    cmpl-double p0, v2, p0

    if-eqz p0, :cond_c

    const-wide/high16 p0, 0x4040000000000000L    # 32.0

    cmpl-double p0, v2, p0

    if-nez p0, :cond_d

    :cond_c
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_d
    return-object v1

    :cond_e
    cmpl-double p0, v2, v4

    if-eqz p0, :cond_f

    cmpl-double p0, v2, v8

    if-nez p0, :cond_10

    .line 493
    :cond_f
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_10
    return-object v1

    :cond_11
    :goto_0
    cmpl-double p0, v2, v8

    if-eqz p0, :cond_12

    cmpl-double p0, v2, v6

    if-nez p0, :cond_13

    .line 489
    :cond_12
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_13
    return-object v1
.end method


# virtual methods
.method accepted()Z
    .locals 1

    .line 335
    iget-boolean v0, p0, Lcom/vino/car3dwall/Readings;->accepted:Z

    return v0
.end method

.method beginQuery(J)Lcom/vino/car3dwall/Readings$Query;
    .locals 13

    .line 293
    new-instance v6, Lcom/vino/car3dwall/Readings$Query;

    iget-wide v1, p0, Lcom/vino/car3dwall/Readings;->streamGeneration:J

    const/4 v5, 0x0

    move-object v0, v6

    move-wide v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/vino/car3dwall/Readings$Query;-><init>(JJLcom/vino/car3dwall/Readings$1;)V

    .line 294
    iget-object p1, p0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/vino/car3dwall/Readings;->canFill(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 295
    invoke-static {v6}, Lcom/vino/car3dwall/Readings$Query;->access$100(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/vino/car3dwall/Readings;->revision(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    invoke-static {p2}, Lcom/vino/car3dwall/Readings;->door(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v6}, Lcom/vino/car3dwall/Readings$Query;->access$200(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 298
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz p1, :cond_3

    sget-object p1, Lcom/vino/car3dwall/Readings;->NEEDED:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lcom/vino/car3dwall/Readings;->door(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 299
    invoke-static {v6}, Lcom/vino/car3dwall/Readings$Query;->access$300(Lcom/vino/car3dwall/Readings$Query;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-direct {p0, p2}, Lcom/vino/car3dwall/Readings;->revision(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const-string v7, "seen"

    const-string v9, "prior"

    const-string v11, "revision"

    filled-new-array/range {v7 .. v12}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 300
    :cond_3
    iput-object v6, p0, Lcom/vino/car3dwall/Readings;->pending:Lcom/vino/car3dwall/Readings$Query;

    return-object v6
.end method

.method beginStream()V
    .locals 5

    .line 231
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 232
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->revisions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 233
    iget-wide v0, p0, Lcom/vino/car3dwall/Readings;->streamGeneration:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/vino/car3dwall/Readings;->streamGeneration:J

    const/4 v0, 0x0

    .line 234
    iput-object v0, p0, Lcom/vino/car3dwall/Readings;->pending:Lcom/vino/car3dwall/Readings$Query;

    .line 235
    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->lastInvalid:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    const/4 v1, 0x0

    .line 236
    iput-boolean v1, p0, Lcom/vino/car3dwall/Readings;->repeatDoor:Z

    .line 237
    iget-object v2, p0, Lcom/vino/car3dwall/Readings;->calibrated:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 238
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    .line 239
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/vino/car3dwall/Readings;->units:Lorg/json/JSONObject;

    .line 240
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/vino/car3dwall/Readings;->pressures:Lorg/json/JSONObject;

    .line 241
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lcom/vino/car3dwall/Readings;->fogProbe:Lorg/json/JSONObject;

    .line 242
    iget-object v2, p0, Lcom/vino/car3dwall/Readings;->unmappedFog:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x1

    invoke-direct {p0, v3, v0, v4}, Lcom/vino/car3dwall/Readings;->probe(Ljava/lang/String;Ljava/lang/Object;Z)V

    goto :goto_0

    .line 243
    :cond_0
    iput-boolean v1, p0, Lcom/vino/car3dwall/Readings;->probeLost:Z

    iput-boolean v1, p0, Lcom/vino/car3dwall/Readings;->probeChanged:Z

    iput-boolean v1, p0, Lcom/vino/car3dwall/Readings;->lost:Z

    iput-boolean v1, p0, Lcom/vino/car3dwall/Readings;->accepted:Z

    return-void
.end method

.method capabilities()Lorg/json/JSONObject;
    .locals 2

    .line 250
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->capabilitySummary:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 251
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->capabilitySummary:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 252
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method current()Lorg/json/JSONObject;
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    return-object v0
.end method

.method fogProbe()Lorg/json/JSONObject;
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->fogProbe:Lorg/json/JSONObject;

    return-object v0
.end method

.method hasQueries()Z
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method lost()Z
    .locals 1

    .line 304
    iget-boolean v0, p0, Lcom/vino/car3dwall/Readings;->lost:Z

    return v0
.end method

.method merge(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 276
    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeLost:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeChanged:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->accepted:Z

    .line 277
    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->lost:Z

    .line 278
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->subscriptions:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 279
    invoke-direct {p0, v1, p1}, Lcom/vino/car3dwall/Readings;->input(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/vino/car3dwall/Readings$Datum;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    .line 280
    invoke-direct {p0, v1, v2, v3}, Lcom/vino/car3dwall/Readings;->apply(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;)V

    goto :goto_0

    .line 282
    :cond_1
    iget-object p1, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    return-object p1
.end method

.method missing()Lorg/json/JSONArray;
    .locals 4

    .line 260
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 261
    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/vino/car3dwall/Readings;->canFill(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method probeChanged()Z
    .locals 1

    .line 336
    iget-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeChanged:Z

    return v0
.end method

.method probeLost()Z
    .locals 1

    .line 337
    iget-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeLost:Z

    return v0
.end method

.method rearFogHanOnly()Z
    .locals 1

    .line 340
    iget-boolean v0, p0, Lcom/vino/car3dwall/Readings;->rearFogHanOnly:Z

    return v0
.end method

.method repeatDoor()Z
    .locals 1

    .line 305
    iget-boolean v0, p0, Lcom/vino/car3dwall/Readings;->repeatDoor:Z

    return v0
.end method

.method select(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 118
    invoke-virtual {p0, p1, v0}, Lcom/vino/car3dwall/Readings;->select(Lorg/json/JSONArray;Z)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method select(Lorg/json/JSONArray;Z)Lorg/json/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 164
    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/vino/car3dwall/Readings;->select(Lorg/json/JSONArray;ZZZ)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method select(Lorg/json/JSONArray;ZZZ)Lorg/json/JSONArray;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    .line 168
    iput-boolean v4, v0, Lcom/vino/car3dwall/Readings;->rearFogHanOnly:Z

    iput-boolean v4, v0, Lcom/vino/car3dwall/Readings;->rearFog12:Z

    .line 169
    iget-object v5, v0, Lcom/vino/car3dwall/Readings;->paths:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    .line 170
    iget-object v5, v0, Lcom/vino/car3dwall/Readings;->subscriptions:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 171
    iget-object v5, v0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 172
    iget-object v5, v0, Lcom/vino/car3dwall/Readings;->unmappedFog:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 173
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    move v6, v4

    move v7, v6

    .line 175
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    const-string v9, "name"

    const-string v10, "light.rearFog"

    if-ge v6, v8, :cond_1

    .line 176
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 177
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    add-int/lit8 v7, v7, 0x1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    move v6, v4

    .line 179
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    const-string v11, "native"

    const-string v12, "allowedValues"

    const-string v13, "none"

    const-string v14, "subscriptionMode"

    if-ge v6, v8, :cond_12

    .line 180
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_2

    goto/16 :goto_7

    .line 182
    :cond_2
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 183
    sget-object v15, Lcom/vino/car3dwall/Readings;->NEEDED:Ljava/util/Set;

    invoke-interface {v15, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_3

    goto/16 :goto_7

    .line 184
    :cond_3
    invoke-interface {v5, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-static {v8, v2, v3}, Lcom/vino/car3dwall/Readings;->compatible(Lorg/json/JSONObject;ZZ)Z

    move-result v15

    if-eqz v15, :cond_11

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_4

    const/4 v15, 0x1

    if-eq v7, v15, :cond_5

    goto/16 :goto_7

    :cond_4
    const/4 v15, 0x1

    .line 186
    :cond_5
    const-string v1, "readable"

    invoke-virtual {v8, v1, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 187
    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    const/4 v13, 0x1

    goto :goto_2

    :cond_6
    const/4 v13, 0x0

    :goto_2
    if-eqz v1, :cond_7

    .line 189
    const-string v1, "queryable"

    const/4 v15, 0x1

    invoke-virtual {v8, v1, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v15, 0x1

    goto :goto_3

    :cond_7
    const/4 v15, 0x0

    :goto_3
    if-eqz v13, :cond_8

    .line 190
    iget-object v1, v0, Lcom/vino/car3dwall/Readings;->subscriptions:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_8
    if-eqz v15, :cond_9

    .line 191
    iget-object v1, v0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9
    if-nez v13, :cond_a

    if-eqz v15, :cond_11

    .line 193
    :cond_a
    iget-object v1, v0, Lcom/vino/car3dwall/Readings;->paths:Ljava/util/Map;

    const-string v13, "\\."

    invoke-virtual {v4, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    invoke-interface {v1, v4, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    if-eqz v3, :cond_b

    if-eqz p4, :cond_b

    if-eqz v2, :cond_b

    .line 195
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "type"

    .line 196
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v13, "number"

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v15, 0x1

    goto :goto_4

    :cond_b
    const/4 v15, 0x0

    :goto_4
    iput-boolean v15, v0, Lcom/vino/car3dwall/Readings;->rearFogHanOnly:Z

    if-nez v15, :cond_d

    if-eqz v3, :cond_c

    .line 197
    invoke-static {v8}, Lcom/vino/car3dwall/Readings;->rearFog12(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_5

    :cond_c
    const/4 v15, 0x0

    goto :goto_6

    :cond_d
    :goto_5
    const/4 v15, 0x1

    :goto_6
    iput-boolean v15, v0, Lcom/vino/car3dwall/Readings;->rearFog12:Z

    .line 199
    :cond_e
    invoke-static {v4}, Lcom/vino/car3dwall/Readings;->fog(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    iget-boolean v1, v0, Lcom/vino/car3dwall/Readings;->rearFogHanOnly:Z

    if-nez v1, :cond_10

    :cond_f
    iget-object v1, v0, Lcom/vino/car3dwall/Readings;->unmappedFog:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 200
    :cond_10
    iget-object v1, v0, Lcom/vino/car3dwall/Readings;->unmappedFog:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_11
    :goto_7
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p1

    const/4 v4, 0x0

    goto/16 :goto_1

    .line 203
    :cond_12
    invoke-virtual/range {p0 .. p0}, Lcom/vino/car3dwall/Readings;->beginStream()V

    .line 205
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 206
    sget-object v4, Lcom/vino/car3dwall/Readings;->NEEDED:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 207
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/json/JSONObject;

    if-nez v8, :cond_13

    .line 208
    const-string v9, "undeclared"

    move-object/from16 v17, v9

    const/4 v9, 0x1

    goto :goto_b

    :cond_13
    invoke-static {v8, v2, v3}, Lcom/vino/car3dwall/Readings;->compatible(Lorg/json/JSONObject;ZZ)Z

    move-result v9

    if-eqz v9, :cond_18

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_14

    const/4 v9, 0x1

    if-eq v7, v9, :cond_15

    goto :goto_9

    :cond_14
    const/4 v9, 0x1

    .line 209
    :cond_15
    iget-object v15, v0, Lcom/vino/car3dwall/Readings;->paths:Ljava/util/Map;

    invoke-interface {v15, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_16

    const-string v15, "unreadable"

    goto :goto_a

    :cond_16
    iget-object v15, v0, Lcom/vino/car3dwall/Readings;->unmappedFog:Ljava/util/Set;

    invoke-interface {v15, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_17

    const-string v15, "probe_only"

    goto :goto_a

    :cond_17
    const-string v15, "selected"

    goto :goto_a

    :cond_18
    const/4 v9, 0x1

    .line 208
    :goto_9
    const-string v15, "filtered"

    :goto_a
    move-object/from16 v17, v15

    .line 210
    :goto_b
    const-string v15, "unknown"

    if-nez v8, :cond_19

    move-object v9, v13

    goto :goto_c

    :cond_19
    invoke-virtual {v8, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v9, v16

    .line 211
    :goto_c
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_1a

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_1a

    const-string v2, "poll"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    move-object/from16 v19, v15

    goto :goto_d

    :cond_1a
    move-object/from16 v19, v9

    .line 212
    :goto_d
    iget-object v2, v0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v21

    const-string v16, "status"

    const-string v18, "sub"

    const-string v20, "query"

    filled-new-array/range {v16 .. v21}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v8, :cond_1b

    const/4 v8, 0x0

    goto :goto_e

    .line 213
    :cond_1b
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    :goto_e
    if-eqz v8, :cond_1e

    .line 215
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    const/4 v15, 0x0

    :goto_f
    const/16 v3, 0x10

    move-object/from16 p4, v4

    .line 216
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v15, v3, :cond_1d

    .line 217
    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/vino/car3dwall/Readings;->bounded(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v3

    if-eqz v3, :cond_1c

    .line 218
    invoke-virtual {v9, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_1c
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v4, p4

    goto :goto_f

    .line 220
    :cond_1d
    const-string v3, "allowed"

    invoke-static {v2, v3, v9}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_10

    :cond_1e
    move-object/from16 p4, v4

    .line 222
    :goto_10
    invoke-static {v1, v6, v2}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    goto/16 :goto_8

    .line 224
    :cond_1f
    const-string v2, "fields"

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/vino/car3dwall/Readings;->capabilitySummary:Lorg/json/JSONObject;

    .line 225
    iget-object v1, v0, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz v1, :cond_20

    const-string v2, "capabilities"

    invoke-virtual/range {p0 .. p0}, Lcom/vino/car3dwall/Readings;->capabilities()Lorg/json/JSONObject;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 227
    :cond_20
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, v0, Lcom/vino/car3dwall/Readings;->subscriptions:Ljava/util/Set;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method snapshot(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 286
    invoke-virtual {p0, v0, v1}, Lcom/vino/car3dwall/Readings;->beginQuery(J)Lcom/vino/car3dwall/Readings$Query;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/vino/car3dwall/Readings;->snapshot(Lorg/json/JSONObject;Lcom/vino/car3dwall/Readings$Query;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method snapshot(Lorg/json/JSONObject;Lcom/vino/car3dwall/Readings$Query;)Lorg/json/JSONObject;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 308
    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeLost:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->probeChanged:Z

    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->accepted:Z

    .line 309
    iput-boolean v0, p0, Lcom/vino/car3dwall/Readings;->repeatDoor:Z

    if-eqz p2, :cond_f

    .line 310
    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->pending:Lcom/vino/car3dwall/Readings$Query;

    if-ne p2, v1, :cond_f

    iget-wide v1, p2, Lcom/vino/car3dwall/Readings$Query;->generation:J

    iget-wide v3, p0, Lcom/vino/car3dwall/Readings;->streamGeneration:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    goto/16 :goto_8

    :cond_0
    const/4 v1, 0x0

    .line 311
    iput-object v1, p0, Lcom/vino/car3dwall/Readings;->pending:Lcom/vino/car3dwall/Readings$Query;

    .line 312
    invoke-static {p2}, Lcom/vino/car3dwall/Readings$Query;->access$100(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "push_priority"

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 313
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    .line 314
    invoke-static {v6}, Lcom/vino/car3dwall/Readings;->door(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-static {p2}, Lcom/vino/car3dwall/Readings$Query;->access$200(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lcom/vino/car3dwall/Readings;->pushed:Ljava/util/Set;

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_1

    :cond_2
    move v4, v0

    .line 315
    :goto_1
    invoke-direct {p0, v6}, Lcom/vino/car3dwall/Readings;->revision(Ljava/lang/String;)J

    move-result-wide v7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v2, v7, v9

    if-eqz v2, :cond_3

    move v2, v5

    goto :goto_2

    :cond_3
    move v2, v0

    .line 316
    :goto_2
    invoke-direct {p0, v6, p1}, Lcom/vino/car3dwall/Readings;->input(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/vino/car3dwall/Readings$Datum;

    move-result-object v7

    if-eqz v4, :cond_4

    .line 317
    iget-object v8, p0, Lcom/vino/car3dwall/Readings;->calibrated:Ljava/util/Set;

    invoke-interface {v8, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-direct {p0, v6}, Lcom/vino/car3dwall/Readings;->canFill(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    iput-boolean v5, p0, Lcom/vino/car3dwall/Readings;->repeatDoor:Z

    :cond_4
    if-nez v7, :cond_5

    goto :goto_0

    .line 319
    :cond_5
    iget-object v5, p0, Lcom/vino/car3dwall/Readings;->queryable:Ljava/util/Set;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-direct {p0, v6}, Lcom/vino/car3dwall/Readings;->canFill(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    if-eqz v2, :cond_6

    goto :goto_3

    .line 324
    :cond_6
    invoke-direct {p0, v6, v7, p2}, Lcom/vino/car3dwall/Readings;->apply(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;)V

    goto :goto_0

    .line 320
    :cond_7
    :goto_3
    iget-object v5, p0, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz v5, :cond_1

    .line 321
    iget-object v5, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/vino/car3dwall/Readings;->number(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v11

    if-eqz v4, :cond_9

    .line 322
    const-string v3, "first_after_request"

    :cond_8
    :goto_4
    move-object v9, v3

    goto :goto_5

    :cond_9
    if-eqz v2, :cond_8

    const-string v3, "newer_push"

    goto :goto_4

    :goto_5
    move-object v5, p0

    move-object v8, p2

    move-object v10, v11

    invoke-direct/range {v5 .. v11}, Lcom/vino/car3dwall/Readings;->decision(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)V

    goto/16 :goto_0

    .line 326
    :cond_a
    iget-object v0, p0, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/vino/car3dwall/Readings;->NEEDED:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    invoke-static {p2}, Lcom/vino/car3dwall/Readings$Query;->access$100(Lcom/vino/car3dwall/Readings$Query;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->paths:Ljava/util/Map;

    invoke-interface {v1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 327
    invoke-direct {p0, v5, p1}, Lcom/vino/car3dwall/Readings;->input(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/vino/car3dwall/Readings$Datum;

    move-result-object v6

    if-nez v6, :cond_c

    goto :goto_6

    .line 329
    :cond_c
    iget-object v1, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/vino/car3dwall/Readings;->number(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v10

    .line 330
    invoke-direct {p0, v5}, Lcom/vino/car3dwall/Readings;->canFill(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v1, "not_requested"

    move-object v8, v1

    goto :goto_7

    :cond_d
    move-object v8, v3

    :goto_7
    move-object v4, p0

    move-object v7, p2

    move-object v9, v10

    invoke-direct/range {v4 .. v10}, Lcom/vino/car3dwall/Readings;->decision(Ljava/lang/String;Lcom/vino/car3dwall/Readings$Datum;Lcom/vino/car3dwall/Readings$Query;Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)V

    goto :goto_6

    .line 332
    :cond_e
    iget-object p1, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    return-object p1

    .line 310
    :cond_f
    :goto_8
    iget-object p1, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    return-object p1
.end method

.method summary(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    .line 94
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 95
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 96
    sget-object v0, Lcom/vino/car3dwall/Readings;->NEEDED:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 97
    iget-object v2, p0, Lcom/vino/car3dwall/Readings;->current:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/vino/car3dwall/Readings;->bounded(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 98
    invoke-static {v3, v1, v2}, Lcom/vino/car3dwall/Readings;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 99
    :cond_0
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 101
    :cond_1
    const-string v2, "values"

    const-string v4, "missing"

    const-string v0, "stage"

    move-object v1, p1

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/vino/car3dwall/Readings;->json([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method trace(Ljava/util/function/BiConsumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lcom/vino/car3dwall/Readings;->trace:Ljava/util/function/BiConsumer;

    iget-object p1, p0, Lcom/vino/car3dwall/Readings;->lastInvalid:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    return-void
.end method
