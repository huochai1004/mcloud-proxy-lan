.class public Lcom/mcloudproxy/lan/ProxyService;
.super Landroid/app/Service;
.source "ProxyService.java"


# static fields
.field public static final ACTION_START:Ljava/lang/String; = "com.mcloudproxy.lan.action.START"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.mcloudproxy.lan.action.STOP"

.field public static final CHANNEL_ID:Ljava/lang/String; = "mc_proxy_channel"

.field public static final NOTIF_ID:I = 0x3e9

.field private static final TAG:Ljava/lang/String; = "ProxyService"


# instance fields
.field private nodeThread:Ljava/lang/Thread;

.field private volatile running:Z


# direct methods
.method public static synthetic $r8$lambda$e3wuoPkTAvzftDzc_TZ03Kvwo5Q(Lcom/mcloudproxy/lan/ProxyService;)V
    .locals 0

    invoke-direct {p0}, Lcom/mcloudproxy/lan/ProxyService;->lambda$startNode$0()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 30
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/ProxyService;->running:Z

    return-void
.end method

.method private buildNotification(Ljava/lang/String;)Landroid/app/Notification;
    .locals 7
    .param p1, "text"    # Ljava/lang/String;

    .line 91
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mcloudproxy/lan/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 92
    .local v0, "open":Landroid/content/Intent;
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 93
    const/high16 v1, 0x8000000

    .line 94
    .local v1, "flags":I
    const/high16 v2, 0x4000000

    or-int/2addr v1, v2

    .line 95
    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 98
    .local v2, "pi":Landroid/app/PendingIntent;
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_0

    .line 99
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v4, "mc_proxy_channel"

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .local v3, "b":Landroid/app/Notification$Builder;
    goto :goto_0

    .line 101
    .end local v3    # "b":Landroid/app/Notification$Builder;
    :cond_0
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 103
    .restart local v3    # "b":Landroid/app/Notification$Builder;
    :goto_0
    const v4, 0x1080088

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 104
    const-string v5, "mc-loud-proxy \u8fd0\u884c\u4e2d"

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 105
    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 106
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 107
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 108
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1f

    if-lt v4, v6, :cond_1

    .line 109
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    .line 111
    :cond_1
    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v4

    return-object v4
.end method

.method private createChannel()V
    .locals 4

    .line 81
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 82
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "\u4ee3\u7406\u670d\u52a1"

    const/4 v2, 0x2

    const-string v3, "mc_proxy_channel"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 84
    .local v0, "ch":Landroid/app/NotificationChannel;
    const-string v1, "mc-loud-proxy \u672c\u5730\u4ee3\u7406\u8fd0\u884c\u72b6\u6001"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 85
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/mcloudproxy/lan/ProxyService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 86
    .local v1, "nm":Landroid/app/NotificationManager;
    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 88
    .end local v0    # "ch":Landroid/app/NotificationChannel;
    .end local v1    # "nm":Landroid/app/NotificationManager;
    :cond_0
    return-void
.end method

.method private synthetic lambda$startNode$0()V
    .locals 9

    .line 58
    const-string v0, "ProxyService"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/mcloudproxy/lan/ProxyService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/mcloudproxy/lan/NodeRunner;->prepareWorkDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 59
    .local v2, "workDir":Ljava/io/File;
    new-instance v3, Ljava/io/File;

    const-string v4, "server.log"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 60
    .local v3, "logFile":Ljava/io/File;
    new-instance v4, Ljava/io/File;

    const-string v5, "server.mjs"

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 61
    .local v4, "script":Ljava/lang/String;
    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "node"

    aput-object v6, v5, v1

    const/4 v6, 0x1

    aput-object v4, v5, v6

    .line 62
    .local v5, "argv":[Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u542f\u52a8 Node: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", version="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/mcloudproxy/lan/NodeRunner;->nativeNodeVersion()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/mcloudproxy/lan/NodeRunner;->nativeStartNode([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 64
    .local v6, "rc":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Node \u8fd0\u884c\u65f6\u9000\u51fa, code="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    nop

    .end local v2    # "workDir":Ljava/io/File;
    .end local v3    # "logFile":Ljava/io/File;
    .end local v4    # "script":Ljava/lang/String;
    .end local v5    # "argv":[Ljava/lang/String;
    .end local v6    # "rc":I
    goto :goto_0

    .line 65
    :catchall_0
    move-exception v2

    .line 66
    .local v2, "t":Ljava/lang/Throwable;
    :try_start_1
    const-string v3, "Node \u542f\u52a8\u5931\u8d25"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 68
    nop

    .end local v2    # "t":Ljava/lang/Throwable;
    :goto_0
    iput-boolean v1, p0, Lcom/mcloudproxy/lan/ProxyService;->running:Z

    .line 69
    nop

    .line 70
    return-void

    .line 68
    :catchall_1
    move-exception v0

    iput-boolean v1, p0, Lcom/mcloudproxy/lan/ProxyService;->running:Z

    .line 69
    throw v0
.end method

.method private startNode()V
    .locals 3

    .line 55
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/ProxyService;->running:Z

    .line 56
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mcloudproxy/lan/ProxyService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/ProxyService$$ExternalSyntheticLambda0;-><init>(Lcom/mcloudproxy/lan/ProxyService;)V

    const-string v2, "mc-node-runtime"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mcloudproxy/lan/ProxyService;->nodeThread:Ljava/lang/Thread;

    .line 71
    iget-object v0, p0, Lcom/mcloudproxy/lan/ProxyService;->nodeThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 72
    iget-object v0, p0, Lcom/mcloudproxy/lan/ProxyService;->nodeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 73
    return-void
.end method

.method private stopNode()V
    .locals 1

    .line 76
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mcloudproxy/lan/ProxyService;->running:Z

    .line 78
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 116
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .line 34
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 35
    invoke-direct {p0}, Lcom/mcloudproxy/lan/ProxyService;->createChannel()V

    .line 36
    const-string v0, "\u4ee3\u7406\u542f\u52a8\u4e2d\u2026"

    invoke-direct {p0, v0}, Lcom/mcloudproxy/lan/ProxyService;->buildNotification(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x3e9

    invoke-virtual {p0, v1, v0}, Lcom/mcloudproxy/lan/ProxyService;->startForeground(ILandroid/app/Notification;)V

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->acquireWakeLock(Landroid/content/Context;)V

    .line 37
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 41
    if-nez p1, :cond_0

    const-string v0, "com.mcloudproxy.lan.action.START"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 42
    .local v0, "action":Ljava/lang/String;
    :goto_0
    const-string v1, "com.mcloudproxy.lan.action.STOP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 43
    const-string v1, "ProxyService"

    const-string v3, "\u6536\u5230\u505c\u6b62\u6307\u4ee4"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-direct {p0}, Lcom/mcloudproxy/lan/ProxyService;->stopNode()V

    .line 45
    invoke-virtual {p0, v2}, Lcom/mcloudproxy/lan/ProxyService;->stopForeground(Z)V

    .line 46
    invoke-virtual {p0}, Lcom/mcloudproxy/lan/ProxyService;->stopSelf()V

    .line 47
    const/4 v1, 0x2

    return v1

    .line 49
    :cond_1
    iget-boolean v1, p0, Lcom/mcloudproxy/lan/ProxyService;->running:Z

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/mcloudproxy/lan/ProxyService;->startNode()V

    .line 51
    :cond_2
    return v2
.end method
