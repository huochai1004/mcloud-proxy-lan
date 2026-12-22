package com.mcloudproxy.lan;

import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.webkit.CookieManager;
import android.webkit.JavascriptInterface;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * 内置取令牌登录页：整合上游 mc-loud-proxy 的 tools/token-catcher。
 * 加载网页版登录页，注入钩子截获登录响应里的 token / Authorization，
 * POST 到本机 127.0.0.1:8787/setup，服务端自动写 config.json 并热更新，无需重启。
 */
public class TokenLogin extends Activity {

    private static final String HOME = "https://yun.139.com/w/#/";
    private static final String PUSH = "http://127.0.0.1:8787/setup";
    private WebView wv;
    private boolean done = false;

    private static final String JS =
        "javascript:(function(){"
      + "if(window.__mcHook)return;window.__mcHook=1;"
      + "var seen={};"
      + "function send(o){try{var s=JSON.stringify(o);if(seen[s])return;seen[s]=1;MB.post(s);}catch(e){}}"
      + "function isTok(v){return typeof v==='string'&&v.length>16&&(v.indexOf('|')>0||/^Basic\\s/.test(v));}"
      + "function phone(){try{var i=document.querySelectorAll('input');for(var j=0;j<i.length;j++){var v=i[j].value||'';if(/^1[3-9]\\d{9}$/.test(v)){try{localStorage.setItem('__mcPhone',v);}catch(e){}return v;}}}catch(e){}"
      +   "try{var s=localStorage.getItem('__mcPhone');if(s)return s;var t=localStorage.getItem('simplifyAccount');if(t&&/^1[3-9]\\d{9}$/.test(t))return t;}catch(e){}return '';}"
      + "function scan(o,d){if(!o||typeof o!=='object'||d>3)return;"
      +   "try{if(isTok(o.token))send({token:o.token,account:phone(),userDomainId:o.userDomainId||''});"
      +   "else if(isTok(o.authToken))send({token:o.authToken,account:phone(),userDomainId:o.userDomainId||''});}catch(e){}"
      +   "for(var k in o){try{if(o[k]&&typeof o[k]==='object')scan(o[k],d+1);}catch(e){}}"
      + "}"
      + "var P=JSON.parse;JSON.parse=function(t,r){var o=P.call(this,t,r);try{scan(o,0);}catch(e){}return o;};"
      + "var F=window.fetch;if(F){window.fetch=function(){try{var a=arguments,b=a[1];if(b&&b.headers){var h=b.headers;"
      +   "var v=(h.get?h.get('authorization'):h.authorization);if(v&&/^Basic\\s/.test(v))send({authorization:v});}}catch(e){}return F.apply(this,a);};}"
      + "var st=document.createElement('style');st.textContent='.mc-clean body *{visibility:hidden!important}.mc-clean .login-box,.mc-clean .login-box *{visibility:visible!important}.mc-clean .login-box{position:fixed!important;top:50%!important;left:50%!important;transform:translate(-50%,-50%)!important;width:380px!important;max-width:92vw!important;z-index:2147483647!important;background:#fff!important;border-radius:12px!important;box-shadow:0 8px 40px rgba(0,0,0,.18)!important}';"
      + "try{document.head.appendChild(st);}catch(e){}"
      + "setInterval(function(){try{if(document.querySelector('.login-box'))document.documentElement.classList.add('mc-clean');}catch(e){}},800);"
      + "var X=XMLHttpRequest.prototype.setRequestHeader;"
      + "XMLHttpRequest.prototype.setRequestHeader=function(k,v){try{if(/^authorization$/i.test(k)&&/^Basic\\s/.test(v))send({authorization:v});}catch(e){}return X.apply(this,arguments);};"
      + "})()";

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xff0f1115);

        TextView tip = new TextView(this);
        tip.setText("手机号 + 验证码登录一次，令牌会自动写入代理并返回");
        tip.setTextColor(0xffe6ebf3);
        tip.setTextSize(14);
        tip.setPadding(18, 14, 18, 14);
        tip.setBackgroundColor(0xff151922);
        root.addView(tip, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        wv = new WebView(this);
        WebSettings s = wv.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setLoadWithOverviewMode(true);
        s.setUseWideViewPort(true);
        // 手机 UA 会被强制跳「下载 App」页，必须伪装成桌面 Chrome 才能进网页版
        s.setUserAgentString("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                + "(KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36");
        s.setSupportZoom(true);
        s.setBuiltInZoomControls(true);
        s.setDisplayZoomControls(false);
        CookieManager.getInstance().setAcceptCookie(true);
        wv.addJavascriptInterface(new Bridge(), "MB");
        wv.setWebViewClient(new WebViewClient() {
            @Override
            public void onPageFinished(WebView v, String url) {
                v.loadUrl(JS);
            }
        });
        root.addView(wv, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));
        setContentView(root);
        wv.loadUrl(HOME);
        Toast.makeText(this, "登录后自动抓取并填入令牌", Toast.LENGTH_LONG).show();
    }

    private void forward(final String payload) {
        new Thread(new Runnable() {
            public void run() {
                for (int attempt = 0; attempt < 3 && !done; attempt++) {
                    HttpURLConnection c = null;
                    try {
                        URL u = new URL(PUSH);
                        c = (HttpURLConnection) u.openConnection();
                        c.setRequestMethod("POST");
                        c.setDoOutput(true);
                        c.setConnectTimeout(4000);
                        c.setReadTimeout(8000);
                        c.setRequestProperty("Content-Type", "application/json");
                        String body = "{\"text\":" + quote(payload) + "}";
                        OutputStream os = c.getOutputStream();
                        os.write(body.getBytes("UTF-8"));
                        os.close();
                        int code = c.getResponseCode();
                        if (code == 200) {
                            done = true;
                            runOnUiThread(new Runnable() {
                                public void run() {
                                    Toast.makeText(TokenLogin.this, "令牌已自动填好 ✓ 正在返回", Toast.LENGTH_LONG).show();
                                    wv.postDelayed(new Runnable() {
                                        public void run() { finish(); }
                                    }, 1500);
                                }
                            });
                        }
                    } catch (Exception e) {
                        // 代理刚启动或令牌未就绪：稍后重试，登录前无令牌属正常情况
                    } finally {
                        if (c != null) c.disconnect();
                    }
                    if (!done) {
                        try { Thread.sleep(1600); } catch (InterruptedException ignored) {}
                    }
                }
                if (!done) {
                    runOnUiThread(new Runnable() {
                        public void run() {
                            Toast.makeText(TokenLogin.this,
                                    "写入失败：请回主界面点「重启代理」后再试", Toast.LENGTH_LONG).show();
                        }
                    });
                }
            }
        }).start();
    }

    private static String quote(String s) {
        StringBuilder sb = new StringBuilder("\"");
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            switch (ch) {
                case '"':  sb.append("\\\""); break;
                case '\\': sb.append("\\\\"); break;
                case '\n': sb.append("\\n"); break;
                case '\r': sb.append("\\r"); break;
                case '\t': sb.append("\\t"); break;
                default:
                    if (ch < 0x20) sb.append(String.format("\\u%04x", (int) ch));
                    else sb.append(ch);
            }
        }
        return sb.append("\"").toString();
    }

    public class Bridge {
        @JavascriptInterface
        public void post(String s) {
            forward(s);
        }
    }
}
