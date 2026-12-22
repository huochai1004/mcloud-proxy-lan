.class Lcom/mcloudproxy/lan/LanUi$5;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->buildUi(Landroid/app/Activity;)V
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

    .line 349
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$5;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 352
    :try_start_0
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$5;->val$a:Landroid/app/Activity;

    const-string v0, "webView"

    invoke-static {p1, v0}, Lcom/mcloudproxy/lan/LanUi;->access$500(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    .line 353
    if-eqz p1, :cond_0

    const-string v0, "http://127.0.0.1:8787/setup"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 354
    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    .line 355
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$5;->val$a:Landroid/app/Activity;

    const-string v0, "\u5728\u300c\u8bbf\u95ee\u5bc6\u94a5 apiKey\u300d\u91cc\u8bbe\u7f6e\uff0c\u5176\u4ed6\u8bbe\u5907 API Key \u586b\u540c\u4e00\u4e2a\u503c"

    invoke-static {p1, v0}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 356
    return-void
.end method
