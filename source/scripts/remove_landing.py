# -*- coding: utf-8 -*-
"""撤掉内置落地页首页入口：恢复 GET / 为健康页，复制清单回到 3 个文件，刷新版本戳。"""
W = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work"

# ---------- server.mjs ----------
F = W + "/full/assets/node/server.mjs"
s = open(F, encoding="utf-8", newline="").read()
nl = "\r\n" if "\r\n" in s else "\n"

def block(text):
    """转成文件实际换行符"""
    return text.replace("\n", nl)

old_def = block('''/**
 * 【局域网版·内置落地页】根路径 / 与 /landing 返回使用说明页（Lucian UX/UI 元素）。
 * 页面内的地址、开关状态、二维码由浏览器端请求 /lan-info 与 /admin/lan 实时获取，
 * 不嵌入任何凭据。与 setup.html 一样启动时读一次并缓存；文件缺失时回退到 /health JSON。
 */
const LANDING_HTML = (() => {
  try {
    return fs.readFileSync(path.join(__dirname, 'landing.html'), 'utf8');
  } catch {
    return '';
  }
})();

''')
assert s.count(old_def) == 1, "LANDING_HTML 定义未唯一匹配"
s = s.replace(old_def, "", 1)

old_route = block('''    // 【局域网版】GET / 与 /landing 直接给内置落地页，同一 Wi-Fi 的设备打开手机 IP 就能看到。
    // 只响应 GET/HEAD：POST / 要留给下面的对话别名（ChatBox 把用户填的 host 原样当端点）。
    if ((p === '/' || p === '/landing') && (req.method === 'GET' || req.method === 'HEAD') && LANDING_HTML) {
      res.writeHead(200, { 'content-type': 'text/html; charset=utf-8', 'cache-control': 'no-store' });
      return res.end(LANDING_HTML);
    }
    // /health 仍是 JSON 探活（脚本、监控与 App 都依赖它，不能改成 HTML）。
    if (p === '/health' && (req.method === 'GET' || req.method === 'HEAD')) {''')
new_route = block('''    // GET / 与 /health 都是 JSON 探活（脚本、监控与 App 都依赖它，不能改成 HTML）。
    // POST / 留给下面的对话别名（ChatBox 把用户填的 host 原样当端点）。
    if ((p === '/health' || p === '/') && (req.method === 'GET' || req.method === 'HEAD')) {''')
assert s.count(old_route) == 1, "根路由块未唯一匹配"
s = s.replace(old_route, new_route, 1)
open(F, "w", encoding="utf-8", newline="").write(s)
print("server.mjs: 已撤掉 LANDING_HTML 与 /landing，GET / 恢复健康页 JSON")

# ---------- NodeRunner.smali ----------
F2 = W + "/full/smali_classes2/com/mcloudproxy/lan/NodeRunner.smali"
t = open(F2, encoding="utf-8").read()
old = '''    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;'''
assert t.count(old) == 1
t = t.replace(old, '''    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;''', 1)
old2 = '''
    const/4 v2, 0x3

    const-string v4, "landing.html"

    aput-object v4, v1, v2
'''
assert t.count(old2) == 1, "landing.html 数组项未唯一匹配"
t = t.replace(old2, "", 1)
open(F2, "w", encoding="utf-8").write(t)
print("NodeRunner.smali: files 数组恢复为 3 项")

# ---------- 版本戳 + 删除 landing.html ----------
open(W + "/full/assets/node/version.txt", "w", encoding="utf-8").write("1.7.2-apk4-lan-ui\n")
import os
p = W + "/full/assets/node/landing.html"
if os.path.exists(p):
    os.remove(p)
    print("已删除 assets/node/landing.html")
print("version.txt -> 1.7.2-apk4-lan-ui")
