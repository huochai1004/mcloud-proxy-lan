# -*- coding: utf-8 -*-
"""按 lucian-uxui 的 porting.md 把 6 个元素移植进一个纯 HTML 落地页。
CSS 原样保留，只替换样例文案并把交互接到页面真实状态。"""
import os, re

L = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work/lucian"
SRC = os.path.join(L, "elements.txt")
OUT = "/workspace/云盘AI代理_落地页.html"

def load(eid):
    s = open(os.path.join(SRC, f"lucian-{eid}.html"), encoding="utf-8").read()
    css = re.search(r"<style>(.*?)</style>", s, re.S).group(1)
    body = re.search(r"<script>", s).start()
    # root 元素 = 第一个 <style> 之后、<script> 之前的内容
    markup = s[s.index("</style>") + len("</style>"):body].strip()
    script = re.search(r"<script>(.*?)</script>", s, re.S).group(1)
    license_line = s.splitlines()[0]
    return dict(css=css, markup=markup, script=script, license=license_line)

E = {k: load(k) for k in ["419", "214", "447", "044", "425", "023"]}

def rep(eid, pairs):
    e = E[eid]
    for a, b in pairs:
        assert a in e["markup"] or a in e["script"], f"{eid} 未找到: {a[:70]}"
        e["markup"] = e["markup"].replace(a, b)
        e["script"] = e["script"].replace(a, b)

# ---------- #419 SaaS hero：中文文案 + 真实链接 ----------
rep("419", [
    ('<b>New</b><span>Meet Haru 3.0</span>', '<b>新</b><span>局域网版 v1.0</span>'),
    ('data-l1="Shorter meetings," data-l2="faster results"',
     'data-l1="一个 App 让全家" data-l2="设备都能聊 AI"'),
    ('Notes and tasks connect on their own.', '同一 Wi-Fi 下，电脑和其他手机都能用上 AI。'),
    ('<a class="u419-p" href="#">Start for free', '<a class="u419-p" href="#download">下载 APK'),
    ('<a class="u419-s" href="#"><i', '<a class="u419-s" href="#faq"><i'),
    ('</svg></i>Watch demo</a>', '</svg></i>看常见问题</a>'),
    ("root.querySelectorAll('a').forEach(function (a) { a.addEventListener('click', function (e) { e.preventDefault(); }); });",
     "/* 链接指向页内锚点，保留真实跳转 */"),
])

# ---------- #447 昼夜开关：接到 <html data-theme> ----------
rep("447", [
    ('aria-label="Dark mode"', 'aria-label="切换明暗主题"'),
    ("  b.addEventListener('click', function () {\n    b.setAttribute('aria-checked', String(b.getAttribute('aria-checked') !== 'true'));\n  });",
     """  var dark = window.matchMedia('(prefers-color-scheme: dark)').matches;
  b.setAttribute('aria-checked', String(dark));
  document.documentElement.setAttribute('data-theme', dark ? 'dark' : 'light');
  b.addEventListener('click', function () {
    var on = b.getAttribute('aria-checked') !== 'true';
    b.setAttribute('aria-checked', String(on));
    document.documentElement.setAttribute('data-theme', on ? 'dark' : 'light');
  });"""),
])

# ---------- #214 bento：中文文案 + 中文打字动画 ----------
rep("214", [
    ('<small>Features</small><h3>Everything you need, built in</h3>',
     '<small>能力一览</small><h3>一个 App，全都有</h3>'),
    ('<b>Write together</b><small>Three people editing now</small>', '<b>一键登录</b><small>令牌自动填好</small>'),
    ('<b>Search</b>', '<b>地址与二维码</b>'),
    ('<b>Stats</b>', '<b>局域网共享</b>'),
    ('<b>Security</b><small>End-to-end encrypted</small>', '<b>密钥保护</b><small>非本机需 apiKey</small>'),
    ('<b>40 integrations</b><small>Connect the tools you already use</small>',
     '<b>多客户端通用</b><small>自定义服务商都能接</small>'),
    ("'Shall we sum up next week’s launch plan'", "'令牌已自动填好 ✓'"),
    ("'March notes'", "'当前 Wi-Fi IP'"),
    ("ty.textContent = 'Next week’s launch'; sb.textContent = 'Notes';",
     "ty.textContent = '令牌已自动填好 ✓'; sb.textContent = '当前 Wi-Fi IP';"),
    ("var LOGO = [['S', '#4A154B'], ['N', '#111'], ['F', '#A259FF'], ['G', '#EA4335'], ['Z', '#2D8CFF'], ['J', '#0052CC']];",
     "var LOGO = [['聊', '#6A57F2'], ['写', '#2F8FE0'], ['译', '#119C72'], ['码', '#D6731E'], ['问', '#D93A55'], ['答', '#4A154B']];"),
])

