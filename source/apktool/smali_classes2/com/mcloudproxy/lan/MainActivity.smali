.class public Lcom/mcloudproxy/lan/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final BASE:Ljava/lang/String; = "http://127.0.0.1:8787"

.field private static final REQ_NOTIF:I = 0x7d1

.field private static final TAG:Ljava/lang/String; = "MainActivity"


# instance fields
.field private healthFailCount:I

.field private final main:Landroid/os/Handler;

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private progress:Landroid/widget/ProgressBar;

.field private volatile stopping:Z

.field private tvDetail:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;

.field private volatile webLoaded:Z

.field private webView:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$3wt8hZ0RkLEUwvf4Ph7-WvjO-SA(Lcom/mcloudproxy/lan/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mcloudproxy/lan/MainActivity;->lambda$stopProxyConfirm$8(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4FW0L8kQ4XdLkKndtla9ePbmTn4(Lcom/mcloudproxy/lan/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$setupButtons$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$76YCyaWu3_eRXdUV4Bi4p47Tmv8(Lcom/mcloudproxy/lan/MainActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$pollHealth$9(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$9zgbhkvFdZ4NYmCzatOaSpzYnxI(Lcom/mcloudproxy/lan/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$setupButtons$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LlDS7zML9y8Umfh1e28K7tGz0zI(Lcom/mcloudproxy/lan/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$setupButtons$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RX5I9XZVCHcrZpIkpI4GadqpV3k(Lcom/mcloudproxy/lan/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$pasteTokenFromClipboard$12(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SMD7O9RSqv2hZ3Y8-0MwCkDAZRA(Lcom/mcloudproxy/lan/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->lambda$restartProxy$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$Su1YtehPy1ZMgm4s8bY8t3NgleE(Lcom/mcloudproxy/lan/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$setupButtons$6(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$atQjte7MFG2dEZEhGsnCZ6CQLAk(Lcom/mcloudproxy/lan/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$setupButtons$4(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e0XgPFcWQZdLvjOAdoTFCj2KN1k(Lcom/mcloudproxy/lan/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->pollHealth()V

    return-void
.end method

.method public static synthetic $r8$lambda$enDAVTTnfDxoQaEJp1pgbCBQG4A(Lcom/mcloudproxy/lan/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->lambda$pollHealth$10()V

    return-void
.end method

.method public static synthetic $r8$lambda$qSBjOEvSY3BzPElmIbhS3EOaLUQ(Lcom/mcloudproxy/lan/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$pasteTokenFromClipboard$11(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sYae8W8PugzfV-x_tIZjZTquhbQ(Lcom/mcloudproxy/lan/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$setupButtons$5(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tv7Mp9C20HpOBPkgG4-jaxsPImY(Lcom/mcloudproxy/lan/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mcloudproxy/lan/MainActivity;->lambda$setupButtons$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->main:Landroid/os/Handler;

    .line 53
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    .line 54
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    .line 55
    iput-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->stopping:Z

    .line 56
    iput v0, p0, Lcom/mcloudproxy/lan/MainActivity;->healthFailCount:I

    return-void
.end method

.method private httpGet(Ljava/lang/String;I)Ljava/lang/String;
    .locals 7
    .param p1, "urlStr"    # Ljava/lang/String;
    .param p2, "timeout"    # I

    .line 183
    const/4 v0, 0x0

    .line 185
    .local v0, "conn":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 186
    .local v1, "url":Ljava/net/URL;
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    move-object v0, v2

    .line 187
    const-string v2, "GET"

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 188
    invoke-virtual {v0, p2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 189
    invoke-virtual {v0, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 190
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 191
    .local v2, "code":I
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    .line 192
    const/16 v5, 0xc8

    if-lt v2, v5, :cond_0

    const/16 v5, 0x12c

    if-ge v2, v5, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    :goto_0
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 194
    .local v3, "br":Ljava/io/BufferedReader;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 196
    .local v4, "sb":Ljava/lang/StringBuilder;
    :goto_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    .local v6, "line":Ljava/lang/String;
    if-eqz v5, :cond_1

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 197
    :cond_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 198
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 198
    :cond_2
    return-object v5

    .line 202
    .end local v1    # "url":Ljava/net/URL;
    .end local v2    # "code":I
    .end local v3    # "br":Ljava/io/BufferedReader;
    .end local v4    # "sb":Ljava/lang/StringBuilder;
    .end local v6    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 203
    :cond_3
    throw v1

    .line 199
    :catch_0
    move-exception v1

    .line 200
    .local v1, "e":Ljava/lang/Exception;
    nop

    .line 202
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 200
    :cond_4
    const/4 v2, 0x0

    return-object v2
.end method

.method private static jsString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "s"    # Ljava/lang/String;

    .line 246
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 247
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 248
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 249
    .local v2, "c":C
    sparse-switch v2, :sswitch_data_0

    .line 254
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 250
    :sswitch_0
    const-string v3, "\\\\"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 251
    :sswitch_1
    const-string v3, "\\\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 253
    :sswitch_2
    const-string v3, "\\r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 252
    :sswitch_3
    const-string v3, "\\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    .end local v2    # "c":C
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 257
    .end local v1    # "i":I
    :cond_0
    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :sswitch_data_0
    .sparse-switch
        0xa -> :sswitch_3
        0xd -> :sswitch_2
        0x22 -> :sswitch_1
        0x5c -> :sswitch_0
    .end sparse-switch
.end method

.method private synthetic lambda$pasteTokenFromClipboard$11(Ljava/lang/String;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;

    .line 238
    const-string v0, "\u5df2\u7c98\u8d34\u5e76\u5c1d\u8bd5\u4fdd\u5b58\u4ee4\u724c"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private synthetic lambda$pasteTokenFromClipboard$12(Ljava/lang/String;)V
    .locals 2
    .param p1, "js"    # Ljava/lang/String;

    .line 237
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private synthetic lambda$pollHealth$10()V
    .locals 4

    .line 158
    const-string v0, "http://127.0.0.1:8787/health"

    const/16 v1, 0x7d0

    invoke-direct {p0, v0, v1}, Lcom/mcloudproxy/lan/MainActivity;->httpGet(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 159
    .local v0, "body":Ljava/lang/String;
    if-eqz v0, :cond_0

    const-string v1, "\"ok\":true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 160
    .local v1, "ok":Z
    :goto_0
    iget-object v2, p0, Lcom/mcloudproxy/lan/MainActivity;->main:Landroid/os/Handler;

    new-instance v3, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v1}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mcloudproxy/lan/MainActivity;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    return-void
.end method

.method private synthetic lambda$pollHealth$9(Z)V
    .locals 4
    .param p1, "ok"    # Z

    .line 161
    iget-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->stopping:Z

    if-eqz v0, :cond_0

    return-void

    .line 162
    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    .line 163
    iput v0, p0, Lcom/mcloudproxy/lan/MainActivity;->healthFailCount:I

    .line 164
    const-string v2, "\u8fd0\u884c\u4e2d"

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->detail(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3, v0}, Lcom/mcloudproxy/lan/MainActivity;->setStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 165
    iget-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    if-nez v0, :cond_3

    .line 166
    iput-boolean v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    .line 167
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "http://127.0.0.1:8787/setup"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 170
    :cond_1
    iget v2, p0, Lcom/mcloudproxy/lan/MainActivity;->healthFailCount:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/mcloudproxy/lan/MainActivity;->healthFailCount:I

    .line 171
    iget v2, p0, Lcom/mcloudproxy/lan/MainActivity;->healthFailCount:I

    const/16 v3, 0x14

    if-lt v2, v3, :cond_2

    .line 172
    const-string v1, "\u542f\u52a8\u5931\u8d25"

    const-string v2, "\u65e0\u6cd5\u8fde\u63a5 http://127.0.0.1:8787/health \uff0c\u8bf7\u67e5\u770b\u201c\u9519\u8bef\u65e5\u5fd7\u201d\u3002"

    invoke-direct {p0, v1, v2, v0}, Lcom/mcloudproxy/lan/MainActivity;->setStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 174
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b49\u5f85\u4ee3\u7406\u5c31\u7eea\u2026\uff08"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mcloudproxy/lan/MainActivity;->healthFailCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/20\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u542f\u52a8\u4e2d"

    invoke-direct {p0, v2, v0, v1}, Lcom/mcloudproxy/lan/MainActivity;->setStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 177
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 178
    return-void
.end method

.method private synthetic lambda$restartProxy$7()V
    .locals 0

    .line 135
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->startProxy()V

    .line 136
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->pollHealth()V

    .line 137
    return-void
.end method

.method private synthetic lambda$setupButtons$0(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 96
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->pasteTokenFromClipboard()V

    return-void
.end method

.method private synthetic lambda$setupButtons$1(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 97
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->restartProxy()V

    return-void
.end method

.method private synthetic lambda$setupButtons$2(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 98
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->stopProxyConfirm()V

    return-void
.end method

.method private synthetic lambda$setupButtons$3(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 99
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->showLogs()V

    return-void
.end method

.method private synthetic lambda$setupButtons$4(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 100
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->showHelp()V

    return-void
.end method

.method private synthetic lambda$setupButtons$5(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 101
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->requestIgnoreBattery()V

    return-void
.end method

.method private synthetic lambda$setupButtons$6(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 103
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    .line 104
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "http://127.0.0.1:8787/setup"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 105
    return-void
.end method

.method private synthetic lambda$stopProxyConfirm$8(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 145
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->stopping:Z

    .line 146
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    .line 147
    iget-object v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 148
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mcloudproxy/lan/ProxyService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lcom/mcloudproxy/lan/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 149
    const-string v1, "\u5df2\u505c\u6b62"

    const-string v2, "\u4ee3\u7406\u5df2\u505c\u6b62\uff0c\u70b9\u51fb\u201c\u91cd\u542f\u4ee3\u7406\u201d\u6062\u590d\u3002"

    invoke-direct {p0, v1, v2, v0}, Lcom/mcloudproxy/lan/MainActivity;->setStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 150
    return-void
.end method

.method private pasteTokenFromClipboard()V
    .locals 9

    .line 218
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Lcom/mcloudproxy/lan/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 219
    .local v1, "cm":Landroid/content/ClipboardManager;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 220
    .local v2, "cd":Landroid/content/ClipData;
    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_2

    .line 224
    :cond_1
    invoke-virtual {v2, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 225
    .local v3, "text":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "Basic"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 229
    :cond_2
    iget-boolean v4, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    if-nez v4, :cond_3

    .line 230
    iput-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    .line 231
    iget-object v4, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v5, "http://127.0.0.1:8787/setup"

    invoke-virtual {v4, v5}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 233
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "(function(){var t=document.getElementById(\'tok\');if(t){t.value="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 234
    invoke-static {v3}, Lcom/mcloudproxy/lan/MainActivity;->jsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";var b=document.getElementById(\'save-tok\');if(b)b.click();return \'ok\';}return \'no-textarea\';})()"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 237
    .local v4, "js":Ljava/lang/String;
    iget-object v5, p0, Lcom/mcloudproxy/lan/MainActivity;->main:Landroid/os/Handler;

    new-instance v6, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, v4}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mcloudproxy/lan/MainActivity;Ljava/lang/String;)V

    const-wide/16 v7, 0x12c

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 241
    nop

    .end local v1    # "cm":Landroid/content/ClipboardManager;
    .end local v2    # "cd":Landroid/content/ClipData;
    .end local v3    # "text":Ljava/lang/String;
    .end local v4    # "js":Ljava/lang/String;
    goto :goto_3

    .line 226
    .restart local v1    # "cm":Landroid/content/ClipboardManager;
    .restart local v2    # "cd":Landroid/content/ClipData;
    .restart local v3    # "text":Ljava/lang/String;
    :cond_4
    :goto_1
    const-string v4, "\u526a\u8d34\u677f\u91cc\u6ca1\u6709 Basic \u4ee4\u724c\uff0c\u8bf7\u5148\u590d\u5236\u6293\u5230\u7684 authorization"

    invoke-static {p0, v4, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    .line 227
    return-void

    .line 221
    .end local v3    # "text":Ljava/lang/String;
    :cond_5
    :goto_2
    const-string v4, "\u526a\u8d34\u677f\u4e3a\u7a7a"

    invoke-static {p0, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 222
    return-void

    .line 239
    .end local v1    # "cm":Landroid/content/ClipboardManager;
    .end local v2    # "cd":Landroid/content/ClipData;
    :catch_0
    move-exception v1

    .line 240
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7c98\u8d34\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 242
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_3
    return-void
.end method

.method private pollHealth()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 180
    return-void
.end method

.method private requestIgnoreBattery()V
    .locals 4

    .line 311
    nop

    .line 312
    invoke-virtual {p0}, Lcom/mcloudproxy/lan/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 314
    .local v0, "pkg":Ljava/lang/String;
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 315
    .local v1, "i":Landroid/content/Intent;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 316
    invoke-virtual {p0, v1}, Lcom/mcloudproxy/lan/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 319
    .end local v1    # "i":Landroid/content/Intent;
    goto :goto_0

    .line 317
    :catch_0
    move-exception v1

    .line 318
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u4e2d\u624b\u52a8\u5173\u95ed\u672c App \u7684\u7535\u6c60\u4f18\u5316"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 321
    .end local v0    # "pkg":Ljava/lang/String;
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private requestRuntimePermissions()V
    .locals 3

    .line 109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 110
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 111
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v0, 0x7d1

    invoke-virtual {p0, v1, v0}, Lcom/mcloudproxy/lan/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 114
    :cond_0
    return-void
.end method

.method private restartProxy()V
    .locals 4

    .line 128
    const-string v0, "\u6b63\u5728\u91cd\u542f\u4ee3\u7406\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 129
    const-string v0, "\u6b63\u5728\u91cd\u542f\u672c\u5730\u4ee3\u7406\u670d\u52a1\u2026"

    const/4 v2, 0x1

    const-string v3, "\u542f\u52a8\u4e2d"

    invoke-direct {p0, v3, v0, v2}, Lcom/mcloudproxy/lan/MainActivity;->setStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 130
    iput-boolean v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    .line 131
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v2, "about:blank"

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 132
    iput v1, p0, Lcom/mcloudproxy/lan/MainActivity;->healthFailCount:I

    .line 133
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mcloudproxy/lan/ProxyService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 134
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 138
    return-void
.end method

.method private setStatus(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    return-void
.end method

.method private setupButtons()V
    .locals 2

    .line 96
    sget v0, Lcom/mcloudproxy/lan/R$id;->btnPaste:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    sget v0, Lcom/mcloudproxy/lan/R$id;->btnRestart:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    sget v0, Lcom/mcloudproxy/lan/R$id;->btnStop:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    sget v0, Lcom/mcloudproxy/lan/R$id;->btnLogs:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    sget v0, Lcom/mcloudproxy/lan/R$id;->btnHelp:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    sget v0, Lcom/mcloudproxy/lan/R$id;->btnBat:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    sget v0, Lcom/mcloudproxy/lan/R$id;->btnOpenSetup:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    return-void
.end method

.method private setupWebView()V
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 79
    .local v0, "ws":Landroid/webkit/WebSettings;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 80
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 81
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 82
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 83
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 84
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 85
    iget-object v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/mcloudproxy/lan/AppWebViewClient;

    invoke-direct {v2}, Lcom/mcloudproxy/lan/AppWebViewClient;-><init>()V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 93
    return-void
.end method

.method private showHelp()V
    .locals 4

    .line 292
    const-string v0, "mc-loud-proxy Android \u4f7f\u7528\u8bf4\u660e\n\n1) \u6293\u4ee4\u724c\uff1a\u7528 Reqable/ProxyPin \u6293\u201c\u4e2d\u56fd\u79fb\u52a8\u4e91\u76d8\u201dApp\uff0c\n   \u627e POST .../auth/refreshToken\uff0c\u590d\u5236\u8bf7\u6c42\u5934\u91cc\n   authorization \u6574\u6bb5 Basic ...== \uff1b\n2) \u5728\u4e0b\u65b9\u8bbe\u7f6e\u9875\u7c98\u8d34\u5e76\u4fdd\u5b58\uff1b\u4fdd\u5b58\u540e\u9876\u90e8\u4f1a\u663e\u793a\u8d26\u53f7\u4e0e\u5230\u671f\u65f6\u95f4\uff1b\n3) \u804a\u5929\u5ba2\u6237\u7aef\u914d\u7f6e\uff1a\n   Base URL: http://127.0.0.1:8787/v1\n   API Key : \u4efb\u610f\u975e\u7a7a\u5b57\u7b26\u4e32\uff08\u5982 sk-123456\uff09\n   \u6a21\u578b    : \u4ece /v1/models \u83b7\u53d6\n4) \u4fdd\u6d3b\uff1a\u5141\u8bb8\u901a\u77e5\u3001\u5173\u95ed\u7535\u6c60\u4f18\u5316\u3001\u628a\u672c App \u52a0\u5165\u540e\u53f0\u767d\u540d\u5355\uff1b\n5) \u4ee4\u724c\u8fc7\u671f\u540e\u91cd\u590d\u7b2c 1\u30012 \u6b65\u5373\u53ef\uff0c\u65e0\u9700\u91cd\u542f\u3002\n\n\u8bbe\u7f6e\u9875\u5730\u5740\uff1ahttp://127.0.0.1:8787/setup\n\u5065\u5eb7\u68c0\u67e5\uff1ahttp://127.0.0.1:8787/health"

    .line 306
    .local v0, "help":Ljava/lang/String;
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u4f7f\u7528\u8bf4\u660e"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 307
    const-string v2, "\u77e5\u9053\u4e86"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 308
    return-void
.end method

.method private showLogs()V
    .locals 9

    .line 261
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mcloudproxy/lan/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mc-loud-proxy/server.log"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 264
    .local v0, "log":Ljava/io/File;
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 265
    const-string v1, "\u6682\u65e0\u65e5\u5fd7\uff08\u4ee3\u7406\u53ef\u80fd\u5c1a\u672a\u5199\u5165\uff09\u3002"

    .local v1, "text":Ljava/lang/String;
    goto :goto_2

    .line 267
    .end local v1    # "text":Ljava/lang/String;
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 268
    .local v1, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 271
    .local v2, "br":Ljava/io/BufferedReader;
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "line":Ljava/lang/String;
    if-eqz v3, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 272
    :cond_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 273
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x78

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 274
    .local v3, "from":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 275
    .local v5, "sb":Ljava/lang/StringBuilder;
    move v6, v3

    .local v6, "i":I
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0xa

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 276
    .end local v6    # "i":I
    :cond_2
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v6

    .line 280
    .end local v2    # "br":Ljava/io/BufferedReader;
    .end local v3    # "from":I
    .end local v4    # "line":Ljava/lang/String;
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .local v1, "text":Ljava/lang/String;
    :goto_2
    goto :goto_3

    .line 278
    .end local v1    # "text":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 279
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bfb\u53d6\u65e5\u5fd7\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 281
    .local v1, "text":Ljava/lang/String;
    :goto_3
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 282
    .local v2, "sv":Landroid/widget/ScrollView;
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 283
    .local v3, "tv":Landroid/widget/TextView;
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 285
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 286
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 287
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "\u9519\u8bef\u65e5\u5fd7\uff08\u5c3e\u90e8\uff09"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 288
    const-string v5, "\u5173\u95ed"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 289
    return-void
.end method

.method private startProxy()V
    .locals 3

    .line 117
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/MainActivity;->stopping:Z

    .line 118
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mcloudproxy/lan/ProxyService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 119
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "com.mcloudproxy.lan.action.START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 120
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 121
    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 125
    :goto_0
    return-void
.end method

.method private stopProxyConfirm()V
    .locals 3

    .line 141
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 142
    const-string v1, "\u505c\u6b62\u4ee3\u7406"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 143
    const-string v1, "\u505c\u6b62\u540e\u672c\u673a\u6240\u6709\u804a\u5929\u5ba2\u6237\u7aef\u5c06\u65e0\u6cd5\u4f7f\u7528 /v1 \u63a5\u53e3\u3002\u786e\u5b9a\u505c\u6b62\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V

    .line 144
    const-string v2, "\u505c\u6b62"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 151
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 153
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 60
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    sget v0, Lcom/mcloudproxy/lan/R$layout;->activity_main:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->setContentView(I)V

    .line 63
    sget v0, Lcom/mcloudproxy/lan/R$id;->tvStatus:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->tvStatus:Landroid/widget/TextView;

    .line 64
    sget v0, Lcom/mcloudproxy/lan/R$id;->tvDetail:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->tvDetail:Landroid/widget/TextView;

    .line 65
    sget v0, Lcom/mcloudproxy/lan/R$id;->progress:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->progress:Landroid/widget/ProgressBar;

    .line 66
    sget v0, Lcom/mcloudproxy/lan/R$id;->webView:I

    invoke-virtual {p0, v0}, Lcom/mcloudproxy/lan/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    .line 68
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->setupWebView()V

    .line 69
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->attach(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "http://127.0.0.1:8787/setup"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z

    .line 70
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->requestRuntimePermissions()V

    .line 72
    const-string v0, "\u6b63\u5728\u542f\u52a8\u672c\u5730\u4ee3\u7406\u670d\u52a1\u2026"

    const/4 v1, 0x1

    const-string v2, "\u542f\u52a8\u4e2d"

    invoke-direct {p0, v2, v0, v1}, Lcom/mcloudproxy/lan/MainActivity;->setStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 73
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->startProxy()V

    .line 74
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->pollHealth()V

    .line 75
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 325
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 327
    return-void
.end method
