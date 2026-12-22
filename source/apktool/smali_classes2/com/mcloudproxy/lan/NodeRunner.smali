.class public final Lcom/mcloudproxy/lan/NodeRunner;
.super Ljava/lang/Object;
.source "NodeRunner.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NodeRunner"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const-string v0, "node"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 23
    const-string v0, "native-lib"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 24
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "assetPath"    # Ljava/lang/String;
    .param p2, "target"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 73
    .local v0, "in":Ljava/io/InputStream;
    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 74
    .local v1, "out":Ljava/io/OutputStream;
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 76
    .local v3, "buf":[B
    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    if-lez v4, :cond_0

    invoke-virtual {v1, v3, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 78
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 79
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 80
    return-void
.end method

# JNI 桥接：libnative-lib.so 导出的符号固定为
# Java_com_mcloudproxy_NodeRunner_nativeNodeVersion / _nativeStartNode，
# 改包名后 ART 会在新包下找不到实现，故委托给旧包名的桥接类。
.method public static nativeNodeVersion()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/mcloudproxy/NodeRunner;->nativeNodeVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static nativeStartNode([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    invoke-static {p0, p1, p2}, Lcom/mcloudproxy/NodeRunner;->nativeStartNode([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static prepareWorkDir(Landroid/content/Context;)Ljava/io/File;
    .locals 12
    .param p0, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mc-loud-proxy"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 33
    .local v0, "base":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 34
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u521b\u5efa\u5de5\u4f5c\u76ee\u5f55: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 36
    :cond_1
    :goto_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "server.mjs"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "setup.html"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v4, "package.json"

    aput-object v4, v1, v2

    .line 37
    .local v1, "files":[Ljava/lang/String;
    array-length v2, v1

    move v4, v3

    :goto_1
    const-string v5, "node/"

    if-ge v4, v2, :cond_3

    aget-object v6, v1, v4

    .line 38
    .local v6, "name":Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 39
    .local v7, "target":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_2

    .line 40
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v7}, Lcom/mcloudproxy/lan/NodeRunner;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 37
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "target":Ljava/io/File;
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 43
    :cond_3
    new-instance v2, Ljava/io/File;

    const-string v4, "config.json"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 44
    .local v2, "cfg":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "node/config.example.json"

    invoke-static {p0, v4, v2}, Lcom/mcloudproxy/lan/NodeRunner;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 46
    :cond_4
    new-instance v4, Ljava/io/File;

    const-string v6, ".bundle-version"

    invoke-direct {v4, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 47
    .local v4, "versionStamp":Ljava/io/File;
    invoke-static {p0}, Lcom/mcloudproxy/lan/NodeRunner;->readAssetVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 48
    .local v6, "assetsVersion":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-static {v4}, Lcom/mcloudproxy/lan/NodeRunner;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    :cond_5
    const-string v7, ""

    .line 49
    .local v7, "installedVersion":Ljava/lang/String;
    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    .line 50
    array-length v8, v1

    :goto_4
    if-ge v3, v8, :cond_6

    aget-object v9, v1, v3

    .local v9, "name":Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v10, v11}, Lcom/mcloudproxy/lan/NodeRunner;->copyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .end local v9    # "name":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 51
    :cond_6
    invoke-static {v4, v6}, Lcom/mcloudproxy/lan/NodeRunner;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    :cond_7
    return-object v0
.end method

.method private static readAssetVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 6
    .param p0, "ctx"    # Landroid/content/Context;

    .line 57
    const/4 v0, 0x0

    .line 59
    .local v0, "in":Ljava/io/InputStream;
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "node/version.txt"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    move-object v0, v1

    .line 60
    const/16 v1, 0x100

    new-array v1, v1, [B

    .line 61
    .local v1, "buf":[B
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    .line 62
    .local v2, "n":I
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-direct {v3, v1, v4, v5}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 62
    :cond_0
    :goto_0
    return-object v3

    .line 67
    .end local v1    # "buf":[B
    .end local v2    # "n":I
    :catchall_0
    move-exception v1

    goto :goto_2

    .line 63
    :catch_1
    move-exception v1

    .line 64
    .local v1, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v2, "NodeRunner"

    const-string v3, "\u8bfb\u53d6 version.txt \u5931\u8d25\uff0c\u4f7f\u7528\u9ed8\u8ba4"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    const-string v2, "unknown"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 67
    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_2
    move-exception v3

    .line 65
    :cond_1
    :goto_1
    return-object v2

    .line 67
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_3

    :catch_3
    move-exception v2

    .line 68
    :cond_2
    :goto_3
    throw v1
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .param p0, "f"    # Ljava/io/File;

    .line 84
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v0, v0, [B

    .line 85
    .local v0, "b":[B
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 86
    .local v1, "fis":Ljava/io/FileInputStream;
    invoke-virtual {v1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    .line 87
    .local v2, "n":I
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 88
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-direct {v3, v0, v4, v5}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 89
    .end local v0    # "b":[B
    .end local v1    # "fis":Ljava/io/FileInputStream;
    .end local v2    # "n":I
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .param p0, "f"    # Ljava/io/File;
    .param p1, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 94
    .local v0, "out":Ljava/io/FileOutputStream;
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 95
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 96
    return-void
.end method
