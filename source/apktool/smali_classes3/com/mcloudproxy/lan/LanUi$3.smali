.class Lcom/mcloudproxy/lan/LanUi$3;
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

    .line 343
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$3;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 344
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$3;->val$a:Landroid/app/Activity;

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u8bbe\u7f6e\u9875\u5730\u5740"

    invoke-static {p1, v0, v1}, Lcom/mcloudproxy/lan/LanUi;->access$300(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
