.class Lcom/mcloudproxy/lan/LanUi$19;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 819
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$19;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 821
    const-string v0, "http://127.0.0.1:8787/lan-info"

    const/4 v1, 0x0

    const-string v2, "GET"

    invoke-static {v2, v0, v1}, Lcom/mcloudproxy/lan/LanUi;->access$700(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 822
    iget-object v1, p0, Lcom/mcloudproxy/lan/LanUi$19;->val$a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mcloudproxy/lan/LanUi;->access$1200(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 823
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/mcloudproxy/lan/LanUi$19$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/mcloudproxy/lan/LanUi$19$1;-><init>(Lcom/mcloudproxy/lan/LanUi$19;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 824
    return-void
.end method
