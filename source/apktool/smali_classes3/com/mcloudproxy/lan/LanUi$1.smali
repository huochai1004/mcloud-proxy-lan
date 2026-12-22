.class Lcom/mcloudproxy/lan/LanUi$1;
.super Ljava/lang/Object;
.source "LanUi.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/LanUi;->buildUi(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 327
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 329
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->access$000()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 330
    :cond_0
    invoke-static {p2}, Lcom/mcloudproxy/lan/LanUi;->access$100(Z)V

    .line 331
    return-void
.end method