# ---------- #023 开关面板：改成「局域网访问」设置 + 同步页面状态 ----------
rep("023", [
    ('<b>Notifications</b><span class="u023-badge" aria-live="polite">2 on</span>',
     '<b>局域网设置</b><span class="u023-badge" aria-live="polite">2 开启</span>'),
    ('<b>Push notifications</b><small>Only mentions and replies</small>', '<b>本机访问</b><small>127.0.0.1:8787 始终可用</small>'),
    ('aria-label="Push notifications"', 'aria-label="本机访问"'),
    ('<b>Email digest</b><small class="u023-mail">Off</small>', '<b>允许局域网访问</b><small class="u023-mail">已选 API</small>'),
    ('<button class="u023-sw" type="button" role="switch" aria-checked="false" aria-label="Email digest" data-more></button>',
     '<button class="u023-sw" type="button" role="switch" aria-checked="true" aria-label="允许局域网访问" data-more></button>'),
    ('aria-label="Digest frequency"', 'aria-label="要复制的地址"'),
    ('<button class="u023-opt" type="button" role="radio" aria-checked="false">Daily</button>',
     '<button class="u023-opt" type="button" role="radio" aria-checked="false">设置页</button>'),
    ('<button class="u023-opt" type="button" role="radio" aria-checked="true">Weekly</button>',
     '<button class="u023-opt" type="button" role="radio" aria-checked="true">API</button>'),
    ('<button class="u023-opt" type="button" role="radio" aria-checked="false">Monthly</button>',
     '<button class="u023-opt" type="button" role="radio" aria-checked="false">健康检查</button>'),
    ('<b>Autosave</b><small>Saves every 30 seconds</small>', '<b>后台保活</b><small>锁屏切后台不掉线</small>'),
    ('aria-label="Autosave"', 'aria-label="后台保活"'),
    ('>Turn all off</button>', '>全部关闭</button>'),
    ("mail.textContent = on ? opts[freq].textContent + ' at 8 AM' : 'Off';",
     "mail.textContent = on ? '已选 ' + opts[freq].textContent : '已关闭';"),
    ("mail.textContent = opts[i].textContent + ' at 8 AM';",
     "mail.textContent = '已选 ' + opts[i].textContent;"),
    ("badge.textContent = n ? n + ' on' : 'All off';",
     "badge.textContent = n ? n + ' 开启' : '全部关闭';\n    if (window.__lanSync) window.__lanSync();"),
])

# ---------- #044 FAQ：中文问答 ----------
rep("044", [
    ('<span class="u044-t">Can I cancel anytime?</span>', '<span class="u044-t">要抓包或者装第二个 App 吗？</span>'),
    ('<p>Yes — cancel right from Billing in Settings. You keep access until your next billing date.</p><a href="#">How to cancel <i aria-hidden="true">→</i></a>',
     '<p>都不用。主界面点「一键登录取令牌」，输手机号和短信验证码，令牌自动填好。</p><a href="#download">去下载 <i aria-hidden="true">→</i></a>'),
    ('<span class="u044-t">How many people can I invite?</span>', '<span class="u044-t">同一 Wi-Fi 能用几台设备？</span>'),
    ('<p>The Team plan allows up to 40 people. Added seats apply from your next bill.</p><a href="#">Compare plans <i aria-hidden="true">→</i></a>',
     '<p>电脑、平板、其他手机都能连，数量没有硬限制；手机本机自己用也照常可以。</p><a href="#lan">看地址 <i aria-hidden="true">→</i></a>'),
    ('<span class="u044-t">Where are my files saved?</span>', '<span class="u044-t">文件会写到内部存储吗？</span>'),
    ('<p>Everything saves to its project automatically, and you can restore versions for 30 days.</p><a href="#">About version history <i aria-hidden="true">→</i></a>',
     '<p>不会。只写应用私有目录，卸载时系统整包删除；没有外部存储读写权限。</p><a href="#features">看能力 <i aria-hidden="true">→</i></a>'),
    ('<span class="u044-t">Is there a student discount?</span>', '<span class="u044-t">两个版本能同时装吗？</span>'),
    ('<p>Verify with a school email and get Pro free for a year.</p><a href="#">Verify student status <i aria-hidden="true">→</i></a>',
     '<p>能，包名不同可共存；但两版都占 8787，同时运行会端口冲突，用之前先清掉另一个。</p><a href="#download">看版本 <i aria-hidden="true">→</i></a>'),
    ("it.querySelector('.u044-a a').addEventListener('click', function (e) { e.preventDefault(); });",
     "/* 答案里的链接指向页内锚点 */"),
])

