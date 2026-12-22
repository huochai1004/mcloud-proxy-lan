.class Lcom/mcloudproxy/lan/LanUi$13;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->showTokenManager(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$t:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 762
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$13;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$13;->val$t:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 763
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$13;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$13;->val$t:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v1, "\u767b\u5f55\u4ee4\u724c"

    invoke-static {p1, v0, v1}, Lcom/mcloudproxy/lan/LanUi;->access$300(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
