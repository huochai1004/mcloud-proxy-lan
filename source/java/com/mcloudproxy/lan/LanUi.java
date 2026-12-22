package com.mcloudproxy.lan;

import android.app.Activity;
import android.app.Dialog;
import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.util.Base64;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.URL;
import java.util.ArrayList;
import java.text.SimpleDateFormat;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/** 局域网访问：状态显示、一键复制、二维码、开关、Wi-Fi 变化刷新、mDNS 注册、WakeLock。 */
public final class LanUi {
    private static final String TAG = "LanUi";
    private static final int PORT = 8787;
    private static final String LOCAL = "http://127.0.0.1:" + PORT;

    // Lucian UX/UI Prompt 深色主题 token（与 /setup 页面默认 data-theme="dark" 一致）
    private static final int C_PAGE     = 0xFF07080D; // --ux-page
    private static final int C_SURFACE  = 0xFF13141C; // --ux-surface
    private static final int C_SURFACE2 = 0xFF1A1B25; // --ux-surface-2
    private static final int C_INK      = 0xFFF4F0E8; // --ux-ink
    private static final int C_INK2     = 0xFFA8A5A0; // --ux-ink-2 在深色底上的合成色
    private static final int C_INK3     = 0xFF6A6865; // --ux-ink-3 在深色底上的合成色
    private static final int C_ACCENT   = 0xFFB7A4FF; // --ux-accent
    private static final int C_ACCENT2  = 0xFF7DB4FF; // --ux-accent-2
    private static final int C_ACCENT_INK = 0xFF0B0C12; // --ux-accent-ink
    private static final int C_MINT     = 0xFF7EE8C0; // --ux-mint
    private static final int C_WARN     = 0xFFFFB26B; // --ux-warn
    private static final int C_DANGER   = 0xFFFF7D8C; // --ux-danger
    private static final int C_LINE     = 0x14FFFFFF; // --ux-line  (白 8%)
    private static final int C_LINE2    = 0x29FFFFFF; // --ux-line-2 (白 16%)
    private static final int C_SOFT     = 0x26B7A4FF; // --ux-accent-soft (accent 15%)

    private static Activity activity;
    private static Handler ui;
    private static TextView tvAddr;
    private static TextView tvWarn;
    private static Switch swLan;
    private static LinearLayout box;
    private static PowerManager.WakeLock wakeLock;
    private static volatile String ip = "";
    private static volatile long ipAt = 0;
    private static volatile boolean lanOn = true;
    private static volatile boolean keySet = false;
    private static volatile boolean switching = false;
    private static boolean receiverRegistered = false;
    private static boolean nsdRegistered = false;

    // ---------------- 入口 ----------------

    /** MainActivity.onCreate 里注入：默认开启局域网、注册 JS 桥与刷新、mDNS。 */
    public static synchronized void attach(final Activity a) {
        activity = a;
        ui = new Handler(Looper.getMainLooper());
        ensureDefaultLan(a);
        registerBridge(a);
        registerReceiver(a);
        registerNsd(a);
        scheduleRefresh(0);
    }

    /** 整合页是单个 WebView：注册 mcloudApp 桥，页面按钮由此调用原生能力。 */
    private static void registerBridge(final Activity a) {
        try {
            android.webkit.WebView wv = (android.webkit.WebView) a.findViewById(id(a, "webView"));
            if (wv != null) wv.addJavascriptInterface(new AppBridge(a), "mcloudApp");
        } catch (Throwable t) {
            Log.w(TAG, "JS 桥注册失败: " + t);
        }
    }

    /** MainActivity 状态栏文本（每次 /health 轮询刷新，切换 Wi-Fi 后能看到新 IP）。 */
    public static String detail(Context c) {
        String cur = cachedIp(c);
        if (cur == null || cur.length() == 0)
            return "本地代理工作正常 · " + LOCAL + "/v1 · 未检测到 Wi-Fi 局域网 IP";
        return "本地代理工作正常 · " + LOCAL + "/v1 · 局域网：http://" + cur + ":" + PORT + "/setup、/v1";
    }

