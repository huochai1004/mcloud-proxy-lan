.class Lcom/mcloudproxy/lan/LanUi$15;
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

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 773
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$15;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$15;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/mcloudproxy/lan/LanUi$15;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 774
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$15;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$15;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mcloudproxy/lan/LanUi$15;->val$d:Landroid/app/Dialog;

    invoke-static {p1, v0, v1}, Lcom/mcloudproxy/lan/LanUi;->access$1000(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)V

    return-void
.end method
