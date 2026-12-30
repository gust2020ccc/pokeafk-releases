# pokeAFK 通用登陆器 v1.4.0

macOS 标准应用程序 · 聚焦搜索（Spotlight）直接启动（2026-12-30）。

## 本次更新

- **macOS 标准 `.app` 应用包**：新增 `pokeAFK 登陆器.app`（Bundle ID `io.pokeafk.launcher`，含应用图标、Info.plist 与 ad-hoc 签名）。
  - 下载 `pokeAFK-Launcher-macOS-arm64.app.zip`，解压后把 `pokeAFK 登陆器.app` 拖入「应用程序」；
  - 按 `⌘Space` 打开聚焦搜索，输入 `pokeAFK 登陆器` 或 `pokeAFK`，回车即可像普通 Mac App 一样启动（无终端窗口、有 Dock 图标）；
  - 重复从聚焦搜索/图标启动时，会复用已运行的实例并直接打开管理页，不会重复起服务。
- **数据目录迁移**：`.app` 运行时数据改放 `~/Library/Application Support/pokeAFK/`；首次启动若目标为空，自动从旧 `pokeafk-launcher-data`（如 `~/Desktop/pokeafk-launcher-data`）完整复制迁移，**保留原目录**；之后不再重复迁移或覆盖已有数据。
- **移除软件内误加的搜索面板**：v1.3.0/v1.3.1 的内部 ⌘K 命令面板（模块/知识库/账号快捷搜索）已全部移除，界面恢复干净；后端 `/api/market/kb/search` 一并删除。
- 一行安装脚本 `install.sh` 同步更新：macOS 会安装 `.app` 到 `/Applications`（无权限时 `~/Applications`）并刷新 Spotlight；Linux 仍安装命令行二进制。
- 版本号升为 `1.4.0`；消息主题订阅、开发者模式、盯梢优先界面、存储治理、只读盯梢等既有功能保持不变。

## 下载

| 平台 | 文件 | 说明 |
| --- | --- | --- |
| macOS Apple Silicon（M1–M4） | `pokeAFK-Launcher-macOS-arm64.app.zip` | 解压后把 `pokeAFK 登陆器.app` 拖入「应用程序」，Spotlight 搜索启动 |
| Windows 10/11 x64 | `pokeAFK-Launcher-Windows-x64.exe` | 双击运行；SmartScreen 提示时点「更多信息 → 仍要运行」 |
| Linux x64 | `pokeAFK-Launcher-Linux-x64.tar.gz` | 解压后 `chmod +x` 运行 |

校验和见 `SHA256SUMS.txt`；下载页：https://gust2020ccc.github.io/pokeafk-releases/

## 升级方式

当前尚未内置自动更新：下载新版替换旧版本即可；`.app` 用户替换「应用程序」里的 App，数据保留在 `~/Library/Application Support/pokeAFK/`。

## 已知限制

- 当前 macOS 包为本地 ad-hoc 签名，未做 Apple 开发者公证；自行下载解压若提示未验证开发者，右键 App → 打开即可。
- 仅提供 macOS arm64、Windows x64、Linux x64；Intel Mac 暂不支持。
- 首次启动迁移会复制旧数据目录（含浏览器配置/登录态，可能数百 MB），需要等待几秒；原目录保留，确认无误后可自行删除旧目录。
- 未内置自动更新；`latest.json` 已为后续自动更新准备。
