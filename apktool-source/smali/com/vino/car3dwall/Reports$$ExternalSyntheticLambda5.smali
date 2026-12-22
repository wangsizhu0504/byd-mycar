.class public final synthetic Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda5;->f$0:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/vino/car3dwall/Reports$$ExternalSyntheticLambda5;->f$0:Landroid/content/SharedPreferences;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/vino/car3dwall/Reports;->lambda$upload$5(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method
