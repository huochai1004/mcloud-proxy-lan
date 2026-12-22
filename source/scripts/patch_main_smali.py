# -*- coding: utf-8 -*-
"""状态文字颜色统一到 Lucian 调色板；关掉 WebView 的 overview/wideViewport 以保证 CSS 像素换算稳定。"""
F = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work/full/smali_classes2/com/mcloudproxy/lan/MainActivity.smali"
s = open(F, encoding="utf-8").read()

def rep(old, new, tag):
    global s
    assert s.count(old) == 1, "未唯一匹配: %s (%d)" % (tag, s.count(old))
    s = s.replace(old, new, 1)
    print("OK:", tag)

# setStatus 会每次重设 tvStatus 文字色，所以改常量而不是改 TextView 初值
for a, b, tag in [('"#2E7D32"', '"#7EE8C0"', "运行中 → --ux-mint"),
                  ('"#C62828"', '"#FF7D8C"', "启动失败 → --ux-danger"),
                  ('"#EF6C00"', '"#FFB26B"', "其它 → --ux-warn")]:
    rep('    const-string v0, ' + a, '    const-string v0, ' + b, tag)

# overview/wideViewport 会让 WebView 缩放页面，破坏 cssPx * density 的高度换算
rep('''    .line 82
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 83
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V''',
    '''    .line 82
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 83
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V''',
    "关闭 overview / wideViewport")

open(F, "w", encoding="utf-8").write(s)
