.class Lcom/mcloudproxy/lan/TokenLogin$2$1;
.super Ljava/lang/Object;
.source "TokenLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/TokenLogin$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mcloudproxy/lan/TokenLogin$2;


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/TokenLogin$2;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/mcloudproxy/lan/TokenLogin$2$1;->this$1:Lcom/mcloudproxy/lan/TokenLogin$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 120
    iget-object v0, p0, Lcom/mcloudproxy/lan/TokenLogin$2$1;->this$1:Lcom/mcloudproxy/lan/TokenLogin$2;

    iget-object v0, v0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    const-string v1, "\u4ee4\u724c\u5df2\u81ea\u52a8\u586b\u597d \u2713 \u6b63\u5728\u8fd4\u56de"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 121
    iget-object v0, p0, Lcom/mcloudproxy/lan/TokenLogin$2$1;->this$1:Lcom/mcloudproxy/lan/TokenLogin$2;

    iget-object v0, v0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    invoke-static {v0}, Lcom/mcloudproxy/lan/TokenLogin;->access$200(Lcom/mcloudproxy/lan/TokenLogin;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Lcom/mcloudproxy/lan/TokenLogin$2$1$1;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/TokenLogin$2$1$1;-><init>(Lcom/mcloudproxy/lan/TokenLogin$2$1;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 124
    return-void
.end method
