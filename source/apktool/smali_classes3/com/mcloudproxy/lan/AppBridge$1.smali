.class Lcom/mcloudproxy/lan/AppBridge$1;
.super Ljava/lang/Object;
.source "AppBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/AppBridge;->action(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/AppBridge;

.field final synthetic val$what:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/AppBridge;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lcom/mcloudproxy/lan/AppBridge$1;->this$0:Lcom/mcloudproxy/lan/AppBridge;

    iput-object p2, p0, Lcom/mcloudproxy/lan/AppBridge$1;->val$what:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/mcloudproxy/lan/AppBridge$1;->this$0:Lcom/mcloudproxy/lan/AppBridge;

    iget-object v1, p0, Lcom/mcloudproxy/lan/AppBridge$1;->val$what:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mcloudproxy/lan/AppBridge;->access$000(Lcom/mcloudproxy/lan/AppBridge;Ljava/lang/String;)V

    return-void
.end method
