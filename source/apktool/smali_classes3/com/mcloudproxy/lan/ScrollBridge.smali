.class public final Lcom/mcloudproxy/lan/ScrollBridge;
.super Ljava/lang/Object;
.source "ScrollBridge.java"


# instance fields
.field private final wv:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>(Landroid/webkit/WebView;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mcloudproxy/lan/ScrollBridge;->wv:Landroid/webkit/WebView;

    return-void
.end method

.method public static apply(Landroid/webkit/WebView;I)V
    .locals 1

    .line 23
    if-eqz p0, :cond_1

    const/16 v0, 0xc8

    if-ge p1, v0, :cond_0

    goto :goto_0

    .line 24
    :cond_0
    new-instance v0, Lcom/mcloudproxy/lan/ScrollBridge$1;

    invoke-direct {v0, p1, p0}, Lcom/mcloudproxy/lan/ScrollBridge$1;-><init>(ILandroid/webkit/WebView;)V

    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 35
    return-void

    .line 23
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public resize(I)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/mcloudproxy/lan/ScrollBridge;->wv:Landroid/webkit/WebView;

    invoke-static {v0, p1}, Lcom/mcloudproxy/lan/ScrollBridge;->apply(Landroid/webkit/WebView;I)V

    return-void
.end method
