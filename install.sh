#!/bin/sh
# pokeAFK 通用登陆器一行安装脚本（macOS Apple Silicon / Linux x64）
set -eu

REPO="gust2020ccc/pokeafk-releases"
BASE="https://github.com/${REPO}/releases/latest/download"

OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
  Darwin)
    case "$ARCH" in
      arm64) ASSET="pokeAFK-Launcher-macOS-arm64" ;;
      *) echo "错误：当前仅提供 macOS Apple Silicon (arm64) 版本，检测到 $ARCH。请到下载页手动选择。" >&2; exit 1 ;;
    esac
    ;;
  Linux)
    case "$ARCH" in
      x86_64|amd64) ASSET="pokeAFK-Launcher-Linux-x64" ;;
      *) echo "错误：当前仅提供 Linux x86_64 版本，检测到 $ARCH。请到下载页手动选择。" >&2; exit 1 ;;
    esac
    ;;
  *)
    echo "错误：不支持的系统 $OS；Windows 请使用 install.ps1 或直接下载 exe。" >&2
    exit 1
    ;;
esac

if ! command -v curl >/dev/null 2>&1; then
  echo "错误：需要 curl 才能下载。" >&2
  exit 1
fi

INSTALL_DIR="${POKEAFK_INSTALL_DIR:-$HOME/.local/bin}"
mkdir -p "$INSTALL_DIR"

TMP="$(mktemp -d "${TMPDIR:-/tmp}/pokeafk-install.XXXXXX")"
cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT

echo "正在下载 ${ASSET} ..."
curl -fL --retry 3 --connect-timeout 15 -o "$TMP/$ASSET" "$BASE/$ASSET"
curl -fL --retry 3 --connect-timeout 15 -o "$TMP/SHA256SUMS.txt" "$BASE/SHA256SUMS.txt"

echo "正在校验 SHA-256 ..."
LINE="$(grep "  ${ASSET}$" "$TMP/SHA256SUMS.txt" | head -n 1 || true)"
if [ -z "$LINE" ]; then
  echo "错误：SHA256SUMS.txt 中找不到 ${ASSET}。" >&2
  exit 1
fi
if command -v shasum >/dev/null 2>&1; then
  printf '%s\n' "$LINE" | (cd "$TMP" && shasum -a 256 -c -)
elif command -v sha256sum >/dev/null 2>&1; then
  printf '%s\n' "$LINE" | (cd "$TMP" && sha256sum -c -)
else
  echo "错误：系统缺少 shasum/sha256sum，无法校验。" >&2
  exit 1
fi

install -m 0755 "$TMP/$ASSET" "$INSTALL_DIR/pokeAFK-Launcher"
echo ""
echo "已安装：$INSTALL_DIR/pokeAFK-Launcher"
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) echo "提示：将 $INSTALL_DIR 加入 PATH 后可直接运行 pokeAFK-Launcher（当前可直接用完整路径运行）。" ;;
esac
echo "运行：$INSTALL_DIR/pokeAFK-Launcher"
echo "数据目录默认在程序同级的 pokeafk-launcher-data/；首次启动会显示功能引导。"
