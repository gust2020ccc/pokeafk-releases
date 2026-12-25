# 维护者发版说明（pokeAFK-releases）

本仓库只放二进制与发布说明；源码在私有工作区。每次发版按下面步骤上传即可。

## 1. 准备产物

在源码仓库执行：

```bash
cd login-launcher && ./build.sh
# 产物在 login-launcher/bin/：
#   pokeAFK-Launcher-macOS-arm64
#   pokeAFK-Launcher-Windows-x64.exe
#   pokeAFK-Launcher-Linux-x64
```

> 建议后续在 `build.sh` 固定 `-buildvcs=false` 并通过 `-ldflags "-X main.version=x.y.z"` 注入版本号（当前 `version` 仍为 1.0.0）。

## 2. 生成压缩包与校验和

在本仓库工作目录：

```bash
mkdir -p assets zip/mac
cp <源码>/login-launcher/bin/pokeAFK-Launcher-macOS-arm64 assets/
cp <源码>/login-launcher/bin/pokeAFK-Launcher-Windows-x64.exe assets/
cp <源码>/login-launcher/bin/pokeAFK-Launcher-Linux-x64 assets/
chmod +x assets/*

cp assets/pokeAFK-Launcher-macOS-arm64 zip/mac/
cp 使用说明.txt zip/mac/使用说明.txt
(cd zip/mac && zip -q -r ../../pokeAFK-Launcher-macOS-arm64.zip .)
tar -czf pokeAFK-Launcher-Linux-x64.tar.gz -C assets pokeAFK-Launcher-Linux-x64

shasum -a 256 assets/* pokeAFK-Launcher-macOS-arm64.zip pokeAFK-Launcher-Linux-x64.tar.gz > SHA256SUMS.txt
```

`SHA256SUMS.txt` 每行格式为 `<sha256>  <文件名>`；`install.sh` / `install.ps1` 依赖该格式。

## 3. 更新 latest.json（自动更新清单）

```json
{
  "version": "1.0.0",
  "tag": "v1.0.0",
  "publishedAt": "2026-12-25T15:00:00+08:00",
  "notes": "首次发布：自然语言只读盯梢、存储治理、功能教学引导",
  "assets": {
    "darwin-arm64": {"file": "pokeAFK-Launcher-macOS-arm64", "sha256": "...", "size": 0},
    "windows-amd64": {"file": "pokeAFK-Launcher-Windows-x64.exe", "sha256": "...", "size": 0},
    "linux-amd64": {"file": "pokeAFK-Launcher-Linux-x64", "sha256": "...", "size": 0}
  }
}
```

> 未来客户端自动更新将读取该清单；当前版本尚未内置自动更新。

## 4. 创建 Release 并上传

```bash
gh release create v1.0.0 \
  --repo gust2020ccc/pokeafk-releases \
  --title "v1.0.0 — 首次发布" \
  --notes-file RELEASE_NOTES-v1.0.0.md \
  assets/pokeAFK-Launcher-macOS-arm64 \
  assets/pokeAFK-Launcher-Windows-x64.exe \
  assets/pokeAFK-Launcher-Linux-x64 \
  pokeAFK-Launcher-macOS-arm64.zip \
  pokeAFK-Launcher-Linux-x64.tar.gz \
  SHA256SUMS.txt \
  latest.json
```

## 5. 验证

- 打开下载页（GitHub Pages）点击三个平台按钮可下载；
- `https://github.com/gust2020ccc/pokeafk-releases/releases/latest/download/SHA256SUMS.txt` 可访问；
- 在临时目录测试 `install.sh`（macOS）与 `install.ps1`（Windows）校验通过；
- 不要覆盖已发布 tag 的资产；新版本使用新 tag。
