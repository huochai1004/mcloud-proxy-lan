package com.mcloudproxy.lan;

import android.view.ViewGroup;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;

/**
 * 让主 WebView 的高度等于页面内容高度。
 * 这样外层 ScrollView 成为唯一滚动容器：上方原生头部与下方设置页一起滚，不再各自为政。
 * 页面内的 ResizeObserver 通过 mcloudScroll.resize(cssPx) 主动上报，
 * Java 侧另有 evaluateJavascript 兜底，二者都调用 apply()。
 */
public final class ScrollBridge {
    private final WebView wv;

    public ScrollBridge(WebView w) { wv = w; }

    @JavascriptInterface
    public void resize(int cssPx) { apply(wv, cssPx); }

    /** cssPx 是 CSS 像素；viewport 为 width=device-width,initial-scale=1 时 1 CSS px = 1 dp。 */
    public static void apply(final WebView w, final int cssPx) {
        if (w == null || cssPx < 200) return;
        w.post(new Runnable() {
            public void run() {
                try {
                    int px = (int) (cssPx * w.getResources().getDisplayMetrics().density + 0.5f);
                    ViewGroup.LayoutParams lp = w.getLayoutParams();
                    if (lp == null || Math.abs(lp.height - px) <= 3) return;
                    lp.height = px;
                    w.setLayoutParams(lp);
                } catch (Throwable ignored) {}
            }
        });
    }
}
