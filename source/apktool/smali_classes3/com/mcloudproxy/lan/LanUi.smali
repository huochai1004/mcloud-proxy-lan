.class public final Lcom/mcloudproxy/lan/LanUi;
.super Ljava/lang/Object;
.source "LanUi.java"


# static fields
.field private static final C_ACCENT:I = -0x485b01

.field private static final C_ACCENT2:I = -0x824b01

.field private static final C_ACCENT_INK:I = -0xf4f3ee

.field private static final C_DANGER:I = -0x8274

.field private static final C_INK:I = -0xb0f18

.field private static final C_INK2:I = -0x575a60

.field private static final C_INK3:I = -0x95979b

.field private static final C_LINE:I = 0x14ffffff

.field private static final C_LINE2:I = 0x29ffffff

.field private static final C_MINT:I = -0x811740

.field private static final C_PAGE:I = -0xf8f7f3

.field private static final C_SOFT:I = 0x26b7a4ff

.field private static final C_SURFACE:I = -0xecebe4

.field private static final C_SURFACE2:I = -0xe5e4db

.field private static final C_WARN:I = -0x4d95

.field private static final LOCAL:Ljava/lang/String; = "http://127.0.0.1:8787"

.field private static final PORT:I = 0x2253

.field private static final TAG:Ljava/lang/String; = "LanUi"

.field private static activity:Landroid/app/Activity;

.field private static box:Landroid/widget/LinearLayout;

.field private static volatile ip:Ljava/lang/String;

.field private static volatile ipAt:J

.field private static volatile keySet:Z

.field private static volatile lanOn:Z

.field private static nsdRegistered:Z

.field private static receiverRegistered:Z

.field private static swLan:Landroid/widget/Switch;

.field private static volatile switching:Z

.field private static tvAddr:Landroid/widget/TextView;

.field private static tvWarn:Landroid/widget/TextView;

.field private static ui:Landroid/os/Handler;

.field private static wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 88
    const-string v0, ""

    sput-object v0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    .line 89
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mcloudproxy/lan/LanUi;->ipAt:J

    .line 90
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    .line 91
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mcloudproxy/lan/LanUi;->keySet:Z

    .line 92
    sput-boolean v0, Lcom/mcloudproxy/lan/LanUi;->switching:Z

    .line 93
    sput-boolean v0, Lcom/mcloudproxy/lan/LanUi;->receiverRegistered:Z

    .line 94
    sput-boolean v0, Lcom/mcloudproxy/lan/LanUi;->nsdRegistered:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 59
    sget-boolean v0, Lcom/mcloudproxy/lan/LanUi;->switching:Z

    return v0
.end method

.method static synthetic access$100(Z)V
    .locals 0

    .line 59
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->setLan(Z)V

    return-void
.end method

