.class Lcom/mcloudproxy/lan/TokenLogin$2;
.super Ljava/lang/Object;
.source "TokenLogin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mcloudproxy/lan/TokenLogin;->forward(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mcloudproxy/lan/TokenLogin;

.field final synthetic val$payload:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mcloudproxy/lan/TokenLogin;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    iput-object p2, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->val$payload:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 101
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_4

    iget-object v1, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    invoke-static {v1}, Lcom/mcloudproxy/lan/TokenLogin;->access$000(Lcom/mcloudproxy/lan/TokenLogin;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 102
    nop

    .line 104
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "http://127.0.0.1:8787/setup"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 106
    :try_start_1
    const-string v1, "POST"

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 107
    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 108
    const/16 v3, 0xfa0

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 109
    const/16 v3, 0x1f40

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 110
    const-string v3, "Content-Type"

    const-string v4, "application/json"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"text\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->val$payload:Ljava/lang/String;

    invoke-static {v4}, Lcom/mcloudproxy/lan/TokenLogin;->access$100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 112
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .line 113
    const-string v5, "UTF-8"

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/OutputStream;->write([B)V

    .line 114
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 115
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 116
    const/16 v4, 0xc8

    if-ne v3, v4, :cond_0

    .line 117
    iget-object v3, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    invoke-static {v3, v1}, Lcom/mcloudproxy/lan/TokenLogin;->access$002(Lcom/mcloudproxy/lan/TokenLogin;Z)Z

    .line 118
    iget-object v1, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    new-instance v3, Lcom/mcloudproxy/lan/TokenLogin$2$1;

    invoke-direct {v3, p0}, Lcom/mcloudproxy/lan/TokenLogin$2$1;-><init>(Lcom/mcloudproxy/lan/TokenLogin$2;)V

    invoke-virtual {v1, v3}, Lcom/mcloudproxy/lan/TokenLogin;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 130
    :cond_0
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v1, v2

    goto :goto_1

    .line 127
    :catch_0
    move-exception v1

    move-object v1, v2

    goto :goto_2

    .line 130
    :catchall_1
    move-exception v0

    :goto_1
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 131
    :cond_1
    throw v0

    .line 127
    :catch_1
    move-exception v2

    .line 130
    :goto_2
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 132
    :cond_2
    :goto_3
    iget-object v1, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    invoke-static {v1}, Lcom/mcloudproxy/lan/TokenLogin;->access$000(Lcom/mcloudproxy/lan/TokenLogin;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 133
    const-wide/16 v1, 0x640

    :try_start_2
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_4

    :catch_2
    move-exception v1

    .line 101
    :cond_3
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 136
    :cond_4
    iget-object v0, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    invoke-static {v0}, Lcom/mcloudproxy/lan/TokenLogin;->access$000(Lcom/mcloudproxy/lan/TokenLogin;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 137
    iget-object v0, p0, Lcom/mcloudproxy/lan/TokenLogin$2;->this$0:Lcom/mcloudproxy/lan/TokenLogin;

    new-instance v1, Lcom/mcloudproxy/lan/TokenLogin$2$2;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/TokenLogin$2$2;-><init>(Lcom/mcloudproxy/lan/TokenLogin$2;)V

    invoke-virtual {v0, v1}, Lcom/mcloudproxy/lan/TokenLogin;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 144
    :cond_5
    return-void
.end method
