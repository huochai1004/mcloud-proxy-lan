.class Lcom/mcloudproxy/lan/LanUi$11;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->importToken(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 687
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$11;->val$text:Ljava/lang/String;

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$11;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mcloudproxy/lan/LanUi$11;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 690
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 691
    const-string v1, "text"

    iget-object v2, p0, Lcom/mcloudproxy/lan/LanUi$11;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 692
    const-string v1, "POST"

    const-string v2, "http://127.0.0.1:8787/setup"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/mcloudproxy/lan/LanUi;->access$700(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 693
    const-string v1, "\"ok\":true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 694
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mcloudproxy/lan/LanUi$11$1;

    invoke-direct {v2, p0, v0}, Lcom/mcloudproxy/lan/LanUi$11$1;-><init>(Lcom/mcloudproxy/lan/LanUi$11;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 700
    :cond_0
    goto :goto_0

    .line 698
    :catchall_0
    move-exception v0

    .line 699
    iget-object v1, p0, Lcom/mcloudproxy/lan/LanUi$11;->val$a:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 701
    :goto_0
    return-void
.end method