    /** ProxyService.onCreate 里注入：持有一把 PARTIAL_WAKE_LOCK，锁屏后 CPU 不休眠。 */
    public static synchronized void acquireWakeLock(Context c) {
        try {
            if (wakeLock != null && wakeLock.isHeld()) return;
            PowerManager pm = (PowerManager) c.getApplicationContext().getSystemService(Context.POWER_SERVICE);
            if (pm == null) return;
            wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "mcloudproxy:proxy");
            wakeLock.setReferenceCounted(false);
            wakeLock.acquire();
            Log.i(TAG, "WakeLock acquired");
        } catch (Throwable t) {
            Log.w(TAG, "WakeLock 获取失败: " + t);
        }
    }

    // ---------------- IP 获取：三种方式兼容不同网卡 ----------------

    private static String cachedIp(Context c) {
        long now = System.currentTimeMillis();
        if (now - ipAt > 2500) {
            ip = detectIp(c);
            ipAt = now;
        }
        return ip;
    }

    private static String detectIp(Context c) {
        List<String> all = new ArrayList<String>();
        // (1) NetworkInterface：兼容 wlan0 / wlan1 / ap0 / swlan0 / eth0 / wlp2s0 等命名
        try {
            List<NetworkInterface> ifaces = Collections.list(NetworkInterface.getNetworkInterfaces());
            for (NetworkInterface ni : ifaces) {
                String name = ni.getName();
                if (name == null || !ni.isUp() || ni.isLoopback() || ni.isVirtual()) continue;
                String low = name.toLowerCase(Locale.US);
                if (low.startsWith("lo") || low.startsWith("rmnet") || low.startsWith("ccmni")
                        || low.startsWith("pdp") || low.startsWith("wwan") || low.startsWith("tun")
                        || low.startsWith("tap") || low.startsWith("docker") || low.startsWith("virbr")
                        || low.startsWith("veth") || low.startsWith("sit") || low.startsWith("br-")) continue;
                for (InetAddress a : Collections.list(ni.getInetAddresses())) {
                    if (a.isLoopbackAddress() || a.isLinkLocalAddress() || a instanceof java.net.Inet6Address) continue;
                    String s = a.getHostAddress();
                    if (s == null || s.indexOf('.') < 0) continue;
                    int rank = (low.startsWith("wlan") || low.startsWith("wifi") || low.startsWith("ap")
                            || low.startsWith("swlan") || low.startsWith("wlp")) ? 0
                            : (low.startsWith("eth") || low.startsWith("en")) ? 1 : 2;
                    all.add(rank + "|" + name + "|" + s);
                }
            }
            Collections.sort(all);
        } catch (Throwable ignored) {}

        // (2) WifiManager.getConnectionInfo()：最标准的 Wi-Fi IP，优先采用
        try {
            WifiManager wm = (WifiManager) c.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
            if (wm != null) {
                int v = wm.getConnectionInfo().getIpAddress();
                if (v != 0) {
                    String wifi = String.format(Locale.US, "%d.%d.%d.%d",
                            v & 0xff, (v >> 8) & 0xff, (v >> 16) & 0xff, (v >> 24) & 0xff);
                    if (!wifi.equals("0.0.0.0")) return wifi;
                }
            }
        } catch (Throwable ignored) {}

        // (3) ConnectivityManager LinkProperties：某些机型 NetworkInterface 看不到 wlan
        try {
            ConnectivityManager cm = (ConnectivityManager) c.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm != null) {
                for (Network n : cm.getAllNetworks()) {
                    LinkProperties lp = cm.getLinkProperties(n);
                    if (lp == null) continue;
                    for (android.net.LinkAddress la : lp.getLinkAddresses()) {
                        InetAddress a = la.getAddress();
                        if (!(a instanceof java.net.Inet4Address) || a.isLoopbackAddress() || a.isLinkLocalAddress()) continue;
                        String s = a.getHostAddress();
                        if (s != null && s.indexOf('.') > 0) return s;
                    }
                }
            }
        } catch (Throwable ignored) {}

        if (all.isEmpty()) return "";
        return all.get(0).substring(all.get(0).lastIndexOf('|') + 1);
    }

    // ---------------- 首次启动：默认开放局域网 ----------------

    private static File workDir(Context c) {
        return new File(c.getFilesDir(), "mc-loud-proxy");
    }

    private static void ensureDefaultLan(Context c) {
        try {
            File dir = workDir(c);
            if (!dir.exists()) dir.mkdirs();
            File mode = new File(dir, "lan-mode.txt");
            String want;
            if (!mode.exists()) {
                want = "on";   // 首次安装本版本：默认允许局域网访问
            } else {
                want = readText(mode).trim();
                if (!want.equals("on") && !want.equals("off")) want = "on";
            }
            String host = want.equals("off") ? "127.0.0.1" : "0.0.0.0";
            lanOn = want.equals("on");
            File cfg = new File(dir, "config.json");
            if (cfg.exists()) {
                try {
                    String raw = readText(cfg).replace("\uFEFF", "");
                    JSONObject j = new JSONObject(raw);
                    if (!host.equals(j.optString("host", ""))) {
                        j.put("host", host);
                        writeText(cfg, j.toString(2));
                        Log.i(TAG, "config.json host -> " + host);
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "config.json 迁移失败: " + t);
                }
            }
            if (!mode.exists()) writeText(mode, want);
        } catch (Throwable t) {
            Log.w(TAG, "默认局域网设置失败: " + t);
        }
    }

    // ---------------- 界面 ----------------

    private static int id(Activity a, String name) {
        return a.getResources().getIdentifier(name, "id", a.getPackageName());
    }

    private static void buildUi(final Activity a) {
        try {
            if (box != null && box.getParent() != null) return;
            View status = a.findViewById(id(a, "tvStatus"));
            if (status == null || !(status.getParent() instanceof ViewGroup)) return;
            final ViewGroup parent = (ViewGroup) status.getParent();
            float dp = a.getResources().getDisplayMetrics().density;
            styleNativeHeader(a, parent, dp);

            box = new LinearLayout(a);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setBackground(cardBg(dp));
            int pad = (int) (16 * dp);
            box.setPadding(pad, pad, pad, pad);
            box.setElevation(2 * dp);

            // #419 pill 徽标
            TextView pill = new TextView(a);
            pill.setText("LAN  ·  局域网版控制台");
            pill.setTextColor(C_ACCENT);
            pill.setTextSize(10.5f);
            pill.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            GradientDrawable pd = new GradientDrawable();
            pd.setColor(C_SOFT);
            pd.setCornerRadius(99 * dp);
            pd.setStroke((int) dp, C_LINE);
            pill.setBackground(pd);
            pill.setPadding((int) (11 * dp), (int) (4 * dp), (int) (11 * dp), (int) (4 * dp));
            LinearLayout.LayoutParams pillLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            pillLp.bottomMargin = (int) (8 * dp);
            box.addView(pill, pillLp);

            TextView title = new TextView(a);
            title.setText("局域网访问");
            title.setTextColor(C_INK);
            title.setTextSize(18);
            title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            box.addView(title, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            tvAddr = new TextView(a);
            tvAddr.setTextColor(C_INK2);
            tvAddr.setTextSize(11.5f);
            tvAddr.setTypeface(Typeface.MONOSPACE);
            tvAddr.setLineSpacing(2 * dp, 1f);
            tvAddr.setText("正在读取局域网地址…");
            LinearLayout.LayoutParams addrLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            addrLp.topMargin = (int) (8 * dp);
            box.addView(tvAddr, addrLp);

            tvWarn = new TextView(a);
            tvWarn.setTextColor(C_WARN);
            tvWarn.setTextSize(11.5f);
            tvWarn.setPadding((int) (11 * dp), (int) (8 * dp), (int) (11 * dp), (int) (8 * dp));
            tvWarn.setBackground(softBg(dp, 0x22FFB26B));
            LinearLayout.LayoutParams warnLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            warnLp.topMargin = (int) (10 * dp);
            box.addView(tvWarn, warnLp);

            swLan = new Switch(a);
            swLan.setText("允许局域网访问（0.0.0.0）");
            swLan.setTextColor(C_INK);
            swLan.setTextSize(12);
            swLan.setChecked(lanOn);
            styleSwitch(swLan);
            swLan.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(android.widget.CompoundButton b, boolean on) {
                    if (switching) return;
                    setLan(on);
                }
            });
            LinearLayout.LayoutParams swLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            swLp.topMargin = (int) (10 * dp);
            box.addView(swLan, swLp);

            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.addView(makeButton(a, "复制 API 地址", new View.OnClickListener() {
                public void onClick(View v) { copy(a, apiUrl(), "API 地址"); }
            }));
            row.addView(makeButton(a, "复制设置页", new View.OnClickListener() {
                public void onClick(View v) { copy(a, setupUrl(), "设置页地址"); }
            }));
            row.addView(makeButton(a, "二维码", new View.OnClickListener() {
                public void onClick(View v) { showQr(a); }
            }));
            row.addView(makeButton(a, "设置 apiKey", new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        WebView wv = (WebView) a.findViewById(id(a, "webView"));
                        if (wv != null) wv.loadUrl(LOCAL + "/setup");
                    } catch (Throwable ignored) {}
                    toast(a, "在「访问密钥 apiKey」里设置，其他设备 API Key 填同一个值");
                }
            }));
            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rowLp.topMargin = (int) (12 * dp);
            box.addView(row, rowLp);

            // 内置取令牌登录页：不用抓包、不用另装 TokenCatcher、不用手动粘贴
            Button btnLogin = makeButton(a, "一键登录取令牌", new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        a.startActivity(new Intent(a, TokenLogin.class));
                    } catch (Throwable t) {
                        toast(a, "无法打开登录页：" + t.getMessage());
                    }
                }
            }, true);
            btnLogin.setLayoutParams(fullLp(dp, 10));
            box.addView(btnLogin);

            // 令牌管理 / 导出（首页与使用说明入口已按需求移除）
            Button btnToken = makeButton(a, "令牌管理 / 导出", new View.OnClickListener() {
                public void onClick(View v) { showTokenManager(a); }
            }, true);
            btnToken.setLayoutParams(fullLp(dp, 8));
            box.addView(btnToken);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = (int) (6 * dp);
            parent.addView(box, lp);
        } catch (Throwable t) {
            Log.w(TAG, "界面构建失败: " + t);
        }
    }

    // ---------------- 原生头部样式 + 统一滚动 ----------------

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

    // ---------------- Lucian 视觉辅助 ----------------

    private static GradientDrawable cardBg(float dp) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(C_SURFACE);
        g.setCornerRadius(18 * dp);
        g.setStroke((int) dp, C_LINE);
        return g;
    }

    private static GradientDrawable softBg(float dp, int color) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(12 * dp);
        g.setStroke((int) dp, C_LINE);
        return g;
    }

    private static LinearLayout.LayoutParams fullLp(float dp, int topMarginDp) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = (int) (topMarginDp * dp);
        return lp;
    }

    private static void styleSwitch(Switch sw) {
        try {
            int[][] states = new int[][] {
                    new int[]{android.R.attr.state_checked},
                    new int[]{-android.R.attr.state_checked}};
            sw.setThumbTintList(new ColorStateList(states, new int[]{C_ACCENT, 0xFF8E8A97}));
            sw.setTrackTintList(new ColorStateList(states, new int[]{0x55B7A4FF, 0x33252632}));
        } catch (Throwable ignored) {}
    }

    /** 主按钮用 --ux-grad 渐变，次要按钮用 --ux-surface-2 + --ux-line-2 描边。 */
    private static void styleButton(Activity a, Button b, boolean primary) {
        float dp = a.getResources().getDisplayMetrics().density;
        GradientDrawable g = new GradientDrawable();
        if (primary) {
            g.setColors(new int[]{C_ACCENT, C_ACCENT2, 0xFFA5F2D3});
            g.setOrientation(GradientDrawable.Orientation.LEFT_RIGHT);
        } else {
            g.setColor(C_SURFACE2);
            g.setStroke((int) dp, C_LINE2);
        }
        g.setCornerRadius(12 * dp);
        b.setBackground(g);
        b.setTextColor(primary ? C_ACCENT_INK : C_INK);
        b.setTextSize(11.5f);
        b.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        b.setAllCaps(false);
        b.setPadding((int) (7 * dp), (int) (10 * dp), (int) (7 * dp), (int) (10 * dp));
        if (primary) b.setElevation(3 * dp);
    }

    private static Button makeButton(Activity a, String text, View.OnClickListener l) {
        return makeButton(a, text, l, false);
    }

    private static Button makeButton(Activity a, String text, View.OnClickListener l, boolean primary) {
        Button b = new Button(a);
        b.setText(text);
        b.setOnClickListener(l);
        styleButton(a, b, primary);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        lp.rightMargin = (int) (4 * a.getResources().getDisplayMetrics().density);
        b.setLayoutParams(lp);
        return b;
    }

    private static String apiUrl() { return ip.isEmpty() ? "" : "http://" + ip + ":" + PORT + "/v1"; }
    private static String setupUrl() { return ip.isEmpty() ? "" : "http://" + ip + ":" + PORT + "/setup"; }

    private static void copy(Context c, String s, String label) {
        if (s == null || s.length() == 0) { toast(c, "没有检测到 Wi-Fi 局域网 IP"); return; }
        try {
            ClipboardManager cm = (ClipboardManager) c.getSystemService(Context.CLIPBOARD_SERVICE);
            cm.setPrimaryClip(ClipData.newPlainText(label, s));
            toast(c, "已复制 " + label + "：" + s);
        } catch (Throwable t) {
            toast(c, "复制失败：" + s);
        }
    }

    public static void toast(final Context c, final String s) {
        if (ui == null) return;
        ui.post(new Runnable() { public void run() {
            try { Toast.makeText(c.getApplicationContext(), s, Toast.LENGTH_LONG).show(); } catch (Throwable ignored) {}
        }});
    }

    public static void showQr(Activity a) {
        try {
            final Dialog d = new Dialog(a);
            d.setTitle("用其他设备扫码打开");
            LinearLayout root = new LinearLayout(a);
            root.setOrientation(LinearLayout.VERTICAL);
            WebView wv = new WebView(a);
            WebSettings ws = wv.getSettings();
            ws.setJavaScriptEnabled(true);
            ws.setDomStorageEnabled(true);
            wv.loadUrl(LOCAL + "/setup?qr=1");
            root.addView(wv, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            Button close = makeButton(a, "关闭", new View.OnClickListener() {
                public void onClick(View v) { d.dismiss(); }
            });
            close.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(close);
            d.setContentView(root);
            d.show();
            if (d.getWindow() != null) {
                float dp = a.getResources().getDisplayMetrics().density;
                d.getWindow().setBackgroundDrawable(cardBg(dp));
                d.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT, (int) (460 * dp));
            }
        } catch (Throwable t) {
            toast(a, "二维码显示失败：" + t.getMessage());
        }
    }

    // ---------------- 按需打开的页面（不改动下面的主 WebView） ----------------

    /** 读私有目录里的 config.json（App 自己可读，含完整令牌）。 */
    private static JSONObject readConfig(Activity a) {
        try {
            return new JSONObject(readText(new File(workDir(a), "config.json")).replace("\uFEFF", ""));
        } catch (Throwable t) { return new JSONObject(); }
    }

    /** 返回 {authorization, account, userId, expiresAt, masked}。到期时间从 Basic 串里解。 */
    private static String[] tokenInfo(Activity a) {
        JSONObject j = readConfig(a);
        String auth = j.optString("authorization", "");
        String acct = j.optString("account", "");
        String uid = j.optString("userId", "");
        String exp = "";
        String masked = "未设置";
        if (auth.length() > 0) {
            masked = auth.length() > 28
                    ? auth.substring(0, 18) + "…" + auth.substring(auth.length() - 8)
                    : "已设置（点「查看完整令牌」）";
            try {
                String b64 = auth.replaceFirst("(?i)^Basic\\s+", "");
                String dec = new String(Base64.decode(b64, Base64.DEFAULT), "UTF-8");
                String[] parts = dec.split(":");
                if (parts.length >= 3) {
                    if (acct.length() == 0) acct = parts[1];
                    StringBuilder sb = new StringBuilder();
                    for (int i = 2; i < parts.length; i++) {
                        if (i > 2) sb.append(":");
                        sb.append(parts[i]);
                    }
                    for (String seg : sb.toString().split("\\|")) {
                        if (seg.matches("\\d{13}")) {
                            exp = new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.getDefault())
                                    .format(new Date(Long.parseLong(seg)));
                        }
                    }
                }
            } catch (Throwable ignored) {}
        }
        return new String[]{auth, acct, uid, exp, masked};
    }

    private static String maskAccount(String s) {
        if (s == null) return "";
        return s.length() >= 7 ? s.substring(0, 3) + "****" + s.substring(s.length() - 4) : s;
    }

    /** 导出文本：含完整 Basic 令牌，可直接粘回「导入」。 */
    private static String exportText(String[] t) {
        StringBuilder s = new StringBuilder();
        s.append("云盘AI代理 · 登录令牌导出\n");
        s.append("导出时间：")
                .append(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.getDefault()).format(new Date()))
                .append("\n");
        s.append("账号：").append(t[1]).append("\n");
        s.append("到期：").append(t[3].length() > 0 ? t[3] : "未知").append("\n");
        s.append("userId：").append(t[2]).append("\n\n");
        s.append("Authorization: ").append(t[0]).append("\n");
        return s.toString();
    }

    private static void exportToken(Activity a, String[] t) {
        if (t[0].length() == 0) { toast(a, "当前没有可导出的令牌"); return; }
        final String content = exportText(t);
        try {
            Intent it = new Intent(Intent.ACTION_SEND);
            it.setType("text/plain");
            it.putExtra(Intent.EXTRA_SUBJECT, "云盘AI代理 登录令牌");
            it.putExtra(Intent.EXTRA_TEXT, content);
            a.startActivity(Intent.createChooser(it, "导出令牌"));
        } catch (Throwable e) {
            copy(a, content, "令牌导出内容");
            toast(a, "分享面板不可用，已把导出内容复制到剪贴板");
        }
    }

    /** 导入：粘贴 Basic 串或登录响应 JSON，交给 /setup 走原来的保存链路。 */
    private static void importToken(final Activity a, final String text, final Dialog d) {
        if (text.length() == 0) { toast(a, "请先粘贴令牌文本"); return; }
        new Thread(new Runnable() {
            public void run() {
                try {
                    JSONObject body = new JSONObject();
                    body.put("text", text);
                    String r = http("POST", LOCAL + "/setup", body.toString());
                    final boolean ok = r.contains("\"ok\":true");
                    if (ui != null) ui.post(new Runnable() { public void run() {
                        toast(a, ok ? "令牌已导入并保存" : "导入失败：没识别到合法令牌");
                        if (ok) { d.dismiss(); refresh(); }
                    }});
                } catch (Throwable t) {
                    toast(a, "导入失败：" + t.getMessage());
                }
            }
        }, "token-import").start();
    }

    private static void clearToken(Activity a) {
        try {
            JSONObject j = readConfig(a);
            j.put("authorization", "");
            writeText(new File(workDir(a), "config.json"), j.toString(2));
            toast(a, "已清除本地令牌，点「重启代理」后生效");
        } catch (Throwable t) {
            toast(a, "清除失败：" + t.getMessage());
        }
    }

    /** 「令牌管理 / 导出」：查看、复制、导出、导入、清除，全部在独立弹窗内完成。 */
    public static void showTokenManager(final Activity a) {
        try {
            final Dialog d = new Dialog(a);
            d.setTitle("登录令牌管理");
            final String[] t = tokenInfo(a);
            LinearLayout root = new LinearLayout(a);
            root.setOrientation(LinearLayout.VERTICAL);
            float dp = a.getResources().getDisplayMetrics().density;
            int pad = (int) (16 * dp);
            root.setPadding(pad, pad, pad, pad);
            root.setBackground(cardBg(dp));

            TextView info = new TextView(a);
            info.setTextColor(C_INK);
            info.setTextSize(13);
            info.setLineSpacing(3 * dp, 1f);
            info.setText("账号：" + maskAccount(t[1]) + "\n令牌：" + t[4]
                    + "\n到期：" + (t[3].length() > 0 ? t[3] : "未知")
                    + "\nuserId：" + (t[2].length() > 0 ? t[2] : "未获取")
                    + "\n\n导出内容含完整令牌，请妥善保管。");
            root.addView(info, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final EditText input = new EditText(a);
            input.setHint("粘贴 Basic 令牌或登录响应 JSON 后点「导入」");
            input.setTextColor(C_INK);
            input.setHintTextColor(C_INK3);
            input.setTextSize(12);
            input.setTypeface(Typeface.MONOSPACE);
            input.setMinLines(3);
            input.setGravity(android.view.Gravity.TOP);
            GradientDrawable ib = new GradientDrawable();
            ib.setColor(C_SURFACE2);
            ib.setCornerRadius(12 * dp);
            ib.setStroke((int) dp, C_LINE2);
            input.setBackground(ib);
            input.setPadding((int) (11 * dp), (int) (10 * dp), (int) (11 * dp), (int) (10 * dp));
            root.addView(input, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout r1 = new LinearLayout(a);
            r1.setOrientation(LinearLayout.HORIZONTAL);
            r1.addView(makeButton(a, "查看完整令牌", new View.OnClickListener() {
                public void onClick(View v) { input.setText(t[0]); }
            }));
            r1.addView(makeButton(a, "复制令牌", new View.OnClickListener() {
                public void onClick(View v) { copy(a, t[0], "登录令牌"); }
            }));
            root.addView(r1, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout r2 = new LinearLayout(a);
            r2.setOrientation(LinearLayout.HORIZONTAL);
            r2.addView(makeButton(a, "导出", new View.OnClickListener() {
                public void onClick(View v) { exportToken(a, t); }
            }));
            r2.addView(makeButton(a, "导入", new View.OnClickListener() {
                public void onClick(View v) { importToken(a, input.getText().toString().trim(), d); }
            }));
            r2.addView(makeButton(a, "清除", new View.OnClickListener() {
                public void onClick(View v) { clearToken(a); d.dismiss(); }
            }));
            root.addView(r2, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            Button close = makeButton(a, "关闭", new View.OnClickListener() {
                public void onClick(View v) { d.dismiss(); }
            });
            close.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(close);

            ScrollView sv = new ScrollView(a);
            sv.addView(root, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            d.setContentView(sv);
            d.show();
            if (d.getWindow() != null) {
                d.getWindow().setBackgroundDrawable(cardBg(dp));
                d.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT);
            }
        } catch (Throwable t) {
            toast(a, "打开令牌管理失败：" + t.getMessage());
        }
    }

    // ---------------- 刷新 / 开关 ----------------

    private static void scheduleRefresh(long delay) {
        if (ui == null) return;
        ui.postDelayed(new Runnable() {
            public void run() {
                refresh();
                if (ui != null) ui.postDelayed(this, 4000);
            }
        }, delay);
    }

    private static void refresh() {
        final Activity a = activity;
        if (a == null || ui == null) return;
        new Thread(new Runnable() {
            public void run() {
                final String s = http("GET", LOCAL + "/lan-info", null);
                String localIp = cachedIp(a.getApplicationContext());
                ui.post(new Runnable() { public void run() { applyState(s, localIp); }});
            }
        }, "lan-refresh").start();
    }

    private static void applyState(String s, String localIp) {
        if (tvAddr == null) return;
        try {
            JSONObject j = new JSONObject(s);
            lanOn = j.optBoolean("lanEnabled", lanOn);
            keySet = j.optBoolean("apiKeyConfigured", keySet);
            String serverIp = j.optString("ip", "");
            if (serverIp.length() > 0) ip = serverIp;
            else if (localIp != null && localIp.length() > 0) ip = localIp;
            else ip = "";
        } catch (Throwable t) {
            if (localIp != null) ip = localIp;
        }
        switching = true;
        try { if (swLan != null) swLan.setChecked(lanOn); } finally { switching = false; }
        if (ip.isEmpty()) {
            tvAddr.setText("未检测到 Wi-Fi 局域网 IP · 本机 " + LOCAL + "/v1 仍可用");
        } else if (!lanOn) {
            tvAddr.setText("仅本机 · Wi-Fi IP " + ip + " · " + LOCAL + "/v1");
        } else {
            tvAddr.setText("局域网 API：" + apiUrl() + "\n局域网设置页：" + setupUrl()
                    + "\n健康检查：" + "http://" + ip + ":" + PORT + "/health");
        }
        if (tvWarn != null) {
            if (lanOn && !keySet) {
                tvWarn.setText("⚠ 未设置 apiKey：同一 Wi-Fi 下别人可直接调用 /v1，建议点「设置 apiKey」");
                tvWarn.setTextColor(C_DANGER);
                tintWarn(0x22FF7D8C);
            } else if (lanOn) {
                tvWarn.setText("已设 apiKey：其他设备 /v1 需填该密钥（本机 127.0.0.1 免密钥）");
                tvWarn.setTextColor(C_MINT);
                tintWarn(0x227EE8C0);
            } else {
                tvWarn.setText("局域网访问已关闭，监听 127.0.0.1:8787");
                tvWarn.setTextColor(C_INK3);
                tintWarn(0x14FFFFFF);
            }
        }
    }

    private static void tintWarn(int color) {
        try {
            if (tvWarn != null && tvWarn.getBackground() instanceof GradientDrawable)
                ((GradientDrawable) tvWarn.getBackground()).setColor(color);
        } catch (Throwable ignored) {}
    }

    private static void setLan(final boolean on) {
        final Activity a = activity;
        toast(a, on ? "正在开放局域网访问…" : "正在收回为仅本机…");
        new Thread(new Runnable() {
            public void run() {
                String r = http("POST", LOCAL + "/admin/lan", "{\"enabled\":" + on + "}");
                boolean ok = r != null && r.contains("\"ok\":true");
                if (ui != null) ui.post(new Runnable() { public void run() {
                    toast(a, ok ? (on ? "已开放局域网访问（0.0.0.0）" : "已收回为仅本机（127.0.0.1）") : "切换失败，请查看错误日志");
                    refresh();
                }});
            }
        }, "lan-switch").start();
    }

    private static void registerReceiver(final Activity a) {
        if (receiverRegistered) return;
        try {
            IntentFilter f = new IntentFilter();
            f.addAction(ConnectivityManager.CONNECTIVITY_ACTION);
            f.addAction(WifiManager.NETWORK_STATE_CHANGED_ACTION);
            f.addAction(WifiManager.SUPPLICANT_CONNECTION_CHANGE_ACTION);
            a.getApplicationContext().registerReceiver(new BroadcastReceiver() {
                public void onReceive(Context c, Intent i) {
                    ipAt = 0;   // 强制重新枚举网卡
                    if (ui != null) ui.post(new Runnable() { public void run() { refresh(); }});
                }
            }, f);
            receiverRegistered = true;
        } catch (Throwable t) { Log.w(TAG, "网络广播注册失败: " + t); }
    }

    private static void registerNsd(Context c) {
        if (nsdRegistered) return;
        try {
            NsdManager nsd = (NsdManager) c.getApplicationContext().getSystemService(Context.NSD_SERVICE);
            if (nsd == null) return;
            NsdServiceInfo info = new NsdServiceInfo();
            info.setServiceName("mcloud-proxy-lan");
            info.setServiceType("_mcloud-proxy._tcp");
            info.setPort(PORT);
            nsd.registerService(info, NsdManager.PROTOCOL_DNS_SD, new NsdManager.RegistrationListener() {
                public void onRegistrationFailed(NsdServiceInfo i, int code) {
                    Log.w(TAG, "mDNS 注册失败 code=" + code);
                }
                public void onUnregistrationFailed(NsdServiceInfo i, int code) {}
                public void onServiceRegistered(NsdServiceInfo i) {
                    Log.i(TAG, "mDNS 已注册 " + i.getServiceName() + " " + i.getServiceType());
                }
                public void onServiceUnregistered(NsdServiceInfo i) {}
            });
            nsdRegistered = true;
        } catch (Throwable t) { Log.w(TAG, "mDNS 注册异常: " + t); }
    }

    // ---------------- 小工具 ----------------

    private static String http(String method, String url, String body) {
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection) new URL(url).openConnection();
            c.setRequestMethod(method);
            c.setConnectTimeout(2500);
            c.setReadTimeout(2500);
            if (body != null) {
                c.setDoOutput(true);
                c.setRequestProperty("content-type", "application/json");
                OutputStream o = c.getOutputStream();
                o.write(body.getBytes("UTF-8"));
                o.close();
            }
            InputStream in = c.getInputStream();
            BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = r.readLine()) != null) sb.append(line);
            r.close();
            return sb.toString();
        } catch (Throwable t) {
            return "";
        } finally {
            if (c != null) try { c.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static String readText(File f) {
        try {
            byte[] b = new byte[(int) f.length()];
            InputStream in = new java.io.FileInputStream(f);
            int n = in.read(b);
            in.close();
            return new String(b, 0, Math.max(0, n), "UTF-8");
        } catch (Throwable t) { return ""; }
    }

    private static void writeText(File f, String s) {
        try {
            FileOutputStream o = new FileOutputStream(f, false);
            o.write(s.getBytes("UTF-8"));
            o.close();
        } catch (Throwable ignored) {}
    }
}
