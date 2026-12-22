.class public Lcom/mcloudproxy/lan/TokenLogin;
.super Landroid/app/Activity;
.source "TokenLogin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mcloudproxy/lan/TokenLogin$Bridge;
    }
.end annotation


# static fields
.field private static final HOME:Ljava/lang/String; = "https://yun.139.com/w/#/"

.field private static final JS:Ljava/lang/String; = "javascript:(function(){if(window.__mcHook)return;window.__mcHook=1;var seen={};function send(o){try{var s=JSON.stringify(o);if(seen[s])return;seen[s]=1;MB.post(s);}catch(e){}}function isTok(v){return typeof v===\'string\'&&v.length>16&&(v.indexOf(\'|\')>0||/^Basic\\s/.test(v));}function phone(){try{var i=document.querySelectorAll(\'input\');for(var j=0;j<i.length;j++){var v=i[j].value||\'\';if(/^1[3-9]\\d{9}$/.test(v)){try{localStorage.setItem(\'__mcPhone\',v);}catch(e){}return v;}}}catch(e){}try{var s=localStorage.getItem(\'__mcPhone\');if(s)return s;var t=localStorage.getItem(\'simplifyAccount\');if(t&&/^1[3-9]\\d{9}$/.test(t))return t;}catch(e){}return \'\';}function scan(o,d){if(!o||typeof o!==\'object\'||d>3)return;try{if(isTok(o.token))send({token:o.token,account:phone(),userDomainId:o.userDomainId||\'\'});else if(isTok(o.authToken))send({token:o.authToken,account:phone(),userDomainId:o.userDomainId||\'\'});}catch(e){}for(var k in o){try{if(o[k]&&typeof o[k]===\'object\')scan(o[k],d+1);}catch(e){}}}var P=JSON.parse;JSON.parse=function(t,r){var o=P.call(this,t,r);try{scan(o,0);}catch(e){}return o;};var F=window.fetch;if(F){window.fetch=function(){try{var a=arguments,b=a[1];if(b&&b.headers){var h=b.headers;var v=(h.get?h.get(\'authorization\'):h.authorization);if(v&&/^Basic\\s/.test(v))send({authorization:v});}}catch(e){}return F.apply(this,a);};}var st=document.createElement(\'style\');st.textContent=\'.mc-clean body *{visibility:hidden!important}.mc-clean .login-box,.mc-clean .login-box *{visibility:visible!important}.mc-clean .login-box{position:fixed!important;top:50%!important;left:50%!important;transform:translate(-50%,-50%)!important;width:380px!important;max-width:92vw!important;z-index:2147483647!important;background:#fff!important;border-radius:12px!important;box-shadow:0 8px 40px rgba(0,0,0,.18)!important}\';try{document.head.appendChild(st);}catch(e){}setInterval(function(){try{if(document.querySelector(\'.login-box\'))document.documentElement.classList.add(\'mc-clean\');}catch(e){}},800);var X=XMLHttpRequest.prototype.setRequestHeader;XMLHttpRequest.prototype.setRequestHeader=function(k,v){try{if(/^authorization$/i.test(k)&&/^Basic\\s/.test(v))send({authorization:v});}catch(e){}return X.apply(this,arguments);};})()"

.field private static final PUSH:Ljava/lang/String; = "http://127.0.0.1:8787/setup"


# instance fields
.field private done:Z

.field private wv:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/TokenLogin;->done:Z

    return-void
.end method

.method static synthetic access$000(Lcom/mcloudproxy/lan/TokenLogin;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/mcloudproxy/lan/TokenLogin;->done:Z

    return p0
.end method

.method static synthetic access$002(Lcom/mcloudproxy/lan/TokenLogin;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/mcloudproxy/lan/TokenLogin;->done:Z

    return p1
.end method

.method static synthetic access$100(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 24
    invoke-static {p0}, Lcom/mcloudproxy/lan/TokenLogin;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/mcloudproxy/lan/TokenLogin;)Landroid/webkit/WebView;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mcloudproxy/lan/TokenLogin;->wv:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/mcloudproxy/lan/TokenLogin;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/TokenLogin;->forward(Ljava/lang/String;)V

    return-void
.end method

.method private forward(Ljava/lang/String;)V
    .locals 2

    .line 99
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mcloudproxy/lan/TokenLogin$2;

    invoke-direct {v1, p0, p1}, Lcom/mcloudproxy/lan/TokenLogin$2;-><init>(Lcom/mcloudproxy/lan/TokenLogin;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 145
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 146
    return-void
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 150
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 151
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 152
    sparse-switch v3, :sswitch_data_0

    .line 159
    const/16 v4, 0x20

    if-ge v3, v4, :cond_0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "\\u%04x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 154
    :sswitch_0
    const-string v3, "\\\\"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 153
    :sswitch_1
    const-string v3, "\\\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 156
    :sswitch_2
    const-string v3, "\\r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 155
    :sswitch_3
    const-string v3, "\\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 157
    :sswitch_4
    const-string v3, "\\t"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 160
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 150
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 163
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_4
        0xa -> :sswitch_3
        0xd -> :sswitch_2
        0x22 -> :sswitch_1
        0x5c -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 56
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 57
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 58
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 59
    const v1, -0xf0eeeb

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 61
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 62
    const-string v2, "\u624b\u673a\u53f7 + \u9a8c\u8bc1\u7801\u767b\u5f55\u4e00\u6b21\uff0c\u4ee4\u724c\u4f1a\u81ea\u52a8\u5199\u5165\u4ee3\u7406\u5e76\u8fd4\u56de"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    const v2, -0x19140d

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 65
    const/16 v2, 0x12

    const/16 v3, 0xe

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 66
    const v2, -0xeae6de

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 67
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    new-instance v1, Landroid/webkit/WebView;

    invoke-direct {v1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mcloudproxy/lan/TokenLogin;->wv:Landroid/webkit/WebView;

    .line 71
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 72
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 73
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 74
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 75
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 76
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 78
    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 80
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 81
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 82
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 83
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 84
    iget-object v1, p0, Lcom/mcloudproxy/lan/TokenLogin;->wv:Landroid/webkit/WebView;

    new-instance v3, Lcom/mcloudproxy/lan/TokenLogin$Bridge;

    invoke-direct {v3, p0}, Lcom/mcloudproxy/lan/TokenLogin$Bridge;-><init>(Lcom/mcloudproxy/lan/TokenLogin;)V

    const-string v5, "MB"

    invoke-virtual {v1, v3, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    iget-object v1, p0, Lcom/mcloudproxy/lan/TokenLogin;->wv:Landroid/webkit/WebView;

    new-instance v3, Lcom/mcloudproxy/lan/TokenLogin$1;

    invoke-direct {v3, p0}, Lcom/mcloudproxy/lan/TokenLogin$1;-><init>(Lcom/mcloudproxy/lan/TokenLogin;)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 91
    iget-object v1, p0, Lcom/mcloudproxy/lan/TokenLogin;->wv:Landroid/webkit/WebView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    invoke-virtual {p0, p1}, Lcom/mcloudproxy/lan/TokenLogin;->setContentView(Landroid/view/View;)V

    .line 94
    iget-object p1, p0, Lcom/mcloudproxy/lan/TokenLogin;->wv:Landroid/webkit/WebView;

    const-string v1, "https://yun.139.com/w/#/"

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 95
    const-string p1, "\u767b\u5f55\u540e\u81ea\u52a8\u6293\u53d6\u5e76\u586b\u5165\u4ee4\u724c"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 96
    return-void
.end method
