.class Lcom/mcloudproxy/lan/LanUi$11$1;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/LanUi$11;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/LanUi$11;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 694
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$11$1;->this$0:Lcom/mcloudproxy/lan/LanUi$11;

    iput-boolean p2, p0, Lcom/mcloudproxy/lan/LanUi$11$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 695
    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$11$1;->this$0:Lcom/mcloudproxy/lan/LanUi$11;

    iget-object v0, v0, Lcom/mcloudproxy/lan/LanUi$11;->val$a:Landroid/app/Activity;

    iget-boolean v1, p0, Lcom/mcloudproxy/lan/LanUi$11$1;->val$ok:Z

    if-eqz v1, :cond_0

    const-string v1, "\u4ee4\u724c\u5df2\u5bfc\u5165\u5e76\u4fdd\u5b58"

    goto :goto_0

    :cond_0
    const-string v1, "\u5bfc\u5165\u5931\u8d25\uff1a\u6ca1\u8bc6\u522b\u5230\u5408\u6cd5\u4ee4\u724c"

    :goto_0
    invoke-static {v0, v1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 696
    iget-boolean v0, p0, Lcom/mcloudproxy/lan/LanUi$11$1;->val$ok:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$11$1;->this$0:Lcom/mcloudproxy/lan/LanUi$11;

    iget-object v0, v0, Lcom/mcloudproxy/lan/LanUi$11;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$800()V

    .line 697
    :cond_1
    return-void
.end method
