# pokeAFK 通用登陆器 · 下载与发布

> 本仓库仅用于发布 **pokeAFK 通用登陆器** 的编译产物、校验和与使用说明，不包含源码。
> 下载页（推荐给新用户）：**https://gust2020ccc.github.io/pokeafk-releases/**

## 直接下载（最新版）

| 平台 | 下载 | 说明 |
| --- | --- | --- |
| Windows 10/11 (x64) | [pokeAFK-Launcher-Windows-x64.exe](https://github.com/gust2020ccc/pokeafk-releases/releases/latest/download/pokeAFK-Launcher-Windows-x64.exe) | 双击运行；SmartScreen 提示时点「更多信息 → 仍要运行」 |
| macOS (Apple Silicon) | [pokeAFK-Launcher-macOS-arm64.app.zip](https://github.com/gust2020ccc/pokeafk-releases/releases/latest/download/pokeAFK-Launcher-macOS-arm64.app.zip) | 解压后把 `pokeAFK 登陆器.app` 拖入「应用程序」；之后在聚焦搜索（⌘Space）输入 `pokeAFK 登陆器` 回车启动。首次若提示未验证开发者：右键 → 打开 |
| Linux (x64) | [pokeAFK-Launcher-Linux-x64.tar.gz](https://github.com/gust2020ccc/pokeafk-releases/releases/latest/download/pokeAFK-Launcher-Linux-x64.tar.gz) | 解压后 `chmod +x` 运行 |
| 校验和 | [SHA256SUMS.txt](https://github.com/gust2020ccc/pokeafk-releases/releases/latest/download/SHA256SUMS.txt) | 下载后建议核对 |
| 更新清单（给自动更新用） | [latest.json](https://github.com/gust2020ccc/pokeafk-releases/releases/latest/download/latest.json) | 版本/下载地址/SHA-256 |

> 仅从本仓库 Releases 或 GitHub Pages 下载页下载；不要用来路不明的转载文件。

## 一行命令安装（进阶用户）

macOS（Apple Silicon）/ Linux（x64）：

```bash
curl -fsSL https://raw.githubusercontent.com/gust2020ccc/pokeafk-releases/main/install.sh | sh
```

Windows（PowerShell）：

```powershell
irm https://raw.githubusercontent.com/gust2020ccc/pokeafk-releases/main/install.ps1 | iex
```

脚本会下载对应平台产物、用 `SHA256SUMS.txt` 校验：macOS 会安装 `pokeAFK 登陆器.app` 到 `/Applications`（无权限时 `~/Applications`）并刷新 Spotlight；Linux 安装到 `~/.local/bin/pokeAFK-Launcher`（可用 `POKEAFK_INSTALL_DIR` 自定义）；Windows 见 `install.ps1`。

## 快速开始

1. 下载并运行对应平台程序（单文件、无外部依赖）。
2. 程序会在本机启动管理页并自动打开浏览器（默认自动选空闲端口）。
3. 在「账号管理」添加账号，点「启动」打开独立浏览器窗口；首次可能需要手动完成人机验证/邮箱验证码，登录态保存在该账号独立配置中。
4. 点顶部「交易行」使用自然语言只读盯梢、盘口与通知；顶部「存储」可查看占用并清理可再生缓存。
5. 首次打开会自动显示功能引导（Tour），可随时点顶部「引导」重播；详细说明见发布说明与手册。

## 本版亮点（v1.4.0）

- **自然语言盯梢（只读）**：支持道具名称/功能/分类、宝可梦个体/性格/异色/等级/性别/进化链（如「异色伊布及其进化链低于500宝石」「6V固执喷火龙低于50万」「所有精灵球低于200」）；本地知识库解析（493 宝可梦 / 298 道具 / 25 性格）；命中新挂单后 GUI 通知，可按规则推 QQ；**不会自动买卖**。
- **存储治理**：清理浏览器可再生缓存（保留 Cookie/登录态，运行中配置跳过）；`launcher.log` 轮转；事件 7 天原始→gzip 归档→30 天删除；报告 30 天原始→gzip 归档→365 天删除；损坏备份/临时文件清理；支持预览（dry-run）与自动治理。
- **功能教学引导**：8 步交互 Tour，首次自动展示，可跳过、可重播（顶部「引导」），覆盖盯梢与存储。
- **盯梢优先界面（v1.1.0）**：交易行页签默认只展示只读盯梢、通知与 QQ 设置；盘口、策略参数、库存挂单、报告、日志与引擎启停等交易行套利内容折叠为「高级交易功能」，需阅读风险确认后才会展开（实验功能，曾因自动购买导致账号被市场封锁）。
- **消息主题化订阅与开发者模式（v1.2.0）**：交易行消息按 8 个 topic（session/watch/notify/report/qq/trade/read/system）组织与订阅消费；普通模式「消息与通知」只展示与用户相关的消息，不再平铺全量原始事件流；全量消息大盘（所有 topic、原始 payload、topic/类型筛选、暂停/继续、清空、导出诊断包）归入独立的「开发者模式」（默认关闭、需确认开启、本地持久化）。开发者模式与高级交易功能是两个独立开关，互不联动；盯梢等只读红线不变。
- **macOS 应用程序 · 聚焦搜索启动（v1.4.0）**：提供标准 `.app` 应用包 `pokeAFK 登陆器.app`；拖入「应用程序」后按 `⌘Space` 在 Spotlight 输入 `pokeAFK 登陆器` / `pokeAFK` 回车即可打开，像普通 Mac App 一样（无终端窗口、有 Dock 图标、重复启动复用已运行实例）。数据目录改为 `~/Library/Application Support/pokeAFK`，首次启动自动从旧 `pokeafk-launcher-data` 复制迁移并保留原目录。先前误加的软件内 ⌘K 搜索面板已移除。
- **多开与自动登录**：每账号独立浏览器配置，支持多开；首次登录后可自动续登。

## 首次运行提示

- **macOS**：当前仅提供 Apple Silicon（arm64）。推荐下载 `pokeAFK-Launcher-macOS-arm64.app.zip`，解压后把 `pokeAFK 登陆器.app` 拖入「应用程序」，之后用聚焦搜索（⌘Space）输入 `pokeAFK 登陆器` 回车启动。首次若提示「无法验证开发者」：右键 App → 打开 → 仍要打开；或终端执行：
  ```bash
  xattr -dr com.apple.quarantine "/Applications/pokeAFK 登陆器.app"
  ```
  数据目录为 `~/Library/Application Support/pokeAFK`（首次启动自动迁移旧 `pokeafk-launcher-data`，保留原目录）。
- **Windows**：若 SmartScreen 提示，点「更多信息」→「仍要运行」。
- **数据目录**：默认在程序同级的 `pokeafk-launcher-data/`；不要随意删除该目录（内含账号配置与登录态）；存储治理会只清理可再生缓存。
- **安全边界**：交易行盯梢严格只读，不会发送买入/上架/改价/撤单；请勿使用 VPN/代理；同一网络最多 4 个账号在线；自动购买可能导致市场封锁。

## 校验下载文件

```bash
# macOS / Linux
shasum -a 256 -c SHA256SUMS.txt
# Windows PowerShell
Get-FileHash -Algorithm SHA256 .\pokeAFK-Launcher-Windows-x64.exe
```

将输出与 `SHA256SUMS.txt` 中对应行比对即可。

## 版本与发布说明

- 当前版本：`v1.4.0`（2026-12-30）
- 发布说明：[Releases](https://github.com/gust2020ccc/pokeafk-releases/releases)
- 历史版本：见 Releases 列表；自动更新客户端尚未内置，当前升级方式为下载新版替换旧文件（数据目录保留）。

## 维护者发版

见 [RELEASING.md](RELEASING.md)。
