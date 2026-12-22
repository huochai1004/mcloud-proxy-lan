"""让 App 内 WebView 默认展示内置落地页 /，而不是 /setup。

两处改动：
  1) setupWebView() 末尾立即 loadUrl(BASE + "/")，启动即见页面；
     若此刻 Node 服务尚未就绪，/health 轮询成功后的第 2 处会重新加载。
  2) /health 轮询成功、webLoaded=false 时的 loadUrl("/setup") 改为 "/"，
     保证服务起来后停留在新页面。
「设置页」按钮与粘贴令牌流程仍加载 /setup，功能不受影响。
"""
F = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work/full/smali_classes2/com/mcloudproxy/lan/MainActivity.smali"
s = open(F, encoding="utf-8").read()
orig = s

# --- 1) 首次轮询成功处的 loadUrl ---
old1 = '''    .line 167
    iget-object v0, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "http://127.0.0.1:8787/setup"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V'''
new1 = old1.replace('"http://127.0.0.1:8787/setup"', '"http://127.0.0.1:8787/"')
assert s.count(old1) == 1, "首个 loadUrl 定位失败: %d" % s.count(old1)
s = s.replace(old1, new1, 1)

# --- 2) setupWebView() 末尾追加首次加载 ---
old2 = '''    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V'''
new2 = old2 + '''

    .line 86
    iget-object v1, p0, Lcom/mcloudproxy/lan/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v2, "http://127.0.0.1:8787/"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V'''
assert s.count(old2) == 1, "setupWebView 定位失败: %d" % s.count(old2)
s = s.replace(old2, new2, 1)

assert s != orig
open(F, "w", encoding="utf-8").write(s)
print("patched. 剩余 /setup 加载点:", s.count('const-string v1, "http://127.0.0.1:8787/setup"'),
      "+", s.count('const-string v5, "http://127.0.0.1:8787/setup"'))
print("根路径加载点:", s.count('"http://127.0.0.1:8787/"'))
