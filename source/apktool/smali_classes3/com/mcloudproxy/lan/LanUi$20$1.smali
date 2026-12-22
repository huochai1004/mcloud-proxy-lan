.class Lcom/mcloudproxy/lan/LanUi$20$1;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/LanUi$20;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/LanUi$20;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 882
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$20$1;->this$0:Lcom/mcloudproxy/lan/LanUi$20;

    iput-boolean p2, p0, Lcom/mcloudproxy/lan/LanUi$20$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 883
    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$20$1;->this$0:Lcom/mcloudproxy/lan/LanUi$20;

    iget-object v0, v0, Lcom/mcloudproxy/lan/LanUi$20;->val$a:Landroid/app/Activity;

    iget-boolean v1, p0, Lcom/mcloudproxy/lan/LanUi$20$1;->val$ok:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mcloudproxy/lan/LanUi$20$1;->this$0:Lcom/mcloudproxy/lan/LanUi$20;

    iget-boolean v1, v1, Lcom/mcloudproxy/lan/LanUi$20;->val$on:Z

    if-eqz v1, :cond_0

    const-string v1, "\u5df2\u5f00\u653e\u5c40\u57df\u7f51\u8bbf\u95ee\uff080.0.0.0\uff09"

    goto :goto_0

    :cond_0
    const-string v1, "\u5df2\u6536\u56de\u4e3a\u4ec5\u672c\u673a\uff08127.0.0.1\uff09"

    goto :goto_0

    :cond_1
    const-string v1, "\u5207\u6362\u5931\u8d25\uff0c\u8bf7\u67e5\u770b\u9519\u8bef\u65e5\u5fd7"

    :goto_0
    invoke-static {v0, v1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 884
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$800()V

    .line 885
    return-void
.end method
