# pokeAFK 通用登陆器一行安装脚本（Windows x64）
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

$Repo = "gust2020ccc/pokeafk-releases"
$Base = "https://github.com/$Repo/releases/latest/download"
$Asset = "pokeAFK-Launcher-Windows-x64.exe"
$InstallDir = if ($env:POKEAFK_INSTALL_DIR) { $env:POKEAFK_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "pokeAFK" }

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("pokeafk-install-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $Tmp | Out-Null

try {
  Write-Host "正在下载 $Asset ..."
  Invoke-WebRequest -Uri "$Base/$Asset" -OutFile (Join-Path $Tmp $Asset) -UseBasicParsing
  Invoke-WebRequest -Uri "$Base/SHA256SUMS.txt" -OutFile (Join-Path $Tmp "SHA256SUMS.txt") -UseBasicParsing

  Write-Host "正在校验 SHA-256 ..."
  $line = Get-Content (Join-Path $Tmp "SHA256SUMS.txt") | Where-Object { $_ -match ("  " + [regex]::Escape($Asset) + "$") } | Select-Object -First 1
  if (-not $line) { throw "SHA256SUMS.txt 中找不到 $Asset" }
  $expected = ($line -split '\s+')[0].ToLower()
  $actual = (Get-FileHash -Algorithm SHA256 (Join-Path $Tmp $Asset)).Hash.ToLower()
  if ($expected -ne $actual) { throw "SHA-256 校验失败：期望 $expected 实际 $actual" }

  $dest = Join-Path $InstallDir "pokeAFK-Launcher.exe"
  Copy-Item (Join-Path $Tmp $Asset) $dest -Force
  Write-Host ""
  Write-Host "已安装：$dest"
  Write-Host "运行：`"$dest`""
  Write-Host "数据目录默认在程序同级的 pokeafk-launcher-data/；首次启动会显示功能引导。"
} finally {
  Remove-Item -Recurse -Force $Tmp -ErrorAction SilentlyContinue
}
