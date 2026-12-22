.class public final synthetic Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/DriveLog;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/DriveLog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$0:Lcom/vino/car3dwall/DriveLog;

    iput-object p2, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$3:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$0:Lcom/vino/car3dwall/DriveLog;

    iget-object v1, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/vino/car3dwall/DriveLog$$ExternalSyntheticLambda11;->f$3:Ljava/lang/Throwable;

    invoke-virtual {v0, v1, v2, v3}, Lcom/vino/car3dwall/DriveLog;->lambda$error$5$com-vino-car3dwall-DriveLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