# ---------- #425 CTA：中文文案 + 按钮滚动到下载卡片 ----------
rep("425", [
    ('<h2>Start today,<br>meet shorter tomorrow</h2>', '<h2>装上，点一下，<br>就能用</h2>'),
    ('>Start for free<svg', '>查看下载 <svg'),
    ("  cd.addEventListener('pointermove', function (e) {",
     """  cd.querySelector('.u425-go').addEventListener('click', function () {
    var t = document.getElementById('dl-cards');
    if (t) t.scrollIntoView({ behavior: 'smooth', block: 'center' });
  });
  cd.addEventListener('pointermove', function (e) {"""),
])

TOKENS = open(os.path.join(L, "tokens.css"), encoding="utf-8").read()

def block(eid):
    e = E[eid]
    return f'<div class="slot">{e["markup"]}\n<script>{e["script"]}</script></div>'

licenses = "\n".join(E[k]["license"] for k in ["419", "214", "447", "044", "425", "023"])
element_css = "\n".join(E[k]["css"] for k in ["419", "214", "447", "044", "425", "023"])

PAGE_CSS = r"""
body{margin:0;overflow-x:clip;background:var(--ux-page);color:var(--ux-ink);
  font-family:"Noto Sans CJK SC","PingFang SC","Microsoft YaHei",-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
  -webkit-font-smoothing:antialiased}
.ux{font-family:inherit}
a{color:inherit;text-decoration:none}
.wrap{max-width:1180px;margin:0 auto;padding:0 24px}
header{position:sticky;top:0;z-index:20;backdrop-filter:blur(14px);
  background:var(--ux-glass);border-bottom:1px solid var(--ux-line)}
.nav{display:flex;align-items:center;gap:28px;height:68px}
.brand{display:flex;align-items:center;gap:10px;font-weight:850;font-size:17px;letter-spacing:-.03em}
.brand i{width:26px;height:26px;border-radius:8px;background:var(--ux-grad);display:block}
.nav .links{display:flex;gap:22px;margin-left:auto;font-size:13.5px;font-weight:650;color:var(--ux-ink-2)}
.nav .links a:hover{color:var(--ux-accent)}
.nav .tag{font-size:11px;font-weight:750;padding:5px 10px;border-radius:99px;
  background:var(--ux-accent-soft);color:var(--ux-accent)}
main>section{padding:64px 0;border-bottom:1px solid var(--ux-line)}
.eyebrow{font-size:11px;font-weight:850;letter-spacing:.12em;color:var(--ux-accent)}
h2.sec{margin:8px 0 6px;font-size:34px;font-weight:880;letter-spacing:-.045em}
p.lead{margin:0;color:var(--ux-ink-2);font-size:15px;line-height:1.7;max-width:640px}
.cols{display:grid;grid-template-columns:1fr 1fr;gap:40px;align-items:center;margin-top:34px}
.slot{display:flex;justify-content:center}
.slot>div[class*="u"],.slot>.ux{max-width:100%}
.side h3{font-size:20px;font-weight:800;letter-spacing:-.03em;margin:0 0 12px}
.side p{font-size:14px;line-height:1.8;color:var(--ux-ink-2);margin:0 0 14px}
.klist{list-style:none;padding:0;margin:0;display:grid;gap:10px}
.klist li{display:flex;gap:10px;align-items:flex-start;font-size:14px;color:var(--ux-ink-2);line-height:1.6}
.klist li::before{content:"";flex:none;width:7px;height:7px;margin-top:8px;border-radius:50%;background:var(--ux-accent)}
.note{display:inline-flex;align-items:center;gap:7px;padding:9px 14px;border-radius:12px;
  background:var(--ux-accent-soft);color:var(--ux-accent);font-size:13px;font-weight:700}
.panel{border-radius:22px;background:var(--ux-surface);box-shadow:0 0 0 1px var(--ux-line),0 30px 60px -40px var(--ux-shadow-strong);padding:22px}
.panel h3{margin:0 0 14px;font-size:17px;font-weight:800}
.addr{display:grid;gap:9px;margin:0}
.addr div{display:flex;align-items:center;justify-content:space-between;gap:12px;
  padding:11px 13px;border-radius:11px;background:var(--ux-surface-2);font-size:12.5px}
.addr b{font-weight:700;color:var(--ux-ink-2);white-space:nowrap}
.addr code{font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,monospace;font-size:12px;color:var(--ux-accent);word-break:break-all}
.state{margin-top:14px;font-size:13px;font-weight:700;color:var(--ux-mint)}
.steps{display:grid;gap:12px;counter-reset:s}
.steps>div{display:flex;gap:14px;align-items:flex-start;padding:14px;border-radius:14px;background:var(--ux-surface-2)}
.steps>div::before{counter-increment:s;content:counter(s,decimal-leading-zero);flex:none;
  font-size:12px;font-weight:850;color:var(--ux-accent);padding-top:2px}
.steps b{display:block;font-size:14px;font-weight:750;margin-bottom:3px}
.steps span{font-size:12.5px;color:var(--ux-ink-3);line-height:1.6}
#dl-cards{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-top:28px;scroll-margin-top:90px}
.dl{border-radius:20px;background:var(--ux-surface);box-shadow:0 0 0 1px var(--ux-line);padding:22px}
.dl h3{margin:0 0 6px;font-size:18px;font-weight:820}
.dl p{margin:0 0 14px;font-size:13px;line-height:1.7;color:var(--ux-ink-2)}
.dl .fn{display:inline-block;padding:9px 12px;border-radius:10px;background:var(--ux-surface-2);
  font-family:ui-monospace,Menlo,Consolas,monospace;font-size:11.5px;color:var(--ux-accent);word-break:break-all}
.dl.hi{box-shadow:0 0 0 1.5px var(--ux-accent),0 26px 50px -36px var(--ux-shadow-strong)}
footer{padding:34px 0 48px;color:var(--ux-ink-3);font-size:12.5px;line-height:1.8}
@media (max-width:860px){
  .cols,#dl-cards{grid-template-columns:1fr}
  .nav .links{display:none}
  .nav{gap:12px}
  .brand{font-size:15px}
  .nav .tag{display:none}
  main>section{padding:44px 0}
  h2.sec{font-size:27px}
  .wrap{padding:0 16px}
}
@media (prefers-reduced-motion:reduce){html{scroll-behavior:auto}}
"""

