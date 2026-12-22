.class Lcom/mcloudproxy/lan/LanUi$14;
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

    .line 770
    iput-object p1, p0, Lcom/mcloudproxy/lan/LanUi$14;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mcloudproxy/lan/LanUi$14;->val$t:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 771
    iget-object p1, p0, Lcom/mcloudproxy/lan/LanUi$14;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mcloudproxy/lan/LanUi$14;->val$t:[Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mcloudproxy/lan/LanUi;->access$900(Landroid/app/Activity;[Ljava/lang/String;)V

    return-void
.end method
