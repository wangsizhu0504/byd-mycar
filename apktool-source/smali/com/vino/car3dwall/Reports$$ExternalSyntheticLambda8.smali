.class public final synthetic Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/Reports;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/vino/car3dwall/UploadConfirmation$Selection;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/Reports;ILcom/vino/car3dwall/UploadConfirmation$Selection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;->f$0:Lcom/vino/car3dwall/Reports;

    iput p2, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;->f$1:I

    iput-object p3, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;->f$2:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;->f$0:Lcom/vino/car3dwall/Reports;

    iget v1, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;->f$1:I

    iget-object v2, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda8;->f$2:Lcom/vino/car3dwall/UploadConfirmation$Selection;

    check-cast p1, Lcom/vino/car3dwall/Journal$Archive;

    invoke-virtual {v0, v1, v2, p1}, Lcom/vino/car3dwall/Reports;->lambda$prepareSelection$2$com-vino-car3dwall-Reports(ILcom/vino/car3dwall/UploadConfirmation$Selection;Lcom/vino/car3dwall/Journal$Archive;)V

    return-void
.end method
