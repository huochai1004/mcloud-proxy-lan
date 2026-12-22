package com.mcloudproxy.lan;

import android.util.Log;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import java.io.InputStream;

/**
 * 整合页本地化：主文档 /setup 直接由 assets/app.html 提供。
 * 这样打开 App 立即显示完整界面，不必等 8787 服务启动后再发一次网络请求，
 * 页面 URL 仍是 http://127.0.0.1:8787/setup，内部 fetch /health、/lan-info 等同源可用。
 */
public final class AppWebViewClient extends WebViewClient {
    private static final String DOC = "http://127.0.0.1:8787/setup";

    @Override
    public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest req) {
        try {
            if (req != null && req.isForMainFrame()
                    && "GET".equalsIgnoreCase(req.getMethod())
                    && DOC.equals(req.getUrl().toString())) {
                InputStream in = v.getContext().getAssets().open("app.html");
                return new WebResourceResponse("text/html", "UTF-8", in);
            }
        } catch (Throwable t) {
            Log.w("MainActivity", "本地页面拦截失败: " + t);
        }
        return super.shouldInterceptRequest(v, req);
    }

    @Override
    public void onReceivedError(WebView v, WebResourceRequest req, WebResourceError err) {
        Log.w("MainActivity", "webview error: " + (err != null ? err.getDescription() : "?"));
    }
}
