.class Lcom/mcloudproxy/lan/LanUi$21;
.super Landroid/content/BroadcastReceiver;
.source "LanUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->registerReceiver(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 897
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 899
    const-wide/16 p1, 0x0

    invoke-static {p1, p2}, Lcom/mcloudproxy/lan/LanUi;->access$1402(J)J

    .line 900
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/mcloudproxy/lan/LanUi$21$1;

    invoke-direct {p2, p0}, Lcom/mcloudproxy/lan/LanUi$21$1;-><init>(Lcom/mcloudproxy/lan/LanUi$21;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 901
    :cond_0
    return-void
.end method
