.class public final synthetic Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/DriveLog;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/DriveLog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda3;->f$0:Lcom/vino/car3dwall/DriveLog;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda3;->f$0:Lcom/vino/car3dwall/DriveLog;

    check-cast p1, Lcom/vino/car3dwall/FrameStats$Group;

    invoke-static {v0, p1}, Lcom/vino/car3dwall/DriveLog;->$r8$lambda$dBbkKbWNnEypLcqPZssE1Csx6Z8(Lcom/vino/car3dwall/DriveLog;Lcom/vino/car3dwall/FrameStats$Group;)V

    return-void
.end method
