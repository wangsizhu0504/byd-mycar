.class public final synthetic Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/UsageReporter;

.field public final synthetic f$1:Lcom/vino/car3dwall/Usage$Batch;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/UsageReporter;Lcom/vino/car3dwall/Usage$Batch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda6;->f$0:Lcom/vino/car3dwall/UsageReporter;

    iput-object p2, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda6;->f$1:Lcom/vino/car3dwall/Usage$Batch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda6;->f$0:Lcom/vino/car3dwall/UsageReporter;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda6;->f$1:Lcom/vino/car3dwall/Usage$Batch;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/UsageReporter;->lambda$pump$4$com-vino-car3dwall-UsageReporter(Lcom/vino/car3dwall/Usage$Batch;)V

    return-void
.end method
