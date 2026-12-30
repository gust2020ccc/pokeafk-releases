#!/bin/sh
# pokeAFK 通用登陆器一行安装脚本
# macOS Apple Silicon：安装 pokeAFK 登陆器.app 到 /Applications 并注册聚焦搜索
# Linux x64：安装独立二进制到 ~/.local/bin/pokeAFK-Launcher
set -eu

REPO="gust2020ccc/pokeafk-releases"
BASE="https://github.com/${REPO}/releases/latest/download"

if ! command -v curl >/dev/null 2>&1; then
  echo "错误：需要 curl 才能下载。" >&2
  exit 1
fi

TMP="$(mktemp -d "${TMPDIR:-/tmp}/pokeafk-install.XXXXXX")"
cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT

fetch_sums() {
  curl -fL --retry 3 --connect-timeout 15 -o "$TMP/SHA256SUMS.txt" "$BASE/SHA256SUMS.txt"
}

verify_asset() {
  asset="$1"
  line="$(grep "  ${asset}$" "$TMP/SHA256SUMS.txt" | head -n 1 || true)"
  if [ -z "$line" ]; then
    echo "错误：SHA256SUMS.txt 中找不到 ${asset}。" >&2
    exit 1
  fi
  if command -v shasum >/dev/null 2>&1; then
    printf '%s\n' "$line" | (cd "$TMP" && shasum -a 256 -c -)
  elif command -v sha256sum >/dev/null 2>&1; then
    printf '%s\n' "$line" | (cd "$TMP" && sha256sum -c -)
  else
    echo "错误：系统缺少 shasum/sha256sum，无法校验。" >&2
    exit 1
  fi
}

OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
  Darwin)
    case "$ARCH" in
      arm64) ;;
      *) echo "错误：当前仅提供 macOS Apple Silicon (arm64) 版本，检测到 $ARCH。" >&2; exit 1 ;;
    esac
    ASSET="pokeAFK-Launcher-macOS-arm64.app.zip"
    echo "正在下载 ${ASSET} ..."
    curl -fL --retry 3 --connect-timeout 15 -o "$TMP/$ASSET" "$BASE/$ASSET"
    fetch_sums
    echo "正在校验 SHA-256 ..."
    verify_asset "$ASSET"

    echo "正在解压应用包 ..."
    mkdir -p "$TMP/unzip"
    ditto -x -k "$TMP/$ASSET" "$TMP/unzip"
    APP_SRC="$TMP/unzip/pokeAFK 登陆器.app"
    if [ ! -d "$APP_SRC" ]; then
      echo "错误：应用包结构异常，未找到 pokeAFK 登陆器.app。" >&2
      exit 1
    fi
    if [ -d "/Applications" ] && [ -w "/Applications" ]; then
      DEST="/Applications/pokeAFK 登陆器.app"
    else
      mkdir -p "$HOME/Applications"
      DEST="$HOME/Applications/pokeAFK 登陆器.app"
    fi
    if pgrep -f "$DEST/Contents/MacOS/pokeAFK-Launcher" >/dev/null 2>&1; then
      pkill -f "$DEST/Contents/MacOS/pokeAFK-Launcher" >/dev/null 2>&1 || true
      sleep 1
    fi
    rm -rf "$DEST"
    ditto "$APP_SRC" "$DEST"
    xattr -dr com.apple.quarantine "$DEST" 2>/dev/null || true
    LSREG="/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
    if [ -x "$LSREG" ]; then "$LSREG" -f "$DEST" >/dev/null 2>&1 || true; fi
    if command -v mdimport >/dev/null 2>&1; then mdimport "$DEST" >/dev/null 2>&1 || true; fi
    echo ""
    echo "已安装：$DEST"
    echo "按 ⌘Space 打开聚焦搜索，输入「pokeAFK 登陆器」或「pokeAFK」回车即可启动。"
    echo "数据目录：~/Library/Application Support/pokeAFK（首次启动自动迁移旧 pokeafk-launcher-data，保留原目录）"
    ;;
  Linux)
    case "$ARCH" in
      x86_64|amd64) ASSET="pokeAFK-Launcher-Linux-x64" ;;
      *) echo "错误：当前仅提供 Linux x86_64 版本，检测到 $ARCH。" >&2; exit 1 ;;
    esac
    INSTALL_DIR="${POKEAFK_INSTALL_DIR:-$HOME/.local/bin}"
    mkdir -p "$INSTALL_DIR"
    echo "正在下载 ${ASSET} ..."
    curl -fL --retry 3 --connect-timeout 15 -o "$TMP/$ASSET" "$BASE/$ASSET"
    fetch_sums
    echo "正在校验 SHA-256 ..."
    verify_asset "$ASSET"
    install -m 0755 "$TMP/$ASSET" "$INSTALL_DIR/pokeAFK-Launcher"
    echo ""
    echo "已安装：$INSTALL_DIR/pokeAFK-Launcher"
    case ":$PATH:" in
      *":$INSTALL_DIR:"*) ;;
      *) echo "提示：将 $INSTALL_DIR 加入 PATH 后可直接运行 pokeAFK-Launcher。" ;;
    esac
    echo "运行：$INSTALL_DIR/pokeAFK-Launcher"
    ;;
  *)
    echo "错误：不支持的系统 $OS；Windows 请使用 install.ps1 或直接下载 exe。" >&2
    exit 1
    ;;
esac
