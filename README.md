# 云盘AI代理 · 局域网版

把 **云盘AI代理 1.0** 改造成可在局域网使用的 OpenAI 兼容代理：手机上运行服务，同一 Wi-Fi 下的电脑或其他手机把 Base URL 指向手机 IP，就能直接调用 `/v1` 接口。

本项目是**修改版分发**。原始项目为 `mc-loud-proxy`，原始安装包为 `云盘AI代理_1.0.zip` 内的 APK；本仓库只收录源码与文档，成品 APK 通过 Release 分发，不含教程视频、截图和落地页网页。

## 能干嘛

- 默认监听 `0.0.0.0:8787`，App 内开关可切回仅本机 `127.0.0.1`
- 界面直接显示 Wi-Fi IP、`http://IP:8787/setup`、`/v1`、`/health`，支持一键复制和二维码
- 「一键登录取令牌」自动完成登录并写回令牌，另有令牌管理 / 导出
- 单一整合界面：状态、按钮、设置项在同一个页面，打开即显示
- apiKey 保护非回环调用，本机 `127.0.0.1` 免密钥
- mDNS 发现（`_mcloud-proxy._tcp`）、前台服务 + WakeLock 保活

## 下载与安装

**[下载局域网版 APK（v1.0 Release）](https://github.com/gaoshang1004-prog/mcloud-proxy-lan/releases/download/v1.0/mcloud-proxy-lan-v1.0.apk)**（约 64 MB；仓库只收录源码，成品 APK 通过 Release 分发）

| 项 | 值 |
|---|---|
| 包名 | `com.mcloudproxy.lan` |
| 应用名 | 云盘AI代理·局域网 |
| 版本 | 1.0（内置资源戳 `1.7.2-apk7-state-retry`） |
| 系统要求 | Android 7.0+（minSdk 24，targetSdk 35） |

同签名可直接覆盖安装；**装完请彻底退出 App 再打开**，让内置资源刷新到最新版本。

## 客户端该填什么

| 填的项 | 值 |
|---|---|
| Base URL | `http://手机IP:8787/v1` |
| API Key | 在设置页「访问密钥 apiKey」里自己设的值；本机 `127.0.0.1` 调用可留空 |
| Model | 设置页「默认模型」下拉里选的，例如 `huoshan_deepseek_v4_1_flash`；可先点「刷新」拉上游模型列表 |

三步走：手机装 APK → 打开 App 点「一键登录取令牌」→ 客户端按上表填三项。设置页的「局域网 API / Base URL」一栏会直接给出可复制的完整地址。

> 开启局域网访问时建议设置 apiKey，否则同一网段任何设备都能调用 `/v1` 消耗额度。

## 界面说明

顶部控制台卡片（状态、重启/停止代理、一键登录、令牌管理等）**仅在 App 内显示**；其他设备用浏览器打开 `http://手机IP:8787/setup` 时该卡片自动隐藏，仍是纯设置页。

## 两个版本的区别

| | 黑色图标版 | 局域网版（本仓库） |
|---|---|---|
| 包名 | `com.mcloudproxy` | `com.mcloudproxy.lan` |
| 图标 | 换成黑色 mipmap 图标 | 沿用原图标 |
| 监听 | `127.0.0.1:8787` | 默认 `0.0.0.0:8787`，可开关 |
| 界面 | 原生界面 | 整合为单一 WebView 页面，Lucian 组件风格 |
| 局域网信息 / 二维码 / 复制 | 无 | 有 |
| 一键登录取令牌 / 令牌管理导出 | 无 | 有 |
| apiKey、mDNS、前台保活 | 无 | 有 |
| 权限 | INTERNET、前台服务 | 另加 ACCESS_WIFI_STATE、ACCESS_NETWORK_STATE、POST_NOTIFICATIONS、WAKE_LOCK、REQUEST_IGNORE_BATTERY_OPTIMIZATIONS |
| 本仓库是否收录 | **否** | 是 |

两版使用同一签名证书、包名不同，可同时安装；但都监听 8787 端口，**同时运行会端口冲突（EADDRINUSE）**，一次只开一个。

## 源码与构建

完整源码在 [`source/`](source/) 目录：

| 路径 | 内容 |
|---|---|
| `source/apktool/` | apktool 工程：`AndroidManifest.xml`、`res/`、`smali/`、`smali_classes2/`、`smali_classes3/`、`assets/node/server.mjs` 与 `setup.html`、`assets/app.html` |
| `source/java/` | 新增/改写的 Java 源码：`LanUi`、`TokenLogin`、`AppBridge`、`AppWebViewClient`、`ScrollBridge`（经 `javac --release 8` + `d8` + `baksmali` 生成 `classes3` smali） |
| `source/scripts/` | 构建与界面改造脚本、Lucian 组件样式 token 与原始组件素材 |
| `build.sh` | 一键重建脚本（提取 so → 回编译 → 对齐 → 签名验证） |
| `CHANGELOG.md` / `DISCLAIMER.md` | 改动记录与使用/免责声明 |

重建步骤：

```bash
./build.sh <基础APK路径> <keystore路径> [输出APK路径]
```

脚本会自动从基础 APK 提取 `lib/arm64-v8a/` 下的 `libnode.so`、`libc++_shared.so`、`libnative-lib.so`，再调用 `apktool`、`zipalign`、`apksigner`；需设置 `APKTOOL_JAR` 与 `ANDROID_HOME`（或 `ZIPALIGN` / `APKSIGNER`）。

仓库不含 `lib/*.so`（约 63 MB 第三方二进制，可从 APK 提取）与签名私钥 `debug.keystore`。覆盖安装需沿用与已安装版本相同的签名证书；改动 `assets/node/` 里的前端资源后要递增 `assets/node/version.txt`，否则 App 不会刷新私有目录中的旧文件。

## 技术说明

- 数据只写入应用私有目录 `/data/data/<包名>/files/mc-loud-proxy/`（`config.json`、`server.log`、`sessions.json`、`lan-mode.txt` 等），**不申请外部存储权限**，也不会在内部存储根目录建文件
- 服务由内置 Node 运行时执行 `assets/node/server.mjs`，页面为 `assets/app.html` / `assets/node/setup.html`
- 主要接口：`/health`、`/lan-info`、`/setup/state`、`/setup/config`、`/admin/lan`、`/v1/models`、`/v1/chat/completions`
- 界面样式沿用 [Lucian UX/UI Prompt](https://lucianlabs.dev/uxui-prompt) 的组件与深色 token，含昼夜切换开关
- 使用 debug 证书签名（v2/v3），仅适合自用

## 免责声明

详见 [DISCLAIMER.md](DISCLAIMER.md)：仅用于个人学习与研究，非官方发布；登录令牌、apiKey 均为敏感凭据，请勿分享或提交到仓库。
