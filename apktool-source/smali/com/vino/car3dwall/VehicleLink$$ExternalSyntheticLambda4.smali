.class public final synthetic Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Supplier;

.field public final synthetic f$1:Ljava/util/function/IntSupplier;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Lcom/vino/car3dwall/DriveLog;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Supplier;Ljava/util/function/IntSupplier;Landroid/content/Context;Lcom/vino/car3dwall/DriveLog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$0:Ljava/util/function/Supplier;

    iput-object p2, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$1:Ljava/util/function/IntSupplier;

    iput-object p3, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$3:Lcom/vino/car3dwall/DriveLog;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$0:Ljava/util/function/Supplier;

    iget-object v1, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$1:Ljava/util/function/IntSupplier;

    iget-object v2, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lcom/vino/car3dwall/VehicleLink$$ExternalSyntheticLambda4;->f$3:Lcom/vino/car3dwall/DriveLog;

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    move-object v5, p2

    check-cast v5, Lorg/json/JSONObject;

    invoke-static/range {v0 .. v5}, Lcom/vino/car3dwall/VehicleLink;->lambda$new$3(Ljava/util/function/Supplier;Ljava/util/function/IntSupplier;Landroid/content/Context;Lcom/vino/car3dwall/DriveLog;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
