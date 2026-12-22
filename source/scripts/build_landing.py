"""把 Lucian 落地页改造成 APK 内置首页（landing.html）。

保留 Lucian 元素原始 CSS / JS / 许可注释，只追加：
  1) 离线二维码库（qrcode-generator, MIT）
  2) 地址速查卡里的复制 / 二维码 / 状态提示
  3) 运行时脚本：接 /lan-info 与 /admin/lan，替换占位地址
"""
import os

W = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work"
SRC = "/workspace/云盘AI代理_落地页.html"
DST = os.path.join(W, "full", "assets", "node", "landing.html")

html = open(SRC, encoding="utf-8").read()
# 内网 http://IP 环境下禁止浏览器去请求 /favicon.ico（会产生 404 控制台错误）
html = html.replace('<title>云盘AI代理 · 局域网版</title>',
                    '<title>云盘AI代理 · 局域网版</title>\n<link rel="icon" href="data:,">', 1)
qr = open(os.path.join(W, "qrcode.js"), encoding="utf-8").read()
assert "</script" not in qr.lower(), "二维码库里含 </script，需转义"

# --- 1) 给地址速查卡的 4 个 <code> 打标记，运行时填真实地址 ---
pairs = [
    ('<div><b>本机设置页</b><code>http://127.0.0.1:8787/setup</code></div>',
     '<div><b>本机设置页</b><code data-addr="0">http://127.0.0.1:8787/setup</code></div>'),
    ('<div><b>局域网 API</b><code>http://手机IP:8787/v1</code></div>',
     '<div><b>局域网 API</b><code data-addr="1">http://手机IP:8787/v1</code></div>'),
    ('<div><b>健康检查</b><code>http://手机IP:8787/health</code></div>',
     '<div><b>健康检查</b><code data-addr="2">http://手机IP:8787/health</code></div>'),
    ('<div><b>局域网信息</b><code>http://手机IP:8787/lan-info</code></div>',
     '<div><b>局域网信息</b><code data-addr="3">http://手机IP:8787/lan-info</code></div>'),
]
for a, b in pairs:
    assert a in html, a
    html = html.replace(a, b, 1)

# --- 2) 地址卡追加真实的复制 / 二维码 / apiKey 提醒 ---
anchor = '<div class="state" id="lan-state">当前监听：0.0.0.0:8787 · 局域网已开启</div>'
assert anchor in html
panel = anchor + """
          <div class="live-qr-wrap">
            <div id="live-qr" aria-hidden="true"></div>
            <div id="live-qr-cap">读取局域网地址…</div>
            <div class="live-acts">
              <button type="button" id="live-copy">复制当前地址</button>
              <a href="/setup">本机设置页</a>
              <a href="/health">服务状态</a>
            </div>
            <div id="live-tip"></div>
            <div id="live-msg" role="status" aria-live="polite"></div>
          </div>"""
html = html.replace(anchor, panel, 1)

# --- 3) 追加样式（不动原有 CSS） ---
extra_css = """
<style>
/* 内置落地页运行时组件 */
.live-qr-wrap{margin-top:16px;padding-top:14px;border-top:1px solid var(--ux-line)}
#live-qr{display:flex;justify-content:center;min-height:0}
#live-qr canvas{width:168px;height:168px;background:#fff;border-radius:12px;padding:0}
#live-qr-cap{font:12px/1.5 ui-monospace,Menlo,monospace;color:var(--ux-ink-2);text-align:center;margin-top:10px;word-break:break-all}
.live-acts{display:flex;flex-wrap:wrap;gap:8px;justify-content:center;margin-top:12px}
.live-acts button,.live-acts a{
  font:13px/1.2 inherit;border:1px solid var(--ux-line-2);border-radius:999px;
  padding:9px 14px;background:var(--ux-surface-2);color:var(--ux-ink);text-decoration:none;cursor:pointer}
.live-acts button:hover,.live-acts a:hover{border-color:var(--ux-accent);color:var(--ux-accent)}
#live-tip{margin-top:12px;font-size:12px;line-height:1.6;color:var(--ux-ink-2)}
#live-msg{margin-top:8px;font-size:12px;line-height:1.5;color:var(--ux-mint);min-height:1.2em;text-align:center}
#live-msg.bad{color:var(--ux-danger)}
</style>
"""
html = html.replace("</head>", extra_css + "</head>", 1)

