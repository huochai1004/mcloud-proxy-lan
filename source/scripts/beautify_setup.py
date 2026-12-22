# -*- coding: utf-8 -*-
"""把 Lucian UX/UI 组件沿用进 /setup 设置页。

做法：只替换 <style> 段与页面头部的装饰标记，所有 id / 类名 / 业务逻辑脚本保持原样。
引入 tokens.css（全量 --ux-* 主题）、#447 昼夜开关组件、#419 pill 徽标组件，
再写一层「映射层」把原有的标签/类名接到 --ux-* token 上。
"""
import re

W = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work"
L = W + "/lucian"
F = W + "/full/assets/node/setup.html"
s = open(F, encoding="utf-8").read()

tokens = open(L + "/tokens.css", encoding="utf-8").read()

el447 = open(L + "/elements.txt/lucian-447.html", encoding="utf-8").read()
css447 = re.search(r"<style>(.*?)</style>", el447, re.S).group(1)
markup447 = el447[el447.index("</style>") + len("</style>"):el447.index("<script>")].strip()

el419 = open(L + "/elements.txt/lucian-419.html", encoding="utf-8").read()
css419_all = re.search(r"<style>(.*?)</style>", el419, re.S).group(1)
css419 = "\n".join(x for x in css419_all.splitlines()
                   if x.startswith(".u419-pill") or "@keyframes u419-up" in x)

MAPPING = r"""
/* ====== 映射层：原有 mcloud 设置页的标签/类名 → Lucian --ux-* 主题 ====== */
*,*::before,*::after{box-sizing:border-box}
body{
  position:relative;margin:0;padding:20px 16px 52px;
  font:15px/1.65 -apple-system,BlinkMacSystemFont,"PingFang SC","Noto Sans CJK SC","Microsoft YaHei",sans-serif;
  background:var(--ux-page);color:var(--ux-ink);
  -webkit-font-smoothing:antialiased;letter-spacing:-.01em;
  -webkit-tap-highlight-color:transparent;
}
body::before{
  content:"";position:absolute;left:0;right:0;top:0;height:220px;pointer-events:none;
  background:radial-gradient(420px 180px at 12% -8%,var(--ux-accent-soft),transparent 70%),
             radial-gradient(360px 160px at 92% -4%,rgba(45,143,224,.10),transparent 70%);
}
h1{position:relative;font-size:23px;font-weight:800;letter-spacing:-.035em;margin:10px 0 2px;padding-right:92px}
.sub{color:var(--ux-ink-3);font-size:12.5px}
.card{
  position:relative;background:var(--ux-surface);
  border:1px solid var(--ux-line);border-radius:18px;
  padding:18px 16px;margin:14px 0;
  box-shadow:0 1px 2px var(--ux-shadow),0 18px 40px -30px var(--ux-shadow-strong);
  transition:border-color .3s var(--ux-ease),box-shadow .3s var(--ux-ease);
}
.card:hover{border-color:var(--ux-line-2)}
.card h2{font-size:15.5px;font-weight:750;letter-spacing:-.02em;margin:0 0 10px;display:flex;align-items:center;gap:8px}
.card h2::before{content:"";width:4px;height:15px;border-radius:4px;background:var(--ux-grad);flex:none}
label{display:block;font-size:12.5px;font-weight:600;color:var(--ux-ink-2);margin:12px 0 5px}
input,select,textarea{
  width:100%;padding:11px 13px;border-radius:12px;
  border:1px solid var(--ux-line-2);
  background:var(--ux-surface-2);color:var(--ux-ink);
  font:13px/1.5 ui-monospace,SFMono-Regular,Menlo,monospace;
  outline:none;transition:border-color .25s var(--ux-ease),box-shadow .25s var(--ux-ease),background-color .25s;
}
input:focus,select:focus,textarea:focus{
  border-color:var(--ux-accent);box-shadow:0 0 0 3px var(--ux-accent-soft);background:var(--ux-surface);
}
textarea{min-height:104px;resize:vertical}
input[type=checkbox]{accent-color:var(--ux-accent);width:auto;vertical-align:middle}
button{
  padding:11px 15px;border:1px solid transparent;border-radius:12px;
  background:var(--ux-accent);color:var(--ux-accent-ink);
  font-size:13.5px;font-weight:750;letter-spacing:-.01em;
  box-shadow:0 8px 20px -10px var(--ux-accent),inset 0 1px 0 rgba(255,255,255,.18);
  transition:transform .4s var(--ux-spring),box-shadow .3s var(--ux-ease),background-color .25s,color .25s,border-color .25s;
}
button:hover{transform:translateY(-1px);box-shadow:0 12px 26px -10px var(--ux-accent),inset 0 1px 0 rgba(255,255,255,.18)}
button:active{transform:scale(.96);transition-duration:.1s}
button.ghost{background:var(--ux-surface-2);color:var(--ux-ink-2);border-color:var(--ux-line-2);box-shadow:none}
button.ghost:hover{color:var(--ux-ink);border-color:var(--ux-accent);background:var(--ux-accent-soft);box-shadow:none}
button:focus-visible,input:focus-visible,select:focus-visible,textarea:focus-visible{outline:2px solid var(--ux-accent);outline-offset:2px}
.row{display:flex;gap:8px;flex-wrap:wrap;margin-top:12px}
.row>button{flex:1 1 auto}
.chips{position:relative;display:flex;gap:8px;flex-wrap:wrap;margin:14px 0 4px}
.chip{background:var(--ux-surface);border:1px solid var(--ux-line);border-radius:999px;padding:5px 12px;font-size:11.5px;color:var(--ux-ink-3);box-shadow:0 1px 2px var(--ux-shadow)}
.chip b{color:var(--ux-ink);font-weight:700}
#msg{min-height:22px;margin-top:12px;font-size:12.5px;font-family:ui-monospace,Menlo,monospace;white-space:pre-wrap;color:var(--ux-ink-2)}
.ok{color:var(--ux-mint)}.bad{color:var(--ux-danger)}.warn{color:var(--ux-warn)}
.mrow{display:flex;justify-content:space-between;gap:10px;padding:8px 2px;border-bottom:1px solid var(--ux-line);font:12.5px/1.5 ui-monospace,Menlo,monospace}
.mrow:last-child{border-bottom:0}
.cur{color:var(--ux-mint);font-weight:700}
.foot{margin-top:22px;font-size:12px;color:var(--ux-ink-3);line-height:1.7}
.foot code{padding:2px 6px;border-radius:6px;background:var(--ux-surface-2);border:1px solid var(--ux-line);color:var(--ux-ink-2)}
a{color:var(--ux-accent);text-decoration:none}
a:hover{text-decoration:underline}
.lan-line{display:flex;align-items:center;gap:8px;margin:9px 0;font:12.5px/1.4 ui-monospace,Menlo,monospace;word-break:break-all}
.lan-line span{flex:1;color:var(--ux-ink);background:var(--ux-surface-2);border:1px solid var(--ux-line-2);border-radius:11px;padding:10px 11px}
.lan-line button{flex:0 0 auto;font-size:12.5px;padding:10px 12px}
#lan-warn.warnbox{background:rgba(214,115,30,.10);border:1px solid rgba(214,115,30,.36);color:var(--ux-warn);border-radius:12px;padding:10px 12px;margin-top:10px;font-size:12.5px}
#lan-warn.okbox{background:rgba(17,156,114,.10);border:1px solid rgba(17,156,114,.36);color:var(--ux-mint);border-radius:12px;padding:10px 12px;margin-top:10px;font-size:12.5px}
#qr canvas{background:#fff;border-radius:12px;margin-top:8px;box-shadow:0 8px 26px -12px var(--ux-shadow-strong)}
/* 头部装饰：#419 pill 与 #447 昼夜开关 */
.ux-pill-row{position:relative;margin-bottom:2px}
.u419-pill b{background:var(--ux-grad)}
.ux-theme{position:absolute;right:16px;top:20px;width:78px;height:32px;z-index:2}
.ux-theme .u447{position:absolute;right:0;top:0;width:176px;height:74px;display:grid;place-items:center;transform:scale(.42);transform-origin:top right}
@media (max-width:380px){body{padding:16px 12px 44px}.ux-theme{right:12px;top:16px}.card{padding:15px 13px}}
"""

