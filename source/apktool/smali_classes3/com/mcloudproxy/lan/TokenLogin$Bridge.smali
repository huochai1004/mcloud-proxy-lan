.class public Lcom/mcloudproxy/lan/TokenLogin$Bridge;
.super Ljava/lang/Object;
.source "TokenLogin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mcloudproxy/lan/TokenLogin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/TokenLogin;


# direct methods
.method public constructor <init>(Lcom/mcloudproxy/lan/TokenLogin;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/mcloudproxy/lan/TokenLogin$Bridge;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public post(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 169
    iget-object v0, p0, Lcom/mcloudproxy/lan/TokenLogin$Bridge;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    invoke-static {v0, p1}, Lcom/mcloudproxy/lan/TokenLogin;->access$300(Lcom/mcloudproxy/lan/TokenLogin;Ljava/lang/String;)V

    .line 170
    return-void
.end method
