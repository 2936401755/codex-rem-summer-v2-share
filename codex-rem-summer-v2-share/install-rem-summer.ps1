$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceDir = Join-Path $scriptDir "rem-summer"
$sourcePetJson = Join-Path $sourceDir "pet.json"
$sourceSpritesheet = Join-Path $sourceDir "spritesheet.webp"
$targetBase = Join-Path $env:USERPROFILE ".codex\pets"
$targetDir = Join-Path $targetBase "rem-summer"
$expectedHash = "4344B826DA93FFF53F50705B6BE0B1FD33BAC338891C314078F9450608007468"

try {
    if (-not (Test-Path -LiteralPath $sourcePetJson -PathType Leaf)) {
        throw "安装包缺少 rem-summer\pet.json。"
    }
    if (-not (Test-Path -LiteralPath $sourceSpritesheet -PathType Leaf)) {
        throw "安装包缺少 rem-summer\spritesheet.webp。"
    }

    $manifest = Get-Content -LiteralPath $sourcePetJson -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($manifest.id -ne "rem-summer") {
        throw "pet.json 中的宠物 ID 不正确。"
    }
    if ($manifest.spritesheetPath -ne "spritesheet.webp") {
        throw "pet.json 中的精灵图路径不正确。"
    }

    $actualHash = (Get-FileHash -LiteralPath $sourceSpritesheet -Algorithm SHA256).Hash
    if ($actualHash -ne $expectedHash) {
        throw "精灵图校验失败，文件可能不完整或已被修改。"
    }

    New-Item -ItemType Directory -Path $targetBase -Force | Out-Null

    if (Test-Path -LiteralPath $targetDir) {
        $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
        $backupDir = Join-Path $targetBase "rem-summer.backup-$timestamp"
        Move-Item -LiteralPath $targetDir -Destination $backupDir
        Write-Host "已备份旧版本：$backupDir" -ForegroundColor Yellow
    }

    Copy-Item -LiteralPath $sourceDir -Destination $targetDir -Recurse

    $installedHash = (Get-FileHash -LiteralPath (Join-Path $targetDir "spritesheet.webp") -Algorithm SHA256).Hash
    if ($installedHash -ne $expectedHash) {
        throw "复制后的文件校验失败。"
    }

    Write-Host ""
    Write-Host "夏日蕾姆安装成功。" -ForegroundColor Green
    Write-Host "安装位置：$targetDir"
    Write-Host "请完全退出并重新打开 Codex，然后进入“设置 → 宠物”选择“夏日蕾姆”。"
    Write-Host ""
    if ($env:CODEX_PET_INSTALL_NONINTERACTIVE -ne "1") {
        Read-Host "按回车键关闭"
    }
}
catch {
    Write-Host ""
    Write-Host "安装失败：$($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
