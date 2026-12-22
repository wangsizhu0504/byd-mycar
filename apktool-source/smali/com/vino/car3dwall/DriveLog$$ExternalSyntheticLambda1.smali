.class public final synthetic Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/DriveLog;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/DriveLog;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/DriveLog;

    iput p2, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/DriveLog;

    iget v1, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda1;->f$1:I

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/DriveLog;->lambda$trim$4$com-vino-car3dwall-DriveLog(I)V

    return-void
.end method
