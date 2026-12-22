.class Lcom/mcloudproxy/lan/LanUi$19$1;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/LanUi$19;

.field final synthetic val$localIp:Ljava/lang/String;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/LanUi$19;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 823
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$19$1;->this$0:Lcom/mcloudproxy/lan/LanUi$19;

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$19$1;->val$s:Ljava/lang/String;

    iput-object p3, p0, Lcom/mcloudproxy/lan/LanUi$19$1;->val$localIp:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 823
    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$19$1;->val$s:Ljava/lang/String;

    iget-object v1, p0, Lcom/mcloudproxy/lan/LanUi$19$1;->val$localIp:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mcloudproxy/lan/LanUi;->access$1300(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
