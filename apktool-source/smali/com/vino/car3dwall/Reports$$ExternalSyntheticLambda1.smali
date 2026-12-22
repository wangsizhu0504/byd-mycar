.class public final synthetic Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/Reports;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/vino/car3dwall/UploadConfirmation$Selection;

.field public final synthetic f$3:Lcom/vino/car3dwall/Journal$Archive;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/Reports;ILcom/vino/car3dwall/UploadConfirmation$Selection;Lcom/vino/car3dwall/Journal$Archive;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/Reports;

    iput p2, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$2:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    iput-object p4, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$3:Lcom/vino/car3dwall/Journal$Archive;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/Reports;

    iget v1, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$2:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    iget-object v3, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda1;->f$3:Lcom/vino/car3dwall/Journal$Archive;

    invoke-virtual {v0, v1, v2, v3}, Lcom/vino/car3dwall/Reports;->lambda$prepareSelection$1$com-vino-car3dwall-Reports(ILcom/vino/car3dwall/UploadConfirmation$Selection;Lcom/vino/car3dwall/Journal$Archive;)V

    return-void
.end method
