#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""把 LanUi 从「注入原生 UI」改为「只注册后台能力 + JS 桥」。"""
import io, os, re

W = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work"
P = os.path.join(W, "java2/com/mcloudproxy/lan/LanUi.java")
s = io.open(P, encoding="utf-8").read()
orig = s

# 1) attach：不再注入上方原生卡片 / 改原生头部 / 改 WebView 高度；改为注册 JS 桥
old = """        ensureDefaultLan(a);
        buildUi(a);
        setupUnifiedScroll(a);
        registerReceiver(a);"""
new = """        ensureDefaultLan(a);
        registerBridge(a);
        registerReceiver(a);"""
assert old in s, "attach 锚点未找到"
s = s.replace(old, new, 1)

# 2) 新增 registerBridge 方法（放在 attach 之后、detail 之前）
anchor = """    /** MainActivity 状态栏文本（每次 /health 轮询刷新，切换 Wi-Fi 后能看到新 IP）。 */"""
bridge = """    /** 整合页是单个 WebView：注册 mcloudApp 桥，页面按钮由此调用原生能力。 */
    private static void registerBridge(final Activity a) {
        try {
            android.webkit.WebView wv = (android.webkit.WebView) a.findViewById(id(a, "webView"));
            if (wv != null) wv.addJavascriptInterface(new AppBridge(a), "mcloudApp");
        } catch (Throwable t) {
            Log.w(TAG, "JS 桥注册失败: " + t);
        }
    }

"""
assert anchor in s, "detail 注释锚点未找到"
s = s.replace(anchor, bridge + anchor, 1)

# 3) 对外暴露：弹窗、toast
s = s.replace("private static void showQr(Activity a)", "public static void showQr(Activity a)", 1)
s = s.replace("private static void showTokenManager(final Activity a)", "public static void showTokenManager(final Activity a)", 1)
s = s.replace("private static void toast(final Context c, final String s)", "public static void toast(final Context c, final String s)", 1)

# 4) 注释同步
s = s.replace("MainActivity.onCreate 里注入：构建界面、默认开启局域网、注册刷新与 mDNS。",
              "MainActivity.onCreate 里注入：默认开启局域网、注册 JS 桥与刷新、mDNS。", 1)

assert s != orig
io.open(P, "w", encoding="utf-8").write(s)
print("LanUi.java 已更新")
for k in ["registerBridge(a)", "new AppBridge(a)", "public static void showQr", "public static void showTokenManager", "public static void toast", "buildUi(a)", "setupUnifiedScroll(a)"]:
    print(" ", k, "->", s.count(k))
