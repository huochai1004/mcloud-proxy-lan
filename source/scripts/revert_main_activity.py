"""撤销上一版对 App 内主 WebView 默认页的改动：下面仍是原来的 /setup 设置页。"""
F = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work/full/smali_classes2/com/mcloudproxy/lan/MainActivity.smali"
s = open(F, encoding="utf-8").read()

old1 = '''    .line 167
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "http://127.0.0.1:8787/"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V'''
new1 = old1.replace('"http://127.0.0.1:8787/"', '"http://127.0.0.1:8787/setup"')
assert s.count(old1) == 1, "首个 loadUrl 定位失败"
s = s.replace(old1, new1, 1)

old2 = '''    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 86
    iget-object v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v2, "http://127.0.0.1:8787/"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V'''
new2 = '''    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V'''
assert s.count(old2) == 1, "setupWebView 追加段定位失败"
s = s.replace(old2, new2, 1)

open(F, "w", encoding="utf-8").write(s)
print("已恢复：/health 成功后加载 /setup，setupWebView 不再预加载")
print("剩余 / 根路径常量:", s.count('"http://127.0.0.1:8787/"'))
