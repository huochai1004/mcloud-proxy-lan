.class Lcom/mcloudproxy/lan/LanUi$16;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 776
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$16;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$16;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 777
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$16;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/mcloudproxy/lan/LanUi;->access$1100(Landroid/app/Activity;)V

    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$16;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
