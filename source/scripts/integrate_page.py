#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""把上方原生控制台并入设置页，生成一个整合页；产出 assets/app.html 与 assets/node/setup.html。"""
import io, os

W = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work"
SRC = os.path.join(W, "full/assets/node/setup.html")
s = io.open(SRC, encoding="utf-8").read()

# --- 1) 追加控制台专用样式（复用 --ux-* token） ---
css_anchor = "</style>"
css = """
/* 整合页控制台：上方原生控件区已并入本页 */
#app-console{margin-top:14px}
.console-head{display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.console-pill{background:var(--ux-accent-soft);color:var(--ux-accent);border:1px solid var(--ux-line);border-radius:999px;padding:5px 11px;font-size:10.5px;font-weight:800;letter-spacing:.02em}
.console-state{font-size:14px;font-weight:750;color:var(--ux-mint)}
#app-detail{margin-top:6px;font-family:ui-monospace,SFMono-Regular,Menlo,monospace;font-size:11.5px;line-height:1.6;word-break:break-all}
#app-console .row>button{min-width:0}
"""
assert css_anchor in s
s = s.replace(css_anchor, css + css_anchor, 1)

# --- 2) 标题 + 控制台卡片（仅 App 内显示；不含「设置页」按钮） ---
old_title = "<h1>mcloud 设置</h1>"
console = """<h1>云盘AI代理 · 局域网版</h1>
<div class="card" id="app-console" style="display:none">
  <div class="console-head">
    <span class="console-pill">LAN · 局域网版控制台</span>
    <span class="console-state" id="app-state">代理状态：启动中…</span>
  </div>
  <div class="sub" id="app-detail">正在启动本地代理服务…</div>
  <div class="row">
    <button class="ghost" data-act="paste">粘贴令牌</button>
    <button class="ghost" data-act="restart">重启代理</button>
    <button class="ghost" data-act="stop">停止代理</button>
    <button class="ghost" data-act="logs">错误日志</button>
    <button class="ghost" data-act="battery">电池优化</button>
    <button class="ghost" data-act="help">使用说明</button>
  </div>
  <div class="row">
    <button data-act="login">一键登录取令牌</button>
    <button data-act="token">令牌管理 / 导出</button>
  </div>
</div>"""
assert old_title in s, "h1 锚点未找到"
s = s.replace(old_title, console, 1)

# --- 3) 去掉高度上报脚本：整合后 WebView 自己滚动，不再有外层 ScrollView ---
old_bridge = """<script>
/* 上报页面内容高度：主 WebView 高度跟随内容，与上方原生区域共用一个滚动容器 */
(function(){
  try {
    var last = 0;
    function report(){
      var h = Math.max(document.documentElement.scrollHeight, document.body.scrollHeight);
      if (Math.abs(h - last) > 3) {
        last = h;
        if (window.mcloudScroll) window.mcloudScroll.resize(h);
      }
    }
    if (window.ResizeObserver) new ResizeObserver(report).observe(document.documentElement);
    window.addEventListener('load', report);
    setInterval(report, 700);
    report();
  } catch (e) {}
})();
</script>
"""
assert old_bridge in s, "高度上报脚本未找到"
s = s.replace(old_bridge, "", 1)

# --- 4) 桥接脚本：只有 App 内 WebView（存在 mcloudApp）才显示控制台并绑定按钮 ---
tail = "</html>"
bridge_js = """<script>
/* 整合页：仅在 App 内 WebView（存在 mcloudApp 桥）时显示原生操作台并轮询状态 */
(function(){
  try{
    if(typeof mcloudApp==='undefined')return;
    var box=document.getElementById('app-console'); if(!box)return;
    box.style.display='';
    var btns=box.querySelectorAll('[data-act]');
    for(var i=0;i<btns.length;i++){
      btns[i].addEventListener('click',function(){
        try{mcloudApp.action(this.getAttribute('data-act'));}
        catch(e){if(typeof msg==='function')msg('操作失败：'+e.message,'bad');}
      });
    }
    var st=document.getElementById('app-state'),dt=document.getElementById('app-detail');
    function tick(){
      fetch('/health').then(function(r){return r.json();}).then(function(j){
        st.textContent='代理状态：运行中';
        st.style.color='var(--ux-mint)';
        var ips=j.lanIps||[];
        dt.textContent='本机 '+(j.apiUrl||'http://127.0.0.1:8787/v1')
          +(j.lanEnabled&&ips.length?(' · 局域网 http://'+ips[0]+':8787/v1'):'');
      }).catch(function(){
        st.textContent='代理状态：启动中…';
        st.style.color='var(--ux-warn)';
        dt.textContent='正在启动本地代理服务…';
      });
      setTimeout(tick,3000);
    }
    tick();
  }catch(e){}
})();
</script>
"""
assert tail in s
s = s.replace(tail, bridge_js + tail, 1)

# --- 5) 输出两份：App 本地拦截用 + 服务端 /setup 用 ---
for p in [os.path.join(W, "full/assets/app.html"), SRC]:
    io.open(p, "w", encoding="utf-8").write(s)
    print("写出", p, len(s.encode("utf-8")), "bytes")

# --- 6) 刷新 bundle 版本戳，强制覆盖安装时更新私有目录里的 setup.html ---
io.open(os.path.join(W, "full/assets/node/version.txt"), "w", encoding="utf-8").write("1.7.2-apk6-integrated")
print("version:", io.open(os.path.join(W, "full/assets/node/version.txt"), encoding="utf-8").read())
