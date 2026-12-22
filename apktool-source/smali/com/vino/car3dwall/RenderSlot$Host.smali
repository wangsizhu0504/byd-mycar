.class final Lcom/vino/car3dwall/RenderSlot$Host;
.super Ljava/lang/Object;
.source "RenderSlot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vino/car3dwall/RenderSlot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Host"
.end annotation


# instance fields
.field volatile detached:Ljava/util/concurrent/CountDownLatch;

.field height:I

.field final priority:I

.field volatile surface:Landroid/view/Surface;

.field final synthetic this$0:Lcom/vino/car3dwall/RenderSlot;

.field visible:Z

.field width:I


# direct methods
.method constructor <init>(Lcom/vino/car3dwall/RenderSlot;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$008(Lcom/vino/car3dwall/RenderSlot;)I

    return-void
.end method


# virtual methods
.method destroy()V
    .locals 13

    const/4 v0, 0x0

    .line 145
    iput-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    .line 146
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0, p0}, Lcom/vino/car3dwall/RenderSlot;->access$300(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/RenderSlot$Host;)V

    .line 147
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->detached:Ljava/util/concurrent/CountDownLatch;

    if-nez v0, :cond_0

    return-void

    .line 149
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 150
    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v3}, Lcom/vino/car3dwall/RenderSlot;->access$100(Lcom/vino/car3dwall/RenderSlot;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/vino/car3dwall/RenderSlot$Host$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/vino/car3dwall/RenderSlot$Host$$ExternalSyntheticLambda1;-><init>(Lcom/vino/car3dwall/RenderSlot$Host;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    const/4 v3, 0x0

    .line 153
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    const-string v5, "HanRender"

    const-string v6, "ms"

    const-string v7, "host"

    const-string v8, "egl"

    if-eqz v4, :cond_2

    .line 155
    :try_start_0
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x3e8

    invoke-virtual {v0, v9, v10, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 156
    iget-object v4, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v4}, Lcom/vino/car3dwall/RenderSlot;->access$600(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/DriveLog;

    move-result-object v4

    const-string v9, "detach_pending"

    iget v10, p0, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v1

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v7, v10, v6, v11}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v8, v9, v6}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "waiting for EGL detach, host="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    .line 161
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 162
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 163
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$600(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/DriveLog;

    move-result-object v0

    iget v1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v7, v1, v6, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "destroy_wait"

    invoke-virtual {v0, v8, v2, v1}, Lcom/vino/car3dwall/DriveLog;->info(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 v0, 0x64

    cmp-long v0, v3, v0

    if-ltz v0, :cond_4

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "surface detach ms="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method

.method dispose()V
    .locals 2

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p0, v0}, Lcom/vino/car3dwall/RenderSlot$Host;->show(Z)V

    .line 122
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$006(Lcom/vino/car3dwall/RenderSlot;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$100(Lcom/vino/car3dwall/RenderSlot;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/vino/car3dwall/RenderSlot$Host$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/vino/car3dwall/RenderSlot$Host$$ExternalSyntheticLambda2;-><init>(Lcom/vino/car3dwall/RenderSlot$Host;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$destroy$2$com-vino-car3dwall-RenderSlot$Host()V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$1300(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$1400(Lcom/vino/car3dwall/RenderSlot;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$dispose$0$com-vino-car3dwall-RenderSlot$Host()V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$400(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$1700(Lcom/vino/car3dwall/RenderSlot;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$resize$1$com-vino-car3dwall-RenderSlot$Host()V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$400(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$1500(Lcom/vino/car3dwall/RenderSlot;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/vino/car3dwall/RenderSlot;->access$1600(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/RenderSlot$Host;Z)V

    .line 138
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$400(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;

    move-result-object v0

    if-eq v0, p0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$1400(Lcom/vino/car3dwall/RenderSlot;)V

    :cond_0
    return-void
.end method

.method redraw()V
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$400(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$500(Lcom/vino/car3dwall/RenderSlot;)V

    :cond_0
    return-void
.end method

.method resize(Landroid/view/SurfaceHolder;II)V
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 131
    :goto_0
    iput p2, p0, Lcom/vino/car3dwall/RenderSlot$Host;->width:I

    iput p3, p0, Lcom/vino/car3dwall/RenderSlot$Host;->height:I

    if-lez p2, :cond_1

    if-lez p3, :cond_1

    .line 132
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    .line 133
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1, p0}, Lcom/vino/car3dwall/RenderSlot;->access$300(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/RenderSlot$Host;)V

    if-eqz v0, :cond_2

    .line 134
    iget p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->surface:Landroid/view/Surface;

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->visible:Z

    if-nez p1, :cond_2

    .line 135
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$100(Lcom/vino/car3dwall/RenderSlot;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/vino/car3dwall/RenderSlot$Host$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/vino/car3dwall/RenderSlot$Host$$ExternalSyntheticLambda0;-><init>(Lcom/vino/car3dwall/RenderSlot$Host;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method show(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 124
    invoke-virtual {p0, p1, v0}, Lcom/vino/car3dwall/RenderSlot$Host;->show(ZZ)V

    return-void
.end method

.method show(ZZ)V
    .locals 1

    .line 126
    iput-boolean p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->visible:Z

    .line 127
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {v0, p0, p1}, Lcom/vino/car3dwall/RenderSlot;->access$200(Lcom/vino/car3dwall/RenderSlot;Lcom/vino/car3dwall/RenderSlot$Host;Z)V

    return-void
.end method

.method touch(Landroid/view/MotionEvent;)V
    .locals 14

    .line 167
    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$700(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/Orbit;

    move-result-object v0

    .line 168
    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v1, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->unlocked:Z

    if-eqz v1, :cond_f

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v1}, Lcom/vino/car3dwall/RenderSlot;->access$400(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Host;

    move-result-object v1

    if-ne v1, p0, :cond_f

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    .line 169
    invoke-static {v1}, Lcom/vino/car3dwall/RenderSlot;->access$800(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/RenderSlot$Quality;

    move-result-object v1

    sget-object v2, Lcom/vino/car3dwall/RenderSlot$Quality;->BACKGROUND:Lcom/vino/car3dwall/RenderSlot$Quality;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v1, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v1, v1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v1, v1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v1, v1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object v1, v1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object v1, v1, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 170
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 171
    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v3}, Lcom/vino/car3dwall/RenderSlot;->access$100(Lcom/vino/car3dwall/RenderSlot;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v4}, Lcom/vino/car3dwall/RenderSlot;->access$900(Lcom/vino/car3dwall/RenderSlot;)Ljava/lang/Runnable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v3, v2}, Lcom/vino/car3dwall/RenderSlot;->access$1002(Lcom/vino/car3dwall/RenderSlot;Z)Z

    .line 172
    :cond_1
    iget-object v3, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v3, v3, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget v3, v3, Lcom/vino/car3dwall/Desk;->revision:I

    .line 173
    iget-object v4, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v4, v4, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean v4, v4, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    .line 174
    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v5, v5, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    .line 175
    iget-object v6, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v7, v6, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget v9, p0, Lcom/vino/car3dwall/RenderSlot$Host;->width:I

    iget v10, p0, Lcom/vino/car3dwall/RenderSlot$Host;->height:I

    iget v6, p0, Lcom/vino/car3dwall/RenderSlot$Host;->priority:I

    const/4 v13, 0x1

    if-ne v6, v13, :cond_2

    move v11, v13

    goto :goto_0

    :cond_2
    move v11, v2

    :goto_0
    invoke-virtual {v0}, Lcom/vino/car3dwall/Orbit;->inspecting()Z

    move-result v12

    move-object v8, p1

    invoke-virtual/range {v7 .. v12}, Lcom/vino/car3dwall/Desk;->touch(Landroid/view/MotionEvent;IIZZ)Z

    move-result v2

    const-wide/16 v6, 0x7530

    const/4 v8, 0x3

    if-eqz v2, :cond_9

    .line 176
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->model:Lcom/vino/car3dwall/VehicleEntry;

    if-eq p1, v5, :cond_3

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$1100(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/VehicleLink;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$1100(Lcom/vino/car3dwall/RenderSlot;)Lcom/vino/car3dwall/VehicleLink;

    move-result-object p1

    invoke-virtual {p1}, Lcom/vino/car3dwall/VehicleLink;->modelChanged()V

    .line 177
    :cond_3
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->settingsPressed:Z

    if-eq v4, p1, :cond_4

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$500(Lcom/vino/car3dwall/RenderSlot;)V

    :cond_4
    if-eq v1, v13, :cond_5

    .line 178
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget p1, p1, Lcom/vino/car3dwall/Desk;->revision:I

    if-eq v3, p1, :cond_6

    .line 179
    :cond_5
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$1200(Lcom/vino/car3dwall/RenderSlot;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v13}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 180
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$500(Lcom/vino/car3dwall/RenderSlot;)V

    :cond_6
    if-eq v1, v13, :cond_7

    if-ne v1, v8, :cond_8

    .line 182
    :cond_7
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p1, p1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object p1, p1, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-nez p1, :cond_8

    .line 184
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$100(Lcom/vino/car3dwall/RenderSlot;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$900(Lcom/vino/car3dwall/RenderSlot;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_8
    return-void

    .line 188
    :cond_9
    invoke-virtual {v0}, Lcom/vino/car3dwall/Orbit;->inspecting()Z

    move-result v2

    .line 189
    iget v3, p0, Lcom/vino/car3dwall/RenderSlot$Host;->width:I

    iget v4, p0, Lcom/vino/car3dwall/RenderSlot$Host;->height:I

    iget-object v5, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object v5, v5, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object v5, v5, Lcom/vino/car3dwall/Desk;->state:Lcom/vino/car3dwall/CarState;

    iget-boolean v5, v5, Lcom/vino/car3dwall/CarState;->tyres:Z

    invoke-virtual {v0, p1, v3, v4, v5}, Lcom/vino/car3dwall/Orbit;->touch(Landroid/view/MotionEvent;IIZ)Z

    move-result p1

    if-eqz p1, :cond_d

    if-nez v2, :cond_a

    .line 190
    invoke-virtual {v0}, Lcom/vino/car3dwall/Orbit;->inspecting()Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->tyres()V

    :cond_a
    const/4 p1, 0x2

    if-ne v1, p1, :cond_c

    .line 192
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$1000(Lcom/vino/car3dwall/RenderSlot;)Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->rotation()V

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1, v13}, Lcom/vino/car3dwall/RenderSlot;->access$1002(Lcom/vino/car3dwall/RenderSlot;Z)Z

    goto :goto_1

    .line 193
    :cond_b
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    invoke-virtual {p1}, Lcom/vino/car3dwall/Reports;->interaction()V

    .line 195
    :cond_c
    :goto_1
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$1200(Lcom/vino/car3dwall/RenderSlot;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v13}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 196
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$500(Lcom/vino/car3dwall/RenderSlot;)V

    :cond_d
    if-eq v1, v13, :cond_e

    if-ne v1, v8, :cond_f

    .line 198
    :cond_e
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->open:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-boolean p1, p1, Lcom/vino/car3dwall/Desk;->agreed:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    iget-object p1, p1, Lcom/vino/car3dwall/RenderSlot;->desk:Lcom/vino/car3dwall/Desk;

    iget-object p1, p1, Lcom/vino/car3dwall/Desk;->reports:Lcom/vino/car3dwall/Reports;

    iget-object p1, p1, Lcom/vino/car3dwall/Reports;->notices:Lcom/vino/car3dwall/Announcements;

    iget-object p1, p1, Lcom/vino/car3dwall/Announcements;->active:Lcom/vino/car3dwall/Notice;

    if-nez p1, :cond_f

    .line 200
    iget-object p1, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {p1}, Lcom/vino/car3dwall/RenderSlot;->access$100(Lcom/vino/car3dwall/RenderSlot;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/vino/car3dwall/RenderSlot$Host;->this$0:Lcom/vino/car3dwall/RenderSlot;

    invoke-static {v0}, Lcom/vino/car3dwall/RenderSlot;->access$900(Lcom/vino/car3dwall/RenderSlot;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_f
    :goto_2
    return-void
.end method
