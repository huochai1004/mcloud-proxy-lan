.class Lcom/mcloudproxy/lan/LanUi$20;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->setLan(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(ZLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 878
    iput-boolean p1, p0, Lcom/mcloudproxy/lan/LanUi$20;->val$on:Z

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$20;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 880
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"enabled\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mcloudproxy/lan/LanUi$20;->val$on:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "POST"

    const-string v2, "http://127.0.0.1:8787/admin/lan"

    invoke-static {v1, v2, v0}, Lcom/mcloudproxy/lan/LanUi;->access$700(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 881
    if-eqz v0, :cond_0

    const-string v1, "\"ok\":true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 882
    :goto_0
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mcloudproxy/lan/LanUi$20$1;

    invoke-direct {v2, p0, v0}, Lcom/mcloudproxy/lan/LanUi$20$1;-><init>(Lcom/mcloudproxy/lan/LanUi$20;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 886
    :cond_1
    return-void
.end method
