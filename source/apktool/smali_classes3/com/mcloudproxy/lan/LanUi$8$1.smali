.class Lcom/mcloudproxy/lan/LanUi$8$1;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/LanUi$8;


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/LanUi$8;)V
    .locals 0

    .line 464
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$8$1;->this$0:Lcom/mcloudproxy/lan/LanUi$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 464
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mcloudproxy/lan/LanUi$8$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 2

    .line 468
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    :try_start_0
    const-string v1, "[^0-9]"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 467
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 469
    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$8$1;->this$0:Lcom/mcloudproxy/lan/LanUi$8;

    iget-object v0, v0, Lcom/mcloudproxy/lan/LanUi$8;->val$wv:Landroid/webkit/WebView;

    invoke-static {v0, p1}, Lcom/mcloudproxy/lan/ScrollBridge;->apply(Landroid/webkit/WebView;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 470
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 471
    return-void
.end method
