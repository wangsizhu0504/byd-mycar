.class public final synthetic Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/UsageReporter;

.field public final synthetic f$1:Lcom/vino/car3dwall/Desk;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/UsageReporter;Lcom/vino/car3dwall/Desk;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda5;->f$0:Lcom/vino/car3dwall/UsageReporter;

    iput-object p2, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda5;->f$1:Lcom/vino/car3dwall/Desk;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda5;->f$0:Lcom/vino/car3dwall/UsageReporter;

    iget-object v1, p0, Lcom/vino/car3dwall/UsageReporter$$ExternalSyntheticLambda5;->f$1:Lcom/vino/car3dwall/Desk;

    invoke-virtual {v0, v1}, Lcom/vino/car3dwall/UsageReporter;->lambda$new$2$com-vino-car3dwall-UsageReporter(Lcom/vino/car3dwall/Desk;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method
