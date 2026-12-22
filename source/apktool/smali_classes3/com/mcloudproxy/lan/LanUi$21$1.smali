.class Lcom/mcloudproxy/lan/LanUi$21$1;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi$21;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/LanUi$21;


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/LanUi$21;)V
    .locals 0

    .line 900
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$21$1;->this$0:Lcom/mcloudproxy/lan/LanUi$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 900
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$800()V

    return-void
.end method
