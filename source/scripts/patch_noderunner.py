"""让 NodeRunner 把 landing.html 也复制进私有工作目录，并强制刷新 bundle 版本。

原因：App 跑的是 /data/data/<pkg>/files/mc-loud-proxy/ 下的 server.mjs，
覆盖安装时若 .bundle-version 与 assets/node/version.txt 相同就不会覆盖旧文件，
所以新版 server.mjs 与新增的 landing.html 都到不了手机上（/ 返回 404）。
"""
W = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1da1-262e2e73e000/work"
F = W + "/full/smali_classes2/com/mcloudproxy/lan/NodeRunner.smali"
s = open(F, encoding="utf-8").read()

old = '''    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;'''
new = '''    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;'''
assert s.count(old) == 1
s = s.replace(old, new, 1)

old2 = '''    const/4 v2, 0x2

    const-string v4, "package.json"

    aput-object v4, v1, v2
'''
new2 = old2 + '''
    const/4 v2, 0x3

    const-string v4, "landing.html"

    aput-object v4, v1, v2
'''
assert s.count(old2) == 1
s = s.replace(old2, new2, 1)
open(F, "w", encoding="utf-8").write(s)

# 强制 bundle 版本变化 → prepareWorkDir 会覆盖复制全部 4 个文件
open(W + "/full/assets/node/version.txt", "w", encoding="utf-8").write("1.7.2-apk3-lan\n")
print("files 数组已扩为 4 项，version.txt -> 1.7.2-apk3-lan")
