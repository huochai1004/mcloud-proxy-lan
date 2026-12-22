.class Lcom/mcloudproxy/lan/LanUi$12;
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
.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$t:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/EditText;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 759
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$12;->val$input:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$12;->val$t:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 760
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$12;->val$input:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$12;->val$t:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
