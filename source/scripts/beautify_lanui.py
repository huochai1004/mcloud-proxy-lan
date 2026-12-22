# -*- coding: utf-8 -*-
"""上方原生组件区统一成 Lucian 视觉，并撤掉「使用说明 / 首页」入口。"""
F = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work/java2/com/mcloudproxy/lan/LanUi.java"
s = open(F, encoding="utf-8").read()

def rep(old, new, tag):
    global s
    assert s.count(old) == 1, "未唯一匹配: " + tag + " (count=%d)" % s.count(old)
    s = s.replace(old, new, 1)
    print("OK:", tag)

# ---------- 1. buildUi 整体替换 ----------
old_build = s[s.index("    private static void buildUi(final Activity a) {"):
              s.index("    private static Button makeButton(Activity a, String text, View.OnClickListener l) {")]
new_build = '''    private static void buildUi(final Activity a) {
        try {
            if (box != null && box.getParent() != null) return;
            View status = a.findViewById(id(a, "tvStatus"));
            if (status == null || !(status.getParent() instanceof ViewGroup)) return;
            final ViewGroup parent = (ViewGroup) status.getParent();
            float dp = a.getResources().getDisplayMetrics().density;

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

'''
s = s.replace(old_build, new_build, 1)
print("OK: buildUi + 视觉辅助方法")

# ---------- 2. makeButton ----------
rep('''    private static Button makeButton(Activity a, String text, View.OnClickListener l) {
        Button b = new Button(a);
        b.setText(text);
        b.setTextSize(11);
        b.setAllCaps(false);
        b.setOnClickListener(l);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        lp.rightMargin = (int) (2 * a.getResources().getDisplayMetrics().density);
        b.setLayoutParams(lp);
        return b;
    }''', '''    private static Button makeButton(Activity a, String text, View.OnClickListener l) {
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
    }''', "makeButton")

# ---------- 3. 删掉 showLanding ----------
i = s.index("    /** 「使用说明 / 首页」：独立弹窗展示内置落地页")
j = s.index("    /** 读私有目录里的 config.json", i)
s = s[:i] + s[j:]
print("OK: 删除 showLanding()")

# ---------- 4. showQr 关闭按钮样式 ----------
rep('''            Button close = new Button(a);
            close.setText("关闭");
            close.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { d.dismiss(); }
            });
            root.addView(close, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            d.setContentView(root);
            d.show();
            if (d.getWindow() != null) {
                float dp = a.getResources().getDisplayMetrics().density;
                d.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT, (int) (460 * dp));
            }''', '''            Button close = makeButton(a, "关闭", new View.OnClickListener() {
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
            }''', "showQr 关闭按钮")

# ---------- 5. 令牌管理弹窗视觉 ----------
rep('''            final Dialog d = new Dialog(a);
            d.setTitle("登录令牌管理");
            final String[] t = tokenInfo(a);
            LinearLayout root = new LinearLayout(a);
            root.setOrientation(LinearLayout.VERTICAL);
            float dp = a.getResources().getDisplayMetrics().density;
            int pad = (int) (16 * dp);
            root.setPadding(pad, pad, pad, pad);

            TextView info = new TextView(a);
            info.setTextColor(Color.parseColor("#e8eaf0"));
            info.setTextSize(13);''', '''            final Dialog d = new Dialog(a);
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
            info.setLineSpacing(3 * dp, 1f);''', "令牌弹窗 info")

rep('''            final EditText input = new EditText(a);
            input.setHint("粘贴 Basic 令牌或登录响应 JSON 后点「导入」");
            input.setTextColor(Color.parseColor("#e8eaf0"));
            input.setHintTextColor(Color.parseColor("#8b93a3"));
            input.setTextSize(12);
            input.setMinLines(3);
            input.setGravity(android.view.Gravity.TOP);''', '''            final EditText input = new EditText(a);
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
            input.setPadding((int) (11 * dp), (int) (10 * dp), (int) (11 * dp), (int) (10 * dp));''', "令牌弹窗输入框")

rep('''            Button close = new Button(a);
            close.setText("关闭");
            close.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { d.dismiss(); }
            });
            root.addView(close, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            ScrollView sv = new ScrollView(a);''', '''            Button close = makeButton(a, "关闭", new View.OnClickListener() {
                public void onClick(View v) { d.dismiss(); }
            });
            close.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(close);

            ScrollView sv = new ScrollView(a);''', "令牌弹窗关闭按钮")

rep('''            d.show();
            if (d.getWindow() != null) {
                d.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT);
            }
        } catch (Throwable t) {
            toast(a, "打开令牌管理失败：" + t.getMessage());''', '''            d.show();
            if (d.getWindow() != null) {
                d.getWindow().setBackgroundDrawable(cardBg(dp));
                d.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT);
            }
        } catch (Throwable t) {
            toast(a, "打开令牌管理失败：" + t.getMessage());''', "令牌弹窗 window 背景")

# ---------- 6. applyState 颜色 ----------
rep('''                tvWarn.setText("⚠ 未设置 apiKey：同一 Wi-Fi 下别人可直接调用 /v1，建议点「设置 apiKey」");
                tvWarn.setTextColor(Color.parseColor("#ff6b6b"));
            } else if (lanOn) {
                tvWarn.setText("已设 apiKey：其他设备 /v1 需填该密钥（本机 127.0.0.1 免密钥）");
                tvWarn.setTextColor(Color.parseColor("#2ecc71"));
            } else {
                tvWarn.setText("局域网访问已关闭，监听 127.0.0.1:8787");
                tvWarn.setTextColor(Color.parseColor("#8b93a3"));
            }''', '''                tvWarn.setText("⚠ 未设置 apiKey：同一 Wi-Fi 下别人可直接调用 /v1，建议点「设置 apiKey」");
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
            }''', "applyState 警告色")

rep('''    private static void setLan(final boolean on) {''', '''    private static void tintWarn(int color) {
        try {
            if (tvWarn != null && tvWarn.getBackground() instanceof GradientDrawable)
                ((GradientDrawable) tvWarn.getBackground()).setColor(color);
        } catch (Throwable ignored) {}
    }

    private static void setLan(final boolean on) {''', "tintWarn 辅助方法")

open(F, "w", encoding="utf-8").write(s)
print("完成，LanUi.java 行数:", s.count("\\n") + 1)
