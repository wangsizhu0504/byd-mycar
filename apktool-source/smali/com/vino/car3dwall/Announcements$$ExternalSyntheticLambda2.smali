.class public final synthetic Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/Announcements;

.field public final synthetic f$1:Lcom/vino/car3dwall/Notice;

.field public final synthetic f$2:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/Announcements;Lcom/vino/car3dwall/Notice;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;->f$0:Lcom/vino/car3dwall/Announcements;

    iput-object p2, p0, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;->f$1:Lcom/vino/car3dwall/Notice;

    iput-object p3, p0, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;->f$2:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;->f$0:Lcom/vino/car3dwall/Announcements;

    iget-object v1, p0, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;->f$1:Lcom/vino/car3dwall/Notice;

    iget-object v2, p0, Lcom/vino/car3dwall/Announcements$$ExternalSyntheticLambda2;->f$2:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Lcom/vino/car3dwall/Announcements;->lambda$display$3$com-vino-car3dwall-Announcements(Lcom/vino/car3dwall/Notice;Landroid/graphics/Bitmap;)V

    return-void
.end method