LICENSE = """<!-- Lucian UX/UI Prompt #447 · MIT License (c) 2026 Seokwoooo · https://lucianlabs.dev/uxui-prompt/#447 -->
<!-- Lucian UX/UI Prompt #419 · MIT License (c) 2026 Seokwoooo · https://lucianlabs.dev/uxui-prompt/#419 -->
"""
new_style = ("<style>\n" + tokens + "\n" + css447 + "\n" + css419
             + "\n" + MAPPING + "\n</style>")

# 1) 替换 head 里的 <style> 段
assert s.count("<style>") == 1
s = re.sub(r"<style>.*?</style>", lambda m: new_style, s, count=1, flags=re.S)

# 2) 头部：显式 <html> + pill 徽标 + #447 开关
head_old = '''<!doctype html><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>mcloud 设置</title>'''
head_new = '''<!doctype html>
<html lang="zh-CN" data-theme="dark">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>mcloud 设置</title>''' + LICENSE
assert s.count(head_old) == 1
s = s.replace(head_old, head_new, 1)

body_old = '''<h1>mcloud 设置</h1>
<div class="sub" id="ver">读取状态…</div>
<div class="chips" id="chips"></div>'''
body_new = '''<div class="ux-deco ux-pill-row"><a class="u419-pill" href="#lan-card"><b>LAN</b><span>局域网版 · 本地代理控制台</span><svg viewBox="0 0 10 10" aria-hidden="true"><path d="M3.5 2 6.5 5l-3 3"/></svg></a></div>
<div class="ux-deco ux-theme">''' + markup447 + '''</div>
<h1>mcloud 设置</h1>
<div class="sub" id="ver">读取状态…</div>
<div class="chips" id="chips"></div>'''
assert s.count(body_old) == 1
s = s.replace(body_old, body_new, 1)

# 3) ?qr=1 干净二维码页：装饰元素隐藏（不动业务逻辑）
qr_old = "var st=document.createElement('style');st.textContent='body{padding:18px 14px}"
assert s.count(qr_old) == 1
s = s.replace(qr_old, "var st=document.createElement('style');st.textContent='.ux-deco{display:none!important}body{padding:18px 14px}", 1)

# 4) 末尾：#447 昼夜开关接管 <html data-theme>
theme_js = '''
<script>
/* #447 昼夜开关：把组件的 aria-checked 接到 <html data-theme>，与 --ux-* 主题联动 */
(function(){
  var b=document.querySelector('.u447-b'); if(!b) return;
  var root=document.documentElement;
  b.setAttribute('aria-checked', root.getAttribute('data-theme')!=='light' ? 'true' : 'false');
  b.addEventListener('click',function(){
    var dark=b.getAttribute('aria-checked')!=='true';
    b.setAttribute('aria-checked',String(dark));
    root.setAttribute('data-theme',dark?'dark':'light');
    root.style.colorScheme=dark?'dark':'light';
  });
})();
</script>
</html>
'''
s = s.rstrip() + "\n" + theme_js
open(F, "w", encoding="utf-8").write(s)
print("setup.html 已套用 Lucian 组件样式，字节数:", len(s.encode("utf-8")))
