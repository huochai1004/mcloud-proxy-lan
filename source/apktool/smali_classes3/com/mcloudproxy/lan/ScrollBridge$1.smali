.class Lcom/mcloudproxy/lan/ScrollBridge$1;
.super Ljava/lang/Object;
.source "ScrollBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/ScrollBridge;->apply(Landroid/webkit/WebView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cssPx:I

.field final synthetic val$w:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(ILandroid/webkit/WebView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    iput p1, p0, Lcom/mcloudproxy/lan/ScrollBridge$1;->val$cssPx:I

    iput-object p2, p0, Lcom/mcloudproxy/lan/ScrollBridge$1;->val$w:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 27
    :try_start_0
    iget v0, p0, Lcom/mcloudproxy/lan/ScrollBridge$1;->val$cssPx:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/mcloudproxy/lan/ScrollBridge$1;->val$w:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 28
    iget-object v1, p0, Lcom/mcloudproxy/lan/ScrollBridge$1;->val$w:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 29
    if-eqz v1, :cond_1

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    sub-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x3

    if-gt v2, v3, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 31
    iget-object v0, p0, Lcom/mcloudproxy/lan/ScrollBridge$1;->val$w:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 29
    :cond_1
    :goto_0
    return-void

    .line 32
    :catchall_0
    move-exception v0

    :goto_1
    nop

    .line 33
    return-void
.end method
