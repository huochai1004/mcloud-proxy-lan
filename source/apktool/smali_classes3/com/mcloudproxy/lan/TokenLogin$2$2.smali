.class Lcom/mcloudproxy/lan/TokenLogin$2$2;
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

    .line 137
    iput-object p1, p0, Lcom/mcloudproxy/lan/TokenLogin$2$2;->this$1:Lcom/mcloudproxy/lan/TokenLogin$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 139
    iget-object v0, p0, Lcom/mcloudproxy/lan/TokenLogin$2$2;->this$1:Lcom/mcloudproxy/lan/TokenLogin$2;

    iget-object v0, v0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    const-string v1, "\u5199\u5165\u5931\u8d25\uff1a\u8bf7\u56de\u4e3b\u754c\u9762\u70b9\u300c\u91cd\u542f\u4ee3\u7406\u300d\u540e\u518d\u8bd5"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 141
    return-void
.end method