PAGE_JS = r"""<script>
/* 把 #023 的开关状态同步到地址速查卡 */
window.__lanSync = function () {
  var sw = document.querySelector('.u023-sw[data-more]');
  var el = document.getElementById('lan-state');
  if (!sw || !el) return;
  var on = sw.getAttribute('aria-checked') === 'true';
  el.textContent = on ? '当前监听：0.0.0.0:8787 · 局域网已开启'
                      : '当前监听：127.0.0.1:8787 · 仅本机可用';
  el.style.color = on ? 'var(--ux-mint)' : 'var(--ux-warn)';
};
window.__lanSync();
</script>"""

html = f"""<!doctype html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>云盘AI代理 · 局域网版</title>
<meta name="description" content="一个 App，让同一 Wi-Fi 下的电脑、平板和其他手机都能聊 AI">
{licenses}
<style>
{TOKENS}
</style>
<style>
{element_css}
</style>
<style>
{PAGE_CSS}
</style>
</head>
<body>
<header><div class="wrap nav">
  <div class="brand"><i aria-hidden="true"></i>云盘AI代理 · 局域网版</div>
  <span class="tag">基于 mc-loud-proxy</span>
  <nav class="links"><a href="#features">能力</a><a href="#lan">局域网设置</a><a href="#faq">常见问题</a><a href="#download">下载</a></nav>
</div></header>

<main class="wrap">
  <section id="top">
    <div class="cols">
      {block('419')}
      <div class="side slot" style="display:block">
        <span class="eyebrow">THEME</span>
        <h3>整页明暗主题，点一下就切</h3>
        <p>这个开关来自 Lucian 元素库：太阳滚过去变成月亮，天空转夜、云下沉、星星亮起。它同时会切换整页的主题配色。</p>
        <div class="note">↓ 点下面的开关试试</div>
        {block('447')}
      </div>
    </div>
  </section>

  <section id="features">
    <span class="eyebrow">FEATURES</span>
    <h2 class="sec">一个 App，这些都能干</h2>
    <p class="lead">不用抓包、不用粘贴、不用装第二个软件。下面这块 bento 面板里的每一格，鼠标移上去都会播自己的小动画。</p>
    <div class="cols">
      {block('214')}
      <div class="side">
        <ul class="klist">
          <li>一键登录取令牌：手机号 + 短信验证码，令牌自动填好并热更新</li>
          <li>默认监听 0.0.0.0:8787，本机 127.0.0.1 始终可用</li>
          <li>界面显示当前 Wi-Fi IP 与完整地址，可复制、可扫码</li>
          <li>切换 Wi-Fi 自动刷新；非本机调用需 apiKey，回环免密钥</li>
          <li>前台服务 + 唤醒锁，锁屏切后台不掉线</li>
        </ul>
      </div>
    </div>
  </section>

  <section id="lan">
    <span class="eyebrow">LAN SETTINGS</span>
    <h2 class="sec">局域网开关，开着就能连</h2>
    <p class="lead">左边是可交互的设置面板：打开「允许局域网访问」会展开地址选项，页面右侧的地址卡也会跟着变。</p>
    <div class="cols">
      {block('023')}
      <div class="side">
        <div class="panel">
          <h3>地址速查</h3>
          <div class="addr">
            <div><b>本机设置页</b><code>http://127.0.0.1:8787/setup</code></div>
            <div><b>局域网 API</b><code>http://手机IP:8787/v1</code></div>
            <div><b>健康检查</b><code>http://手机IP:8787/health</code></div>
            <div><b>局域网信息</b><code>http://手机IP:8787/lan-info</code></div>
          </div>
          <div class="state" id="lan-state">当前监听：0.0.0.0:8787 · 局域网已开启</div>
        </div>
        <p style="margin-top:14px">聊天客户端的 Base URL 填 <code style="color:var(--ux-accent)">http://手机IP:8787/v1</code>，结尾是 <code>/v1</code>；设了 apiKey 就在 API Key 里填同一个值。</p>
      </div>
    </div>
  </section>

  <section id="faq">
    <span class="eyebrow">FAQ</span>
    <h2 class="sec">常见问题</h2>
    <p class="lead">键盘也能操作：上下方向键移动，回车展开。</p>
    <div class="cols">
      {block('044')}
      <div class="side">
        <h3>三步就能用</h3>
        <div class="steps">
          <div><div><b>装上并一键登录</b><span>打开 App 点「一键登录取令牌」，输手机号和验证码。</span></div></div>
          <div><div><b>把地址发给另一台设备</b><span>复制 API 地址，或点二维码让对方扫一下。</span></div></div>
          <div><div><b>打开客户端开聊</b><span>自定义服务商里填地址，保存后发一句「你好」。</span></div></div>
        </div>
      </div>
    </div>
  </section>

  <section id="download" style="border-bottom:0">
    <span class="eyebrow">DOWNLOAD</span>
    <h2 class="sec">两个版本，随便用哪个</h2>
    <p class="lead">包名不同，可以同时装；但两版都监听 8787，同时运行会端口冲突，切换前先清掉另一个。</p>
    <div style="display:flex;justify-content:center;margin-top:26px">{block('425')}</div>
    <div id="dl-cards">
      <div class="dl hi"><h3>局域网版（推荐）</h3><p>一键登录取令牌、同 Wi-Fi 多设备共享、地址与二维码、后台保活。包名 <code>com.mcloudproxy.lan</code>。</p><span class="fn">云盘AI代理_1.0_局域网版.apk</span></div>
      <div class="dl"><h3>黑色图标版</h3><p>只把原包的系统图标换成了黑底云朵箭头，其余保持原样，仅本机 127.0.0.1 可用。包名 <code>com.mcloudproxy</code>。</p><span class="fn">云盘AI代理_1.0_黑色图标.apk</span></div>
    </div>
  </section>
</main>

<footer class="wrap">
  页面由 lucian-uxui skill 移植的 6 个 Lucian UX/UI Prompt 元素（MIT）搭建，元素代码保留原始 CSS 与许可注释。<br>
  文档与地址仅作说明：实际使用请以 App 界面显示的真实 Wi-Fi IP 与 8787 端口为准。
</footer>

{PAGE_JS}
</body>
</html>
"""
open(OUT, "w", encoding="utf-8").write(html)
print("生成", OUT, os.path.getsize(OUT), "字节")