.method static synthetic access$1000(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)V
    .locals 0

    .line 59
    invoke-static {p0, p1, p2}, Lcom/mcloudproxy/lan/LanUi;->importToken(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic access$1100(Landroid/app/Activity;)V
    .locals 0

    .line 59
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->clearToken(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 59
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->cachedIp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->applyState(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1402(J)J
    .locals 0

    .line 59
    sput-wide p0, Lcom/mcloudproxy/lan/LanUi;->ipAt:J

    return-wide p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 59
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->apiUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-static {p0, p1, p2}, Lcom/mcloudproxy/lan/LanUi;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 59
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->setupUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 0

    .line 59
    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .locals 1

    .line 59
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 59
    invoke-static {p0, p1, p2}, Lcom/mcloudproxy/lan/LanUi;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800()V
    .locals 0

    .line 59
    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->refresh()V

    return-void
.end method

.method static synthetic access$900(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->exportToken(Landroid/app/Activity;[Ljava/lang/String;)V

    return-void
.end method

.method public static declared-synchronized acquireWakeLock(Landroid/content/Context;)V
    .locals 4

    const-class v0, Lcom/mcloudproxy/lan/LanUi;

    monitor-enter v0

    .line 130
    :try_start_0
    sget-object v1, Lcom/mcloudproxy/lan/LanUi;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 131
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    .line 133
    :cond_1
    :try_start_2
    const-string v1, "mcloudproxy:proxy"

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    sput-object p0, Lcom/mcloudproxy/lan/LanUi;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 134
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 135
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 136
    const-string p0, "LanUi"

    const-string v1, "WakeLock acquired"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 139
    goto :goto_0

    .line 137
    :catchall_0
    move-exception p0

    .line 138
    :try_start_3
    const-string v1, "LanUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WakeLock \u83b7\u53d6\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 140
    :goto_0
    monitor-exit v0

    return-void

    .line 129
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static apiUrl()Ljava/lang/String;
    .locals 2

    .line 554
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2253

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/v1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static applyState(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 829
    const-string v0, ""

    sget-object v1, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    if-nez v1, :cond_0

    return-void

    .line 831
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 832
    const-string p0, "lanEnabled"

    sget-boolean v2, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    .line 833
    const-string p0, "apiKeyConfigured"

    sget-boolean v2, Lcom/mcloudproxy/lan/LanUi;->keySet:Z

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/mcloudproxy/lan/LanUi;->keySet:Z

    .line 834
    const-string p0, "ip"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 835
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    sput-object p0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    goto :goto_0

    .line 836
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_2

    sput-object p1, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    goto :goto_0

    .line 837
    :cond_2
    sput-object v0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 840
    :goto_0
    goto :goto_1

    .line 838
    :catchall_0
    move-exception p0

    .line 839
    if-eqz p1, :cond_3

    sput-object p1, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    .line 841
    :cond_3
    :goto_1
    const/4 p0, 0x1

    sput-boolean p0, Lcom/mcloudproxy/lan/LanUi;->switching:Z

    .line 842
    const/4 p0, 0x0

    :try_start_1
    sget-object p1, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    if-eqz p1, :cond_4

    sget-boolean v0, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_4
    sput-boolean p0, Lcom/mcloudproxy/lan/LanUi;->switching:Z

    .line 843
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 844
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    const-string p1, "\u672a\u68c0\u6d4b\u5230 Wi-Fi \u5c40\u57df\u7f51 IP \u00b7 \u672c\u673a http://127.0.0.1:8787/v1 \u4ecd\u53ef\u7528"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 845
    :cond_5
    sget-boolean p0, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    if-nez p0, :cond_6

    .line 846
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u4ec5\u672c\u673a \u00b7 Wi-Fi IP "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "http://127.0.0.1:8787"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/v1"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 848
    :cond_6
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5c40\u57df\u7f51 API\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->apiUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\u5c40\u57df\u7f51\u8bbe\u7f6e\u9875\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/mcloudproxy/lan/LanUi;->setupUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\u5065\u5eb7\u68c0\u67e5\uff1ahttp://"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x2253

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/health"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 851
    :goto_2
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    if-eqz p0, :cond_9

    .line 852
    sget-boolean p0, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    if-eqz p0, :cond_7

    sget-boolean p0, Lcom/mcloudproxy/lan/LanUi;->keySet:Z

    if-nez p0, :cond_7

    .line 853
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    const-string p1, "\u26a0 \u672a\u8bbe\u7f6e apiKey\uff1a\u540c\u4e00 Wi-Fi \u4e0b\u522b\u4eba\u53ef\u76f4\u63a5\u8c03\u7528 /v1\uff0c\u5efa\u8bae\u70b9\u300c\u8bbe\u7f6e apiKey\u300d"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 854
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    const p1, -0x8274

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 855
    const p0, 0x22ff7d8c

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->tintWarn(I)V

    goto :goto_3

    .line 856
    :cond_7
    sget-boolean p0, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    if-eqz p0, :cond_8

    .line 857
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    const-string p1, "\u5df2\u8bbe apiKey\uff1a\u5176\u4ed6\u8bbe\u5907 /v1 \u9700\u586b\u8be5\u5bc6\u94a5\uff08\u672c\u673a 127.0.0.1 \u514d\u5bc6\u94a5\uff09"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 858
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    const p1, -0x811740

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 859
    const p0, 0x227ee8c0

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->tintWarn(I)V

    goto :goto_3

    .line 861
    :cond_8
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    const-string p1, "\u5c40\u57df\u7f51\u8bbf\u95ee\u5df2\u5173\u95ed\uff0c\u76d1\u542c 127.0.0.1:8787"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 862
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    const p1, -0x95979b

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 863
    const p0, 0x14ffffff

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->tintWarn(I)V

    .line 866
    :cond_9
    :goto_3
    return-void

    .line 842
    :catchall_1
    move-exception p1

    sput-boolean p0, Lcom/mcloudproxy/lan/LanUi;->switching:Z

    throw p1
.end method

.method public static declared-synchronized attach(Landroid/app/Activity;)V
    .locals 3

    const-class v0, Lcom/mcloudproxy/lan/LanUi;

    monitor-enter v0

    .line 100
    :try_start_0
    sput-object p0, Lcom/mcloudproxy/lan/LanUi;->activity:Landroid/app/Activity;

    .line 101
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/mcloudproxy/lan/LanUi;->ui:Landroid/os/Handler;

    .line 102
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->ensureDefaultLan(Landroid/content/Context;)V

    .line 103
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->registerBridge(Landroid/app/Activity;)V

    .line 104
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->registerReceiver(Landroid/app/Activity;)V

    .line 105
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->registerNsd(Landroid/content/Context;)V

    .line 106
    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Lcom/mcloudproxy/lan/LanUi;->scheduleRefresh(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    monitor-exit v0

    return-void

    .line 99
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static buildUi(Landroid/app/Activity;)V
    .locals 12

    .line 261
    :try_start_0
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 262
    :cond_0
    const-string v0, "tvStatus"

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 263
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 264
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 265
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 266
    invoke-static {p0, v0, v1}, Lcom/mcloudproxy/lan/LanUi;->styleNativeHeader(Landroid/app/Activity;Landroid/view/ViewGroup;F)V

    .line 268
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    .line 269
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 270
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lcom/mcloudproxy/lan/LanUi;->cardBg(F)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 271
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v1

    float-to-int v2, v2

    .line 272
    sget-object v4, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 273
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 276
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 277
    const-string v5, "LAN  \u00b7  \u5c40\u57df\u7f51\u7248\u63a7\u5236\u53f0"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    const v5, -0x485b01

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 279
    const/high16 v5, 0x41280000    # 10.5f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 280
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 281
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 282
    const v6, 0x26b7a4ff

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 283
    const/high16 v6, 0x42c60000    # 99.0f

    mul-float/2addr v6, v1

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 284
    float-to-int v6, v1

    const v7, 0x14ffffff

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 285
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 286
    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v5, v1

    float-to-int v5, v5

    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v6, v1

    float-to-int v6, v6

    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 287
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 289
    const/high16 v8, 0x41000000    # 8.0f

    mul-float/2addr v8, v1

    float-to-int v8, v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 290
    sget-object v9, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 292
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 293
    const-string v6, "\u5c40\u57df\u7f51\u8bbf\u95ee"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 294
    const v6, -0xb0f18

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 295
    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 296
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v9, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 297
    sget-object v9, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    .line 301
    const v9, -0x575a60

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 302
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    const/high16 v9, 0x41380000    # 11.5f

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 303
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    sget-object v10, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 304
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 305
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    const-string v4, "\u6b63\u5728\u8bfb\u53d6\u5c40\u57df\u7f51\u5730\u5740\u2026"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 308
    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 309
    sget-object v4, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    sget-object v10, Lcom/mcloudproxy/lan/LanUi;->tvAddr:Landroid/widget/TextView;

    invoke-virtual {v4, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    .line 312
    const/16 v4, -0x4d95

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 314
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    invoke-virtual {v2, v5, v8, v5, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 315
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    const v4, 0x22ffb26b

    invoke-static {v1, v4}, Lcom/mcloudproxy/lan/LanUi;->softBg(FI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 316
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 318
    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v1

    float-to-int v4, v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 319
    sget-object v5, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    sget-object v8, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    invoke-virtual {v5, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    new-instance v2, Landroid/widget/Switch;

    invoke-direct {v2, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    .line 322
    const-string v5, "\u5141\u8bb8\u5c40\u57df\u7f51\u8bbf\u95ee\uff080.0.0.0\uff09"

    invoke-virtual {v2, v5}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 323
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    invoke-virtual {v2, v6}, Landroid/widget/Switch;->setTextColor(I)V

    .line 324
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v5}, Landroid/widget/Switch;->setTextSize(F)V

    .line 325
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    sget-boolean v6, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    invoke-virtual {v2, v6}, Landroid/widget/Switch;->setChecked(Z)V

    .line 326
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    invoke-static {v2}, Lcom/mcloudproxy/lan/LanUi;->styleSwitch(Landroid/widget/Switch;)V

    .line 327
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    new-instance v6, Lcom/mcloudproxy/lan/LanUi$1;

    invoke-direct {v6}, Lcom/mcloudproxy/lan/LanUi$1;-><init>()V

    invoke-virtual {v2, v6}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 333
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 335
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 336
    sget-object v4, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    sget-object v6, Lcom/mcloudproxy/lan/LanUi;->swLan:Landroid/widget/Switch;

    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 339
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 340
    const-string v4, "\u590d\u5236 API \u5730\u5740"

    new-instance v6, Lcom/mcloudproxy/lan/LanUi$2;

    invoke-direct {v6, p0}, Lcom/mcloudproxy/lan/LanUi$2;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v4, v6}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 343
    const-string v4, "\u590d\u5236\u8bbe\u7f6e\u9875"

    new-instance v6, Lcom/mcloudproxy/lan/LanUi$3;

    invoke-direct {v6, p0}, Lcom/mcloudproxy/lan/LanUi$3;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v4, v6}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 346
    const-string v4, "\u4e8c\u7ef4\u7801"

    new-instance v6, Lcom/mcloudproxy/lan/LanUi$4;

    invoke-direct {v6, p0}, Lcom/mcloudproxy/lan/LanUi$4;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v4, v6}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    const-string v4, "\u8bbe\u7f6e apiKey"

    new-instance v6, Lcom/mcloudproxy/lan/LanUi$5;

    invoke-direct {v6, p0}, Lcom/mcloudproxy/lan/LanUi$5;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v4, v6}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 360
    mul-float/2addr v5, v1

    float-to-int v5, v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 361
    sget-object v5, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    const-string v2, "\u4e00\u952e\u767b\u5f55\u53d6\u4ee4\u724c"

    new-instance v4, Lcom/mcloudproxy/lan/LanUi$6;

    invoke-direct {v4, p0}, Lcom/mcloudproxy/lan/LanUi$6;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v2, v4, v3}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/widget/Button;

    move-result-object v2

    .line 373
    const/16 v4, 0xa

    invoke-static {v1, v4}, Lcom/mcloudproxy/lan/LanUi;->fullLp(FI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    sget-object v4, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    const-string v2, "\u4ee4\u724c\u7ba1\u7406 / \u5bfc\u51fa"

    new-instance v4, Lcom/mcloudproxy/lan/LanUi$7;

    invoke-direct {v4, p0}, Lcom/mcloudproxy/lan/LanUi$7;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v2, v4, v3}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/widget/Button;

    move-result-object p0

    .line 380
    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/mcloudproxy/lan/LanUi;->fullLp(FI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 381
    sget-object v2, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 383
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 385
    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 386
    sget-object v1, Lcom/mcloudproxy/lan/LanUi;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 389
    goto :goto_1

    .line 263
    :cond_2
    :goto_0
    return-void

    .line 387
    :catchall_0
    move-exception p0

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u754c\u9762\u6784\u5efa\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LanUi"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    :goto_1
    return-void
.end method

.method private static cachedIp(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 145
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 146
    sget-wide v2, Lcom/mcloudproxy/lan/LanUi;->ipAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x9c4

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 147
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->detectIp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    .line 148
    sput-wide v0, Lcom/mcloudproxy/lan/LanUi;->ipAt:J

    .line 150
    :cond_0
    sget-object p0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    return-object p0
.end method

.method private static cardBg(F)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 485
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 486
    const v1, -0xecebe4

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 487
    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, p0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 488
    float-to-int p0, p0

    const v1, 0x14ffffff

    invoke-virtual {v0, p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 489
    return-object v0
.end method

.method private static clearToken(Landroid/app/Activity;)V
    .locals 4

    .line 707
    :try_start_0
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->readConfig(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object v0

    .line 708
    const-string v1, "authorization"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 709
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->workDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const-string v3, "config.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mcloudproxy/lan/LanUi;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 710
    const-string v0, "\u5df2\u6e05\u9664\u672c\u5730\u4ee4\u724c\uff0c\u70b9\u300c\u91cd\u542f\u4ee3\u7406\u300d\u540e\u751f\u6548"

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 713
    goto :goto_0

    .line 711
    :catchall_0
    move-exception v0

    .line 712
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6e05\u9664\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 714
    :goto_0
    return-void
.end method

.method private static copy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 558
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 560
    :cond_0
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 561
    invoke-static {p2, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u590d\u5236 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 565
    goto :goto_0

    .line 563
    :catchall_0
    move-exception p2

    .line 564
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u590d\u5236\u5931\u8d25\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 566
    :goto_0
    return-void

    .line 558
    :cond_1
    :goto_1
    const-string p1, "\u6ca1\u6709\u68c0\u6d4b\u5230 Wi-Fi \u5c40\u57df\u7f51 IP"

    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static detail(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 121
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->cachedIp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 122
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u672c\u5730\u4ee3\u7406\u5de5\u4f5c\u6b63\u5e38 \u00b7 http://127.0.0.1:8787/v1 \u00b7 \u5c40\u57df\u7f51\uff1ahttp://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x2253

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/setup\u3001/v1"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_1
    :goto_0
    const-string p0, "\u672c\u5730\u4ee3\u7406\u5de5\u4f5c\u6b63\u5e38 \u00b7 http://127.0.0.1:8787/v1 \u00b7 \u672a\u68c0\u6d4b\u5230 Wi-Fi \u5c40\u57df\u7f51 IP"

    return-object p0
.end method

.method private static detectIp(Landroid/content/Context;)Ljava/lang/String;
    .locals 14

    .line 154
    const-string v0, "|"

    const-string v1, "wifi"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 157
    const/16 v3, 0x2e

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v7

    .line 158
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/net/NetworkInterface;

    .line 159
    invoke-virtual {v8}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v9

    .line 160
    if-eqz v9, :cond_0

    invoke-virtual {v8}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-virtual {v8}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v10

    if-nez v10, :cond_0

    invoke-virtual {v8}, Ljava/net/NetworkInterface;->isVirtual()Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_0

    .line 161
    :cond_1
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 162
    const-string v11, "lo"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "rmnet"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "ccmni"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "pdp"

    .line 163
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "wwan"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "tun"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "tap"

    .line 164
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "docker"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "virbr"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "veth"

    .line 165
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "sit"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    const-string v11, "br-"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto/16 :goto_0

    .line 166
    :cond_2
    invoke-virtual {v8}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_3
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/net/InetAddress;

    .line 167
    invoke-virtual {v11}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v11}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v12

    if-nez v12, :cond_3

    instance-of v12, v11, Ljava/net/Inet6Address;

    if-eqz v12, :cond_4

    goto :goto_1

    .line 168
    :cond_4
    invoke-virtual {v11}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v11

    .line 169
    if-eqz v11, :cond_3

    invoke-virtual {v11, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    if-gez v12, :cond_5

    goto :goto_1

    .line 170
    :cond_5
    const-string v12, "wlan"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_9

    invoke-virtual {v10, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "ap"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "swlan"

    .line 171
    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "wlp"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    goto :goto_3

    .line 172
    :cond_6
    const-string v12, "eth"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_8

    const-string v12, "en"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    goto :goto_2

    :cond_7
    move v12, v4

    goto :goto_4

    :cond_8
    :goto_2
    move v12, v5

    goto :goto_4

    .line 171
    :cond_9
    :goto_3
    move v12, v6

    .line 173
    :goto_4
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    goto/16 :goto_1

    .line 175
    :cond_a
    goto/16 :goto_0

    .line 176
    :cond_b
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    .line 177
    :catchall_0
    move-exception v0

    :goto_5
    nop

    .line 181
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 182
    if-eqz v0, :cond_c

    .line 183
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v0

    .line 184
    if-eqz v0, :cond_c

    .line 185
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "%d.%d.%d.%d"

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    and-int/lit16 v9, v0, 0xff

    .line 186
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v6

    shr-int/lit8 v9, v0, 0x8

    and-int/lit16 v9, v9, 0xff

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    shr-int/lit8 v9, v0, 0x10

    and-int/lit16 v9, v9, 0xff

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v4

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x3

    aput-object v0, v8, v4

    .line 185
    invoke-static {v1, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 187
    const-string v1, "0.0.0.0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v1, :cond_c

    return-object v0

    .line 190
    :catchall_1
    move-exception v0

    :cond_c
    nop

    .line 194
    :try_start_2
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 195
    if-eqz p0, :cond_12

    .line 196
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    move v4, v6

    :goto_6
    if-ge v4, v1, :cond_12

    aget-object v7, v0, v4

    .line 197
    invoke-virtual {p0, v7}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v7

    .line 198
    if-nez v7, :cond_d

    goto :goto_8

    .line 199
    :cond_d
    invoke-virtual {v7}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_e
    :goto_7
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_11

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/LinkAddress;

    .line 200
    invoke-virtual {v8}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v8

    .line 201
    instance-of v9, v8, Ljava/net/Inet4Address;

    if-eqz v9, :cond_e

    invoke-virtual {v8}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v9

    if-nez v9, :cond_e

    invoke-virtual {v8}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v9

    if-eqz v9, :cond_f

    goto :goto_7

    .line 202
    :cond_f
    invoke-virtual {v8}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    .line 203
    if-eqz v8, :cond_10

    invoke-virtual {v8, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-lez v9, :cond_10

    return-object v8

    .line 204
    :cond_10
    goto :goto_7

    .line 196
    :cond_11
    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 207
    :catchall_2
    move-exception p0

    :cond_12
    nop

    .line 209
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_13

    const-string p0, ""

    return-object p0

    .line 210
    :cond_13
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/2addr v0, v5

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ensureDefaultLan(Landroid/content/Context;)V
    .locals 8

    .line 221
    const-string v0, "host"

    const-string v1, ""

    const-string v2, "LanUi"

    :try_start_0
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->workDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 222
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 223
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "lan-mode.txt"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 225
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v5, "off"

    const-string v6, "on"

    if-nez v4, :cond_1

    .line 226
    move-object v4, v6

    goto :goto_0

    .line 228
    :cond_1
    :try_start_1
    invoke-static {v3}, Lcom/mcloudproxy/lan/LanUi;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 229
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    move-object v4, v6

    .line 231
    :cond_2
    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "127.0.0.1"

    goto :goto_1

    :cond_3
    const-string v5, "0.0.0.0"

    .line 232
    :goto_1
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    sput-boolean v6, Lcom/mcloudproxy/lan/LanUi;->lanOn:Z

    .line 233
    new-instance v6, Ljava/io/File;

    const-string v7, "config.json"

    invoke-direct {v6, p0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_5

    .line 236
    :try_start_2
    invoke-static {v6}, Lcom/mcloudproxy/lan/LanUi;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string v7, "\ufeff"

    invoke-virtual {p0, v7, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 237
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 238
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 239
    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 240
    const/4 p0, 0x2

    invoke-virtual {v7, p0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Lcom/mcloudproxy/lan/LanUi;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 241
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "config.json host -> "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 245
    :cond_4
    goto :goto_2

    .line 243
    :catchall_0
    move-exception p0

    .line 244
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "config.json \u8fc1\u79fb\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    :cond_5
    :goto_2
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {v3, v4}, Lcom/mcloudproxy/lan/LanUi;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 250
    :cond_6
    goto :goto_3

    .line 248
    :catchall_1
    move-exception p0

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9ed8\u8ba4\u5c40\u57df\u7f51\u8bbe\u7f6e\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :goto_3
    return-void
.end method

.method private static exportText([Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 657
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 658
    const-string v1, "\u4e91\u76d8AI\u4ee3\u7406 \u00b7 \u767b\u5f55\u4ee4\u724c\u5bfc\u51fa\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 659
    const-string v1, "\u5bfc\u51fa\u65f6\u95f4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    .line 660
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-string v4, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v2, v4, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 661
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 662
    const-string v1, "\u8d26\u53f7\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v3, p0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 663
    const-string v1, "\u5230\u671f\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x3

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    aget-object v3, p0, v3

    goto :goto_0

    :cond_0
    const-string v3, "\u672a\u77e5"

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 664
    const-string v1, "userId\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x2

    aget-object v3, p0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 665
    const-string v1, "Authorization: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x0

    aget-object p0, p0, v3

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 666
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static exportToken(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 3

    .line 670
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "\u5f53\u524d\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u4ee4\u724c"

    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 671
    :cond_0
    invoke-static {p1}, Lcom/mcloudproxy/lan/LanUi;->exportText([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 673
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 674
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 675
    const-string v1, "android.intent.extra.SUBJECT"

    const-string v2, "\u4e91\u76d8AI\u4ee3\u7406 \u767b\u5f55\u4ee4\u724c"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 676
    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 677
    const-string v1, "\u5bfc\u51fa\u4ee4\u724c"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 681
    goto :goto_0

    .line 678
    :catchall_0
    move-exception v0

    .line 679
    const-string v0, "\u4ee4\u724c\u5bfc\u51fa\u5185\u5bb9"

    invoke-static {p0, p1, v0}, Lcom/mcloudproxy/lan/LanUi;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 680
    const-string p1, "\u5206\u4eab\u9762\u677f\u4e0d\u53ef\u7528\uff0c\u5df2\u628a\u5bfc\u51fa\u5185\u5bb9\u590d\u5236\u5230\u526a\u8d34\u677f"

    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 682
    :goto_0
    return-void
.end method

.method private static fullLp(FI)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 501
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 503
    int-to-float p1, p1

    mul-float/2addr p1, p0

    float-to-int p0, p1

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 504
    return-object v0
.end method

.method private static http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 933
    nop

    .line 935
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 936
    :try_start_1
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 937
    const/16 p0, 0x9c4

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 938
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 939
    const-string p0, "UTF-8"

    if-eqz p2, :cond_0

    .line 940
    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 941
    const-string v0, "content-type"

    const-string v1, "application/json"

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 942
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 943
    invoke-virtual {p2, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 944
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 946
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 947
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 948
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 950
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 951
    :cond_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 952
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 956
    if-eqz p1, :cond_2

    :try_start_3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 952
    :cond_2
    :goto_1
    return-object p0

    .line 953
    :catchall_1
    move-exception p0

    move-object v0, p1

    goto :goto_2

    :catchall_2
    move-exception p0

    .line 954
    :goto_2
    :try_start_4
    const-string p0, ""
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 956
    if-eqz v0, :cond_3

    :try_start_5
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    .line 954
    :cond_3
    :goto_3
    return-object p0

    .line 956
    :catchall_4
    move-exception p0

    if-eqz v0, :cond_4

    :try_start_6
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p1

    .line 957
    :cond_4
    :goto_4
    throw p0
.end method

.method private static id(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 2

    .line 256
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static importToken(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)V
    .locals 2

    .line 686
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "\u8bf7\u5148\u7c98\u8d34\u4ee4\u724c\u6587\u672c"

    invoke-static {p0, p1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 687
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mcloudproxy/lan/LanUi$11;

    invoke-direct {v1, p1, p0, p2}, Lcom/mcloudproxy/lan/LanUi$11;-><init>(Ljava/lang/String;Landroid/app/Activity;Landroid/app/Dialog;)V

    const-string p0, "token-import"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 702
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 703
    return-void
.end method

.method private static makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 1

    .line 539
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/widget/Button;

    move-result-object p0

    return-object p0
.end method

.method private static makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/widget/Button;
    .locals 2

    .line 543
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 544
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 545
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 546
    invoke-static {p0, v0, p3}, Lcom/mcloudproxy/lan/LanUi;->styleButton(Landroid/app/Activity;Landroid/widget/Button;Z)V

    .line 547
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 549
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x40800000    # 4.0f

    mul-float/2addr p0, p2

    float-to-int p0, p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 550
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    return-object v0
.end method

.method private static maskAccount(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 651
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 652
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "****"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static readConfig(Landroid/app/Activity;)Lorg/json/JSONObject;
    .locals 3

    .line 611
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->workDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v2, "config.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/mcloudproxy/lan/LanUi;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\ufeff"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 612
    :catchall_0
    move-exception p0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 962
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v0, v0, [B

    .line 963
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 964
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result p0

    .line 965
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 966
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const-string v3, "UTF-8"

    invoke-direct {v1, v0, v2, p0, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 967
    :catchall_0
    move-exception p0

    const-string p0, ""

    return-object p0
.end method

.method private static refresh()V
    .locals 3

    .line 817
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->activity:Landroid/app/Activity;

    .line 818
    if-eqz v0, :cond_1

    sget-object v1, Lcom/mcloudproxy/lan/LanUi;->ui:Landroid/os/Handler;

    if-nez v1, :cond_0

    goto :goto_0

    .line 819
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mcloudproxy/lan/LanUi$19;

    invoke-direct {v2, v0}, Lcom/mcloudproxy/lan/LanUi$19;-><init>(Landroid/app/Activity;)V

    const-string v0, "lan-refresh"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 825
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 826
    return-void

    .line 818
    :cond_1
    :goto_0
    return-void
.end method

.method private static registerBridge(Landroid/app/Activity;)V
    .locals 2

    .line 112
    :try_start_0
    const-string v0, "webView"

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 113
    if-eqz v0, :cond_0

    new-instance v1, Lcom/mcloudproxy/lan/AppBridge;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/AppBridge;-><init>(Landroid/app/Activity;)V

    const-string p0, "mcloudApp"

    invoke-virtual {v0, v1, p0}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    :cond_0
    goto :goto_0

    .line 114
    :catchall_0
    move-exception p0

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JS \u6865\u6ce8\u518c\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LanUi"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :goto_0
    return-void
.end method

.method private static registerNsd(Landroid/content/Context;)V
    .locals 3

    .line 908
    sget-boolean v0, Lcom/mcloudproxy/lan/LanUi;->nsdRegistered:Z

    if-eqz v0, :cond_0

    return-void

    .line 910
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "servicediscovery"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/nsd/NsdManager;

    .line 911
    if-nez p0, :cond_1

    return-void

    .line 912
    :cond_1
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0}, Landroid/net/nsd/NsdServiceInfo;-><init>()V

    .line 913
    const-string v1, "mcloud-proxy-lan"

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    .line 914
    const-string v1, "_mcloud-proxy._tcp"

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdServiceInfo;->setServiceType(Ljava/lang/String;)V

    .line 915
    const/16 v1, 0x2253

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdServiceInfo;->setPort(I)V

    .line 916
    new-instance v1, Lcom/mcloudproxy/lan/LanUi$22;

    invoke-direct {v1}, Lcom/mcloudproxy/lan/LanUi$22;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2, v1}, Landroid/net/nsd/NsdManager;->registerService(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/nsd/NsdManager$RegistrationListener;)V

    .line 926
    sput-boolean v2, Lcom/mcloudproxy/lan/LanUi;->nsdRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 927
    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDNS \u6ce8\u518c\u5f02\u5e38: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LanUi"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 928
    :goto_0
    return-void
.end method

.method private static registerReceiver(Landroid/app/Activity;)V
    .locals 2

    .line 891
    sget-boolean v0, Lcom/mcloudproxy/lan/LanUi;->receiverRegistered:Z

    if-eqz v0, :cond_0

    return-void

    .line 893
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 894
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 895
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 896
    const-string v1, "android.net.wifi.supplicant.CONNECTION_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 897
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v1, Lcom/mcloudproxy/lan/LanUi$21;

    invoke-direct {v1}, Lcom/mcloudproxy/lan/LanUi$21;-><init>()V

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 903
    const/4 p0, 0x1

    sput-boolean p0, Lcom/mcloudproxy/lan/LanUi;->receiverRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 904
    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7f51\u7edc\u5e7f\u64ad\u6ce8\u518c\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LanUi"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 905
    :goto_0
    return-void
.end method

.method private static scheduleRefresh(J)V
    .locals 2

    .line 807
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ui:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    .line 808
    :cond_0
    new-instance v1, Lcom/mcloudproxy/lan/LanUi$18;

    invoke-direct {v1}, Lcom/mcloudproxy/lan/LanUi$18;-><init>()V

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 814
    return-void
.end method

.method private static setLan(Z)V
    .locals 3

    .line 876
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->activity:Landroid/app/Activity;

    .line 877
    if-eqz p0, :cond_0

    const-string v1, "\u6b63\u5728\u5f00\u653e\u5c40\u57df\u7f51\u8bbf\u95ee\u2026"

    goto :goto_0

    :cond_0
    const-string v1, "\u6b63\u5728\u6536\u56de\u4e3a\u4ec5\u672c\u673a\u2026"

    :goto_0
    invoke-static {v0, v1}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 878
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mcloudproxy/lan/LanUi$20;

    invoke-direct {v2, p0, v0}, Lcom/mcloudproxy/lan/LanUi$20;-><init>(ZLandroid/app/Activity;)V

    const-string p0, "lan-switch"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 887
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 888
    return-void
.end method

.method private static setupUnifiedScroll(Landroid/app/Activity;)V
    .locals 4

    .line 453
    :try_start_0
    const-string v0, "webView"

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/webkit/WebView;

    .line 454
    if-nez p0, :cond_0

    return-void

    .line 455
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setNestedScrollingEnabled(Z)V

    .line 456
    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 457
    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 458
    new-instance v0, Lcom/mcloudproxy/lan/ScrollBridge;

    invoke-direct {v0, p0}, Lcom/mcloudproxy/lan/ScrollBridge;-><init>(Landroid/webkit/WebView;)V

    const-string v1, "mcloudScroll"

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 460
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mcloudproxy/lan/LanUi$8;

    invoke-direct {v1, p0}, Lcom/mcloudproxy/lan/LanUi$8;-><init>(Landroid/webkit/WebView;)V

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 479
    goto :goto_0

    .line 477
    :catchall_0
    move-exception p0

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7edf\u4e00\u6eda\u52a8\u521d\u59cb\u5316\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "LanUi"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    :goto_0
    return-void
.end method

.method private static setupUrl()Ljava/lang/String;
    .locals 2

    .line 555
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mcloudproxy/lan/LanUi;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2253

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/setup"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static showQr(Landroid/app/Activity;)V
    .locals 7

    .line 577
    :try_start_0
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 578
    const-string v1, "\u7528\u5176\u4ed6\u8bbe\u5907\u626b\u7801\u6253\u5f00"

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 579
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 580
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 581
    new-instance v3, Landroid/webkit/WebView;

    invoke-direct {v3, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 582
    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    .line 583
    invoke-virtual {v4, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 584
    invoke-virtual {v4, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 585
    const-string v2, "http://127.0.0.1:8787/setup?qr=1"

    invoke-virtual {v3, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 586
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v2, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 588
    const-string v2, "\u5173\u95ed"

    new-instance v3, Lcom/mcloudproxy/lan/LanUi$10;

    invoke-direct {v3, v0}, Lcom/mcloudproxy/lan/LanUi$10;-><init>(Landroid/app/Dialog;)V

    invoke-static {p0, v2, v3}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    .line 591
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 594
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 595
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 596
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 597
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 598
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-static {v1}, Lcom/mcloudproxy/lan/LanUi;->cardBg(F)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 599
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v2, 0x43e60000    # 460.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v6, v1}, Landroid/view/Window;->setLayout(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 603
    :cond_0
    goto :goto_0

    .line 601
    :catchall_0
    move-exception v0

    .line 602
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e8c\u7ef4\u7801\u663e\u793a\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 604
    :goto_0
    return-void
.end method

.method public static showTokenManager(Landroid/app/Activity;)V
    .locals 11

    .line 719
    :try_start_0
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 720
    const-string v1, "\u767b\u5f55\u4ee4\u724c\u7ba1\u7406"

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 721
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->tokenInfo(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object v1

    .line 722
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 723
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 724
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    .line 725
    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v5, v4

    float-to-int v5, v5

    .line 726
    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 727
    invoke-static {v4}, Lcom/mcloudproxy/lan/LanUi;->cardBg(F)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 729
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 730
    const v6, -0xb0f18

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 731
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 732
    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v7, v4

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v5, v7, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 733
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u8d26\u53f7\uff1a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v3, v1, v3

    invoke-static {v3}, Lcom/mcloudproxy/lan/LanUi;->maskAccount(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "\n\u4ee4\u724c\uff1a"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v7, 0x4

    aget-object v7, v1, v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "\n\u5230\u671f\uff1a"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 734
    const/4 v7, 0x3

    aget-object v8, v1, v7

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_0

    aget-object v8, v1, v7

    goto :goto_0

    :cond_0
    const-string v8, "\u672a\u77e5"

    :goto_0
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "\nuserId\uff1a"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 735
    const/4 v8, 0x2

    aget-object v9, v1, v8

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_1

    aget-object v8, v1, v8

    goto :goto_1

    :cond_1
    const-string v8, "\u672a\u83b7\u53d6"

    :goto_1
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "\n\n\u5bfc\u51fa\u5185\u5bb9\u542b\u5b8c\u6574\u4ee4\u724c\uff0c\u8bf7\u59a5\u5584\u4fdd\u7ba1\u3002"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 733
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 737
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v3, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 740
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 741
    const-string v5, "\u7c98\u8d34 Basic \u4ee4\u724c\u6216\u767b\u5f55\u54cd\u5e94 JSON \u540e\u70b9\u300c\u5bfc\u5165\u300d"

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 742
    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setTextColor(I)V

    .line 743
    const v5, -0x95979b

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 744
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 745
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 746
    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setMinLines(I)V

    .line 747
    const/16 v6, 0x30

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setGravity(I)V

    .line 748
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 749
    const v7, -0xe5e4db

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 750
    mul-float/2addr v5, v4

    invoke-virtual {v6, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 751
    float-to-int v5, v4

    const v7, 0x29ffffff

    invoke-virtual {v6, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 752
    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 753
    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v5, v4

    float-to-int v5, v5

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v4

    float-to-int v6, v6

    invoke-virtual {v3, v5, v6, v5, v6}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 754
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 757
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 758
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 759
    const-string v7, "\u67e5\u770b\u5b8c\u6574\u4ee4\u724c"

    new-instance v10, Lcom/mcloudproxy/lan/LanUi$12;

    invoke-direct {v10, v3, v1}, Lcom/mcloudproxy/lan/LanUi$12;-><init>(Landroid/widget/EditText;[Ljava/lang/String;)V

    invoke-static {p0, v7, v10}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 762
    const-string v7, "\u590d\u5236\u4ee4\u724c"

    new-instance v10, Lcom/mcloudproxy/lan/LanUi$13;

    invoke-direct {v10, p0, v1}, Lcom/mcloudproxy/lan/LanUi$13;-><init>(Landroid/app/Activity;[Ljava/lang/String;)V

    invoke-static {p0, v7, v10}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 765
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 768
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 769
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 770
    const-string v6, "\u5bfc\u51fa"

    new-instance v7, Lcom/mcloudproxy/lan/LanUi$14;

    invoke-direct {v7, p0, v1}, Lcom/mcloudproxy/lan/LanUi$14;-><init>(Landroid/app/Activity;[Ljava/lang/String;)V

    invoke-static {p0, v6, v7}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 773
    const-string v1, "\u5bfc\u5165"

    new-instance v6, Lcom/mcloudproxy/lan/LanUi$15;

    invoke-direct {v6, p0, v3, v0}, Lcom/mcloudproxy/lan/LanUi$15;-><init>(Landroid/app/Activity;Landroid/widget/EditText;Landroid/app/Dialog;)V

    invoke-static {p0, v1, v6}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 776
    const-string v1, "\u6e05\u9664"

    new-instance v3, Lcom/mcloudproxy/lan/LanUi$16;

    invoke-direct {v3, p0, v0}, Lcom/mcloudproxy/lan/LanUi$16;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    invoke-static {p0, v1, v3}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 779
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 782
    const-string v1, "\u5173\u95ed"

    new-instance v3, Lcom/mcloudproxy/lan/LanUi$17;

    invoke-direct {v3, v0}, Lcom/mcloudproxy/lan/LanUi$17;-><init>(Landroid/app/Dialog;)V

    invoke-static {p0, v1, v3}, Lcom/mcloudproxy/lan/LanUi;->makeButton(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    .line 785
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 787
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 789
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 790
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 792
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 793
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 794
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 795
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v4}, Lcom/mcloudproxy/lan/LanUi;->cardBg(F)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 796
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v9, v9}, Landroid/view/Window;->setLayout(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 801
    :cond_2
    goto :goto_2

    .line 799
    :catchall_0
    move-exception v0

    .line 800
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u5f00\u4ee4\u724c\u7ba1\u7406\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 802
    :goto_2
    return-void
.end method

.method private static softBg(FI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 493
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 494
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 495
    const/high16 p1, 0x41400000    # 12.0f

    mul-float/2addr p1, p0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 496
    float-to-int p0, p0

    const p1, 0x14ffffff

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 497
    return-object v0
.end method

.method private static styleButton(Landroid/app/Activity;Landroid/widget/Button;Z)V
    .locals 4

    .line 519
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 520
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 521
    if-eqz p2, :cond_0

    .line 522
    const v1, -0x824b01

    const v2, -0x5a0d2d

    const v3, -0x485b01

    filled-new-array {v3, v1, v2}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 523
    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    goto :goto_0

    .line 525
    :cond_0
    const v1, -0xe5e4db

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 526
    float-to-int v1, p0

    const v2, 0x29ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 528
    :goto_0
    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, p0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 529
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 530
    if-eqz p2, :cond_1

    const v0, -0xf4f3ee

    goto :goto_1

    :cond_1
    const v0, -0xb0f18

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 531
    const/high16 v0, 0x41380000    # 11.5f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 532
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 533
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 534
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, p0

    float-to-int v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, p0

    float-to-int v1, v1

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 535
    if-eqz p2, :cond_2

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p0, p2

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setElevation(F)V

    .line 536
    :cond_2
    return-void
.end method

.method private static styleNativeHeader(Landroid/app/Activity;Landroid/view/ViewGroup;F)V
    .locals 7

    .line 398
    const v0, -0xf8f7f3

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 399
    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, p2

    float-to-int v0, v0

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, p2

    float-to-int v1, v1

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, p2

    float-to-int v2, v2

    invoke-virtual {p1, v0, v1, v0, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 401
    const-string v0, "tvStatus"

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 402
    if-eqz v0, :cond_0

    .line 403
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 404
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 405
    const v1, -0x435c28f6    # -0.02f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 407
    :cond_0
    const-string v0, "tvDetail"

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 408
    if-eqz v0, :cond_1

    .line 409
    const v1, -0x575a60

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 410
    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 411
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 412
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, p2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 414
    :cond_1
    const-string v0, "progress"

    invoke-static {p0, v0}, Lcom/mcloudproxy/lan/LanUi;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 415
    instance-of v1, v0, Landroid/widget/ProgressBar;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_2

    .line 417
    :try_start_1
    check-cast v0, Landroid/widget/ProgressBar;

    .line 418
    const v1, -0x485b01

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 419
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 422
    :cond_2
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    :try_start_2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_9

    .line 423
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 424
    instance-of v3, v2, Landroid/widget/HorizontalScrollView;

    if-nez v3, :cond_3

    goto :goto_5

    .line 425
    :cond_3
    check-cast v2, Landroid/widget/HorizontalScrollView;

    .line 426
    invoke-virtual {v2, v0}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 427
    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getChildCount()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_5

    .line 428
    :cond_4
    invoke-virtual {v2, v0}, Landroid/widget/HorizontalScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 429
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_5

    goto :goto_5

    .line 430
    :cond_5
    check-cast v2, Landroid/view/ViewGroup;

    .line 431
    move v3, v0

    :goto_2
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_8

    .line 432
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 433
    instance-of v5, v4, Landroid/widget/Button;

    if-nez v5, :cond_6

    goto :goto_4

    .line 434
    :cond_6
    check-cast v4, Landroid/widget/Button;

    .line 435
    invoke-static {p0, v4, v0}, Lcom/mcloudproxy/lan/LanUi;->styleButton(Landroid/app/Activity;Landroid/widget/Button;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 436
    const/4 v5, 0x0

    :try_start_3
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v5

    .line 437
    :goto_3
    const/4 v5, 0x0

    :try_start_4
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setElevation(F)V

    .line 438
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_7

    .line 439
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 440
    const/high16 v6, 0x40c00000    # 6.0f

    mul-float/2addr v6, p2

    float-to-int v6, v6

    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 441
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 431
    :cond_7
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 422
    :cond_8
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 447
    :cond_9
    goto :goto_6

    .line 445
    :catchall_2
    move-exception p0

    .line 446
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u539f\u751f\u5934\u90e8\u6837\u5f0f\u5931\u8d25: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "LanUi"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    :goto_6
    return-void
.end method

.method private static styleSwitch(Landroid/widget/Switch;)V
    .locals 4

    .line 509
    const/4 v0, 0x2

    :try_start_0
    new-array v0, v0, [[I

    const v1, 0x10100a0

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, -0x10100a0

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 512
    new-instance v1, Landroid/content/res/ColorStateList;

    const v2, -0x485b01

    const v3, -0x717569

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v1, v0, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p0, v1}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 513
    new-instance v1, Landroid/content/res/ColorStateList;

    const v2, 0x55b7a4ff

    const v3, 0x33252632

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v1, v0, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p0, v1}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 514
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 515
    return-void
.end method

.method private static tintWarn(I)V
    .locals 1

    .line 870
    :try_start_0
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_0

    .line 871
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->tvWarn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 872
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 873
    return-void
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 569
    sget-object v0, Lcom/mcloudproxy/lan/LanUi;->ui:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    .line 570
    :cond_0
    new-instance v1, Lcom/mcloudproxy/lan/LanUi$9;

    invoke-direct {v1, p0, p1}, Lcom/mcloudproxy/lan/LanUi$9;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 573
    return-void
.end method

.method private static tokenInfo(Landroid/app/Activity;)[Ljava/lang/String;
    .locals 12

    .line 617
    const-string v0, ":"

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->readConfig(Landroid/app/Activity;)Lorg/json/JSONObject;

    move-result-object p0

    .line 618
    const-string v1, "authorization"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 619
    const-string v3, "account"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 620
    const-string v4, "userId"

    invoke-virtual {p0, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 621
    nop

    .line 622
    nop

    .line 623
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_6

    .line 624
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x1c

    const/4 v6, 0x0

    if-le v4, v5, :cond_0

    .line 625
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0x12

    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u2026"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x8

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 626
    :cond_0
    const-string v4, "\u5df2\u8bbe\u7f6e\uff08\u70b9\u300c\u67e5\u770b\u5b8c\u6574\u4ee4\u724c\u300d\uff09"

    :goto_0
    nop

    .line 628
    :try_start_0
    const-string v5, "(?i)^Basic\\s+"

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 629
    new-instance v7, Ljava/lang/String;

    invoke-static {v5, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    const-string v8, "UTF-8"

    invoke-direct {v7, v5, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 630
    invoke-virtual {v7, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 631
    array-length v7, v5

    const/4 v8, 0x3

    if-lt v7, v8, :cond_5

    .line 632
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1

    const/4 v7, 0x1

    aget-object v3, v5, v7

    .line 633
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 634
    const/4 v8, 0x2

    move v9, v8

    :goto_1
    array-length v10, v5

    if-ge v9, v10, :cond_3

    .line 635
    if-le v9, v8, :cond_2

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    :cond_2
    aget-object v10, v5, v9

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 634
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 638
    :cond_3
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "\\|"

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v5, v0

    :goto_2
    if-ge v6, v5, :cond_5

    aget-object v7, v0, v6

    .line 639
    const-string v8, "\\d{13}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 640
    new-instance v8, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy-MM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    .line 641
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-direct {v9, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v8, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 638
    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 645
    :catchall_0
    move-exception v0

    :cond_5
    goto :goto_3

    .line 623
    :cond_6
    const-string v4, "\u672a\u8bbe\u7f6e"

    .line 647
    :goto_3
    filled-new-array {v1, v3, p0, v2, v4}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static workDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 216
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "mc-loud-proxy"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 972
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 973
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 974
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 975
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 976
    return-void
.end method
