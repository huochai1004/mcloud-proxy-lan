# -*- coding: utf-8 -*-
"""LanUi：美化原生头部控件 + 建立统一滚动（WebView 高度桥接）。"""
F = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work/java2/com/mcloudproxy/lan/LanUi.java"
s = open(F, encoding="utf-8").read()

def rep(old, new, tag):
    global s
    assert s.count(old) == 1, "未唯一匹配: %s (%d)" % (tag, s.count(old))
    s = s.replace(old, new, 1)
    print("OK:", tag)

rep("import android.widget.EditText;\nimport android.widget.LinearLayout;",
    "import android.widget.EditText;\nimport android.widget.HorizontalScrollView;\nimport android.widget.LinearLayout;",
    "import HorizontalScrollView")

rep('''        ensureDefaultLan(a);
        buildUi(a);
        registerReceiver(a);''',
    '''        ensureDefaultLan(a);
        buildUi(a);
        setupUnifiedScroll(a);
        registerReceiver(a);''',
    "attach 调用 setupUnifiedScroll")

# buildUi 里拿到 parent 后立刻美化原生头部
rep('''            final ViewGroup parent = (ViewGroup) status.getParent();
            float dp = a.getResources().getDisplayMetrics().density;

            box = new LinearLayout(a);''',
    '''            final ViewGroup parent = (ViewGroup) status.getParent();
            float dp = a.getResources().getDisplayMetrics().density;
            styleNativeHeader(a, parent, dp);

            box = new LinearLayout(a);''',
    "buildUi 调用 styleNativeHeader")

# 在「Lucian 视觉辅助」区前插入两个新方法
anchor = "    // ---------------- Lucian 视觉辅助 ----------------\n"
assert s.count(anchor) == 1
new_methods = '''    // ---------------- 原生头部样式 + 统一滚动 ----------------

    /** 把 layout 里原有的状态文字、进度条、白色方块按钮统一成 Lucian 视觉。 */
    private static void styleNativeHeader(Activity a, ViewGroup header, float dp) {
        try {
            // 头部与设置页共用 --ux-page 背景，只让注入的卡片浮起，消除分层割裂感
            header.setBackgroundColor(C_PAGE);
            header.setPadding((int) (16 * dp), (int) (14 * dp), (int) (16 * dp), (int) (8 * dp));

            TextView st = (TextView) a.findViewById(id(a, "tvStatus"));
            if (st != null) {
                st.setTextSize(17);
                st.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
                st.setLetterSpacing(-0.02f);
            }
            TextView dt = (TextView) a.findViewById(id(a, "tvDetail"));
            if (dt != null) {
                dt.setTextColor(C_INK2);
                dt.setTextSize(11.5f);
                dt.setTypeface(Typeface.MONOSPACE);
                dt.setLineSpacing(2 * dp, 1f);
            }
            View pg = a.findViewById(id(a, "progress"));
            if (pg instanceof android.widget.ProgressBar) {
                try {
                    ((android.widget.ProgressBar) pg)
                            .setIndeterminateTintList(ColorStateList.valueOf(C_ACCENT));
                } catch (Throwable ignored) {}
            }

            for (int i = 0; i < header.getChildCount(); i++) {
                View v = header.getChildAt(i);
                if (!(v instanceof HorizontalScrollView)) continue;
                HorizontalScrollView hs = (HorizontalScrollView) v;
                hs.setHorizontalScrollBarEnabled(false);
                if (hs.getChildCount() == 0) continue;
                View first = hs.getChildAt(0);
                if (!(first instanceof ViewGroup)) continue;
                ViewGroup row = (ViewGroup) first;
                for (int j = 0; j < row.getChildCount(); j++) {
                    View c = row.getChildAt(j);
                    if (!(c instanceof Button)) continue;
                    Button b = (Button) c;
                    styleButton(a, b, false);
                    try { b.setStateListAnimator(null); } catch (Throwable ignored) {}
                    b.setElevation(0);
                    if (b.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) b.getLayoutParams();
                        mlp.rightMargin = (int) (6 * dp);
                        b.setLayoutParams(mlp);
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "原生头部样式失败: " + t);
        }
    }

    /** 主 WebView 不再自己滚：高度跟随页面内容，由外层 ScrollView 统一滚动。 */
    private static void setupUnifiedScroll(final Activity a) {
        try {
            final WebView wv = (WebView) a.findViewById(id(a, "webView"));
            if (wv == null) return;
            wv.setNestedScrollingEnabled(false);
            wv.setVerticalScrollBarEnabled(false);
            wv.setHorizontalScrollBarEnabled(false);
            wv.addJavascriptInterface(new ScrollBridge(wv), "mcloudScroll");
            // 兜底：页面内 JS 未上报时，Java 主动读内容高度
            ui.postDelayed(new Runnable() {
                public void run() {
                    try {
                        wv.evaluateJavascript("document.documentElement.scrollHeight",
                                new android.webkit.ValueCallback<String>() {
                                    public void onReceiveValue(String value) {
                                        try {
                                            int h = Integer.parseInt(
                                                    (value == null ? "" : value).replaceAll("[^0-9]", ""));
                                            ScrollBridge.apply(wv, h);
                                        } catch (Throwable ignored) {}
                                    }
                                });
                    } catch (Throwable ignored) {}
                    if (ui != null) ui.postDelayed(this, 1500);
                }
            }, 800);
        } catch (Throwable t) {
            Log.w(TAG, "统一滚动初始化失败: " + t);
        }
    }

'''
s = s.replace(anchor, new_methods + anchor, 1)
print("OK: 插入 styleNativeHeader / setupUnifiedScroll")

open(F, "w", encoding="utf-8").write(s)
