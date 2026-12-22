.class public final synthetic Lcom/vino/car3dwall/Viewer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/vino/car3dwall/Viewer;


# direct methods
.method public synthetic constructor <init>(Lcom/vino/car3dwall/Viewer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/Viewer$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/Viewer;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/Viewer$$ExternalSyntheticLambda1;->f$0:Lcom/vino/car3dwall/Viewer;

    invoke-virtual {v0, p1, p2}, Lcom/vino/car3dwall/Viewer;->lambda$onCreate$0$com-vino-car3dwall-Viewer(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
