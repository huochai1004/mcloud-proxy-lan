package com.mcloudproxy.lan;

import android.app.Activity;
import android.content.Intent;
import android.util.Log;
import android.webkit.JavascriptInterface;

import java.lang.reflect.Method;

/**
 * 整合页（单个 WebView）与原生能力的唯一通道。
 * 页面里的按钮调用 mcloudApp.action("xxx")，这里分发到 MainActivity 的原有方法或 LanUi 的弹窗。
 */
public final class AppBridge {
    private static final String TAG = "AppBridge";
    private final Activity a;

    public AppBridge(Activity act) { a = act; }

    @JavascriptInterface
    public void action(final String what) {
        try {
            a.runOnUiThread(new Runnable() {
                public void run() { dispatch(what); }
            });
        } catch (Throwable t) {
            Log.w(TAG, "action 调度失败: " + t);
        }
    }

    private void dispatch(String what) {
        if (what == null) return;
        try {
            if ("login".equals(what)) {
                a.startActivity(new Intent(a, TokenLogin.class));
                return;
            }
            if ("token".equals(what)) { LanUi.showTokenManager(a); return; }
            if ("qr".equals(what)) { LanUi.showQr(a); return; }

            String m = null;
            if ("paste".equals(what)) m = "pasteTokenFromClipboard";
            else if ("restart".equals(what)) m = "restartProxy";
            else if ("stop".equals(what)) m = "stopProxyConfirm";
            else if ("logs".equals(what)) m = "showLogs";
            else if ("battery".equals(what)) m = "requestIgnoreBattery";
            else if ("help".equals(what)) m = "showHelp";
            if (m == null) return;

            Method method = a.getClass().getDeclaredMethod(m);
            method.setAccessible(true);
            method.invoke(a);
        } catch (Throwable t) {
            Log.w(TAG, "action " + what + " 失败: " + t);
            LanUi.toast(a, "操作失败：" + t.getMessage());
        }
    }
}
