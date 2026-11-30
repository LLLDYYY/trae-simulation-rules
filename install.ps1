<#
.SYNOPSIS
  安装 TRAE 仿真建模全局规则到当前用户目录。

.DESCRIPTION
  将本仓库 rules/ 下的 Markdown 规则复制到 %USERPROFILE%\.trae-cn\user_rules，
  TRAE 会在新建会话时读取该目录下的全局规则。

.PARAMETER Force
  覆盖目标目录中已存在的同名规则文件。

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\install.ps1

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\install.ps1 -Force
#>
[CmdletBinding()]
param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$sourceDir = Join-Path $PSScriptRoot "rules"
$targetDir = Join-Path $env:USERPROFILE ".trae-cn\user_rules"

if (-not (Test-Path $sourceDir)) {
    throw "未找到规则目录: $sourceDir"
}

$files = Get-ChildItem $sourceDir -Filter *.md -File
if ($files.Count -eq 0) {
    throw "规则目录中没有 .md 文件: $sourceDir"
}

New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

$copied = 0
$skipped = @()
foreach ($f in $files) {
    $dest = Join-Path $targetDir $f.Name
    if ((Test-Path $dest) -and (-not $Force)) {
        $skipped += $f.Name
        continue
    }
    Copy-Item $f.FullName -Destination $dest -Force
    $copied++
}

Write-Host "目标目录: $targetDir"
Write-Host "已安装: $copied 个规则文件"
if ($skipped.Count -gt 0) {
    Write-Host "已跳过(目标已存在，可用 -Force 覆盖): $($skipped -join ', ')"
}
Write-Host "提示: 新建会话或重启 TRAE 客户端后生效。"
