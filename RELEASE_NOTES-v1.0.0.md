# pokeAFK 通用登陆器 v1.0.0

首次公开发布（2026-12-25）。单文件运行、无外部依赖，数据保存在本机。

## 下载

| 平台 | 文件 | 说明 |
| --- | --- | --- |
| Windows 10/11 x64 | `pokeAFK-Launcher-Windows-x64.exe` | 双击运行；SmartScreen 提示时点「更多信息 → 仍要运行」 |
| macOS Apple Silicon（M1–M4） | `pokeAFK-Launcher-macOS-arm64.zip` | 解压后双击；首次若提示未验证开发者：右键 → 打开 → 仍要打开 |
| Linux x64 | `pokeAFK-Launcher-Linux-x64.tar.gz` | 解压后 `chmod +x` 运行 |

校验和见 `SHA256SUMS.txt`；下载页：https://gust2020ccc.github.io/pokeafk-releases/

## 亮点

- **账号多开与自动续登**：每个账号独立浏览器配置，支持多开；首次登录后可自动续登。
- **自然语言盯梢（严格只读）**：
  - 道具：名称/别名、功能描述（回复/复活/经验/捕捉/进化/材料/属性增强等）、分类（所有精灵球/材料/进化石/树果等）、价格/区间/数量/总价、₽/宝石、万/千。
  - 宝可梦：物种/图鉴号、进化链（一家/退化/进化型/整个进化链，如伊布 8 种）、6V/5V、档位、总个体/每项/单项个体、性格名/对性格/加减属性、异色（默认宝石计价）、等级、性别、属性。
  - 本地知识库内置：493 种宝可梦、298 件道具、25 种性格；解析预览展示摘要与当前缓存匹配示例。
  - 只提醒规则创建后的新挂单；跳过我方挂单、去重、Seen 上限防膨胀；GUI 通知 + 按规则 QQ 推送；规则与最近命中持久化。
  - **不会自动买卖**：只读查询盘口与市场行情，不发送买入/上架/改价/撤单。
- **存储治理**：
  - 浏览器配置只清理可再生缓存，保留 Cookie / Local Storage / IndexedDB / Preferences / Login Data / Extensions / Local State；运行中配置跳过。
  - `launcher.log` 2MB 轮转（保留 2 份）；`market.log` 5MB×3。
  - 事件流 7 天原始 → gzip 归档 → 30 天删除；报告 30 天原始 → gzip 归档 → 365 天删除（归档报告仍可查看）；损坏备份留最新 1 份（可设 0 全清）；超 24h 临时文件清理。
  - 支持启动自动治理、停止账号后清理、手动预览（dry-run）与立即清理；策略保存在 `storage.json`。
- **功能教学引导**：首次打开自动展示 8 步 Tour，覆盖交易行、自然语言盯梢输入/预览/添加/规则管理与存储弹窗；可跳过、按 Esc 关闭、顶部「引导」随时重播。
- **文档与验收**：正式 PRD、技术设计、用户手册、设计与使用说明；独立 AI 验收官验收通过（Gate=passed，报告 ACC-2026-12-25-03）。

## 首次运行提示

- macOS 未做 Apple 开发者签名/公证：右键程序 → 打开 → 仍要打开，或执行 `xattr -d com.apple.quarantine pokeAFK-Launcher-macOS-arm64`。仅支持 Apple Silicon。
- Windows SmartScreen 提示：点「更多信息」→「仍要运行」。
- 数据目录默认在程序同级的 `pokeafk-launcher-data/`，内含账号配置与登录态，请勿随意删除。
- 请勿使用 VPN/代理；同一网络最多 4 个账号在线；自动购买可能导致市场封锁。

## 一行安装（进阶）

macOS/Linux：`curl -fsSL https://raw.githubusercontent.com/gust2020ccc/pokeafk-releases/main/install.sh | sh`
Windows：`irm https://raw.githubusercontent.com/gust2020ccc/pokeafk-releases/main/install.ps1 | iex`

## 已知限制

- 仅提供 macOS arm64、Windows x64、Linux x64；Intel Mac 暂不支持。
- 当前版本**尚未内置自动更新**：升级请下载新版替换旧程序文件（数据目录保留）。`latest.json` 已为后续自动更新准备。
- 盯梢需要交易行会话在线；热门物种默认查最新第 1 页，可在参数中调整 `watch.monPages`（1–3）。
- 知识库覆盖当前游戏数据 493 种宝可梦（到神奥，无仙子伊布）；298 件道具来自当前客户端语言包/物品定义。
- 未对真实数据目录执行清理验证；清理只影响用户本机数据目录，默认启动自动治理可关闭。