# --- 4) 二维码库 + 运行时脚本 ---
js = r"""
<script>
/* 局域网版内置首页运行时：只做数据绑定，不改 Lucian 元素代码。
   数据来自 /lan-info（免鉴权、不含凭据），开关写 /admin/lan（仅本机可写）。 */
(function () {
  var S = { host:'0.0.0.0', port:location.port||'8787', lanEnabled:false, ip:'',
            setupUrl:'', apiUrl:'', healthUrl:'', lanInfoUrl:'', localSetupUrl:'',
            apiKeyConfigured:false, mdnsType:'' };
  var cur = 1, BUSY = false, SUPPRESS = false;
  var labels = ['设置页','API 地址','健康检查'];
  function urls(){ return [S.localSetupUrl||('http://127.0.0.1:'+S.port+'/setup'),
                           S.apiUrl, S.healthUrl, S.lanInfoUrl]; }
  function toast(t, bad){
    var m=document.getElementById('live-msg'); if(!m)return;
    m.textContent=t; m.className=bad?'bad':'';
  }
  function fallbackCopy(s, ok){
    try{
      var t=document.createElement('textarea'); t.value=s;
      t.style.cssText='position:fixed;left:-9999px;top:0';
      document.body.appendChild(t); t.focus(); t.select();
      var r=document.execCommand('copy'); document.body.removeChild(t);
      r?ok():toast('复制失败，请长按上方地址手动复制','bad');
    }catch(e){toast('复制失败，请长按上方地址手动复制','bad');}
  }
  function copyText(s,label){
    if(!s||s.indexOf('http')!==0){toast('还没有可用地址（未连 Wi-Fi 或已关闭局域网访问）','bad');return;}
    var ok=function(){toast('已复制 '+label+'：'+s);};
    if(navigator.clipboard&&navigator.clipboard.writeText)
      navigator.clipboard.writeText(s).then(ok,function(){fallbackCopy(s,ok);});
    else fallbackCopy(s,ok);
  }
  function renderQr(){
    var box=document.getElementById('live-qr'),cap=document.getElementById('live-qr-cap');
    if(!box||!cap||typeof qrcode!=='function')return;
    var text=urls()[cur]||'',name=labels[cur]||'地址';
    if(text.indexOf('http')!==0){
      box.innerHTML='';cap.textContent='没有局域网 IP（未连接 Wi-Fi 或已关闭局域网访问）';return;
    }
    cap.textContent='扫一扫 · '+name+'：'+text;
    try{
      var q=qrcode(0,'M'); q.addData(text); q.make();
      var n=q.getModuleCount(),quiet=4,cell=4,size=(n+quiet*2)*cell;
      var c=document.createElement('canvas'); c.width=c.height=size;
      var g=c.getContext('2d'); g.fillStyle='#fff'; g.fillRect(0,0,size,size); g.fillStyle='#16151B';
      for(var r=0;r<n;r++)for(var col=0;col<n;col++)
        if(q.isDark(r,col))g.fillRect((col+quiet)*cell,(r+quiet)*cell,cell,cell);
      box.innerHTML=''; box.appendChild(c);
    }catch(e){box.innerHTML='';cap.textContent='二维码生成失败：'+e.message;}
  }
  function paint(){
    if(SUPPRESS)return;
    var u=urls();
    var opts=document.querySelectorAll('.u023-opt');
    for(var k=0;k<opts.length;k++)if(opts[k].getAttribute('aria-checked')==='true')cur=k;
    document.querySelectorAll('[data-addr]').forEach(function(el){el.textContent=u[+el.getAttribute('data-addr')]||'未检测到地址';});
    document.querySelectorAll('code').forEach(function(el){
      if(el.hasAttribute('data-addr'))return;
      if(el.textContent.indexOf('手机IP')>=0)el.textContent=u[1]||'未检测到 Wi-Fi IP';
    });
    /* #023 面板里写死的端口也跟着真实配置走 */
    document.querySelectorAll('.u023-t small').forEach(function(el){
      if(el.textContent.indexOf('127.0.0.1:8787')>=0)
        el.textContent=el.textContent.replace('127.0.0.1:8787','127.0.0.1:'+S.port);
    });
    var st=document.getElementById('lan-state');
    if(st){
      st.textContent=S.lanEnabled
        ? ('当前监听：'+S.host+':'+S.port+' · 局域网已开启'+(S.ip?(' · Wi-Fi IP '+S.ip):''))
        : ('当前监听：'+S.host+':'+S.port+' · 仅本机可用');
      st.style.color=S.lanEnabled?'var(--ux-mint)':'var(--ux-warn)';
    }
    var tip=document.getElementById('live-tip');
    if(tip)tip.textContent=S.apiKeyConfigured
      ? '已设置 apiKey：其他设备调用 /v1 需在客户端填同一个密钥；本机 127.0.0.1 免密钥。'
      : '未设置 apiKey：同一 Wi-Fi 下任何设备都能直接调用 /v1，建议到本机设置页设一个。';
    renderQr();
  }
  /* 覆盖页面底部的演示同步函数：#023 交互时刷新真实状态，不再显示写死的文案 */
  window.__lanSync = paint;
  function refresh(){
    return fetch('/lan-info',{cache:'no-store'}).then(function(r){return r.json();}).then(function(j){
      if(!j||!j.ok)throw new Error('bad lan-info');
      S.host=j.host||S.host; S.port=j.port||S.port; S.lanEnabled=!!j.lanEnabled;
      S.ip=j.ip||''; S.setupUrl=j.setupUrl||''; S.apiUrl=j.apiUrl||'';
      S.healthUrl=j.healthUrl||''; S.lanInfoUrl=(S.ip?('http://'+S.ip+':'+S.port+'/lan-info'):'');
      S.localSetupUrl=j.localSetupUrl||''; S.apiKeyConfigured=!!j.apiKeyConfigured; S.mdnsType=j.mdnsType||'';
      var sw=document.querySelector('.u023-sw[data-more]');
      if(sw&&(sw.getAttribute('aria-checked')==='true')!==S.lanEnabled){
        BUSY=true; SUPPRESS=true; sw.click(); SUPPRESS=false; BUSY=false;
      }
      paint();
    }).catch(function(){paint();});
  }
  /* #023 的单选 = 选中要复制/扫码的地址；点选项即复制 */
  Array.prototype.slice.call(document.querySelectorAll('.u023-opt')).forEach(function(o,i){
    o.addEventListener('click',function(){cur=i;copyText(urls()[i],o.textContent);paint();});
  });
  var cp=document.getElementById('live-copy');
  if(cp)cp.addEventListener('click',function(){copyText(urls()[cur],labels[cur]||'地址');});
  /* 「允许局域网访问」开关接真实 /admin/lan；非本机写入会 403，回滚并提示 */
  var lanSw=document.querySelector('.u023-sw[data-more]');
  if(lanSw)lanSw.addEventListener('click',function(){
    if(BUSY)return;
    var want=lanSw.getAttribute('aria-checked')==='true';
    BUSY=true;
    fetch('/admin/lan',{method:'POST',headers:{'content-type':'application/json'},
                        body:JSON.stringify({enabled:want})})
      .then(function(r){return r.json().then(function(j){return {ok:r.ok,j:j};});})
      .then(function(x){
        if(!x.ok){
          SUPPRESS=true; lanSw.click(); SUPPRESS=false;
          toast('只有手机本机可切换，请到 127.0.0.1:'+S.port+'/setup 设置页操作','bad');
        }else{
          toast(want?'局域网访问已开启':'已收回为仅本机');
          setTimeout(refresh,700);
        }
        BUSY=false;
      })
      .catch(function(){
        SUPPRESS=true; lanSw.click(); SUPPRESS=false;
        toast('切换失败，服务暂时不可用','bad'); BUSY=false;
      });
  });
  refresh();
  setInterval(refresh,6000);
  document.addEventListener('visibilitychange',function(){if(!document.hidden)refresh();});
})();
</script>
"""
html = html.replace("</body>", "<script>\n" + qr + "\n</script>\n" + js + "</body>", 1)

# footer 说明
html = html.replace(
    "文档与地址仅作说明：实际使用请以 App 界面显示的真实 Wi-Fi IP 与 8787 端口为准。",
    "本页由 App 内置的 Node 服务提供（/），地址与状态取自 /lan-info；实际使用请以 App 界面显示的真实 Wi-Fi IP 与 8787 端口为准。",
    1)

os.makedirs(os.path.dirname(DST), exist_ok=True)
open(DST, "w", encoding="utf-8").write(html)
print("landing.html:", os.path.getsize(DST), "bytes")
print("data-addr:", html.count('data-addr='), "qr-lib:", '</script>' in qr)
