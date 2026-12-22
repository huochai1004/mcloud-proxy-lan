#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""MainActivity 改为单一 WebView：换 WebViewClient、去掉原生按钮绑定与状态文字、启动即加载本地整合页。"""
import io, os, re

W = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work"
P = os.path.join(W, "full/smali_classes2/com/mcloudproxy/lan/MainActivity.smali")
s = io.open(P, encoding="utf-8").read()
orig = s

# 1) WebViewClient 换成能本地拦截 /setup 的 AppWebViewClient
old = """    new-instance v2, Lcom/mcloudproxy/lan/MainActivity$1;

    invoke-direct {v2, p0}, Lcom/mcloudproxy/lan/MainActivity$1;-><init>(Lcom/mcloudproxy/lan/MainActivity;)V"""
new = """    new-instance v2, Lcom/mcloudproxy/lan/AppWebViewClient;

    invoke-direct {v2}, Lcom/mcloudproxy/lan/AppWebViewClient;-><init>()V"""
assert old in s, "WebViewClient 锚点未找到"
s = s.replace(old, new, 1)

# 2) setStatus：原生状态文字已并入整合页，这里置空避免 findViewById 为 null 时崩溃
pat = re.compile(r"\.method private setStatus\(Ljava/lang/String;Ljava/lang/String;Z\)V.*?\.end method", re.S)
assert pat.search(s), "setStatus 方法未找到"
s = pat.sub(""".method private setStatus(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    return-void
.end method""", s, count=1)

# 3) onCreate：去掉 setupButtons()，并在 LanUi.attach 后立刻加载整合页（走本地拦截，打开即显示）
old = """    .line 69
    invoke-direct {p0}, Lcom/mcloudproxy/lan/MainActivity;->setupButtons()V

    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->attach(Landroid/app/Activity;)V"""
new = """    .line 69
    invoke-static {p0}, Lcom/mcloudproxy/lan/LanUi;->attach(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "http://127.0.0.1:8787/setup"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webLoaded:Z"""
assert old in s, "onCreate 锚点未找到"
s = s.replace(old, new, 1)

assert s != orig
io.open(P, "w", encoding="utf-8").write(s)
print("MainActivity.smali 已更新")
for k in ["AppWebViewClient", "MainActivity$1", "setupButtons()V", "http://127.0.0.1:8787/setup", "webLoaded:Z"]:
    print(" ", k, "->", s.count(k))
