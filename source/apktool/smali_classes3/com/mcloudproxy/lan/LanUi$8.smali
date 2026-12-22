.class Lcom/mcloudproxy/lan/LanUi$8;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->setupUnifiedScroll(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Landroid/webkit/WebView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 460
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$8;->val$wv:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 463
    :try_start_0
    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$8;->val$wv:Landroid/webkit/WebView;

    const-string v1, "document.documentElement.scrollHeight"

    new-instance v2, Lcom/mcloudproxy/lan/LanUi$8$1;

    invoke-direct {v2, p0}, Lcom/mcloudproxy/lan/LanUi$8$1;-><init>(Lcom/mcloudproxy/lan/LanUi$8;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 473
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 474
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$600()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 475
    :cond_0
    return-void
.end method
