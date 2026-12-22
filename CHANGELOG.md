# 更新记录

## v1.0 — 局域网版

基于 `云盘AI代理_1.0.zip` 内的 APK 修改，包名 `com.mcloudproxy.lan`，与黑色图标版 `com.mcloudproxy` 同签名、可同时安装。

### 局域网访问

- 默认监听 `0.0.0.0:8787`，App 内可切回仅本机 `127.0.0.1`
- 页面显示 Wi-Fi IP、`http://IP:8787/setup`、`/v1`、`/health`，支持一键复制与二维码
- 新增 `apiKey` 校验保护非回环调用（本机 `127.0.0.1` 免密钥），mDNS 发现 `_mcloud-proxy._tcp`
- 前台服务 + WakeLock 保活，新增网络状态、Wi-Fi 状态、通知、电池优化白名单权限

### 令牌与登录

- 一键登录取令牌（内置 TokenCatcher 流程），自动写回 `config.json`
- 令牌管理、Basic / JSON 导入与导出

### 界面与交互

- 单一 WebView 整合页：状态、按钮、设置项在同一滚动页面，打开即显示；状态栏不遮挡内容
- 沿用 Lucian UX/UI 组件样式与深色 token，支持昼夜切换；取消独立的「设置页」按钮
- 顶部控制台卡片仅在 App 内显示，外部浏览器访问 `/setup` 时自动隐藏

### 稳定性

- 通过 `com.mcloudproxy.NodeRunner` 桥接类解决改包名后 JNI 符号写死旧包名的问题
- `/setup/state` 首次请求失败自动重试，`/health` 成功后补刷状态，修复启动竞态导致的「状态读取失败 / 网络请求失败」
- 资源版本戳 `1.7.2-apk7-state-retry`，覆盖安装后强制刷新私有目录中的内置资源

### 仓库内容

- 只收录源码（`source/apktool/`、`source/java/`、`source/scripts/`）、说明文档与构建脚本
- 成品 APK 通过 [Release](https://github.com/gaoshang1004-prog/mcloud-proxy-lan/releases/tag/v1.0) 分发；教程视频、截图与落地页不入库
