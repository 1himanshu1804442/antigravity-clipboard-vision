<#
.SYNOPSIS
    Universal One-Click Installer for AI Clipboard Vision (Antigravity, Claude Code, and Codex).
#>
Write-Host "======================================================" -ForegroundColor Cyan
Write-Host "   Installing Universal AI Clipboard Vision Skill     " -ForegroundColor Cyan
Write-Host "======================================================" -ForegroundColor Cyan

# 1. Install core scripts into central shared path (~/.gemini/config/skills/clipboard-vision)
$baseTargetDir = Join-Path -Path $env:USERPROFILE -ChildPath ".gemini\config\skills\clipboard-vision"
$scriptsDir = Join-Path -Path $baseTargetDir -ChildPath "scripts"

if (-not (Test-Path -Path $scriptsDir)) {
    New-Item -ItemType Directory -Path $scriptsDir -Force | Out-Null
}

# Resolve paths relative to this script so installation works regardless of the caller's current working directory.
$repoRoot = $PSScriptRoot
if (-not $repoRoot) {
    $repoRoot = (Get-Location).Path
}

Write-Host "[INFO] Installing core Antigravity skill & scripts..." -ForegroundColor Green
Copy-Item -Path (Join-Path -Path $repoRoot -ChildPath "SKILL.md") -Destination $baseTargetDir -Force
Copy-Item -Path (Join-Path -Path $repoRoot -ChildPath "scripts\*.ps1") -Destination $scriptsDir -Force

# 2. Check for Claude Code installation (~/.claude)
$claudeDir = Join-Path -Path $env:USERPROFILE -ChildPath ".claude"
if (Test-Path -Path $claudeDir) {
    Write-Host "[INFO] Claude Code (.claude) directory detected! Installing CLAUDE.md rules..." -ForegroundColor Yellow
    $claudeRulePath = Join-Path -Path $claudeDir -ChildPath "CLAUDE.md"
    $claudeIntegrationContent = Get-Content -Path (Join-Path -Path $repoRoot -ChildPath "integrations\CLAUDE.md") -Raw -Encoding UTF8
    if (Test-Path -Path $claudeRulePath) {
        if (-not (Get-Content -Path $claudeRulePath -Raw -Encoding UTF8 | Select-String -SimpleMatch "save-clipboard-image.ps1")) {
            Add-Content -Path $claudeRulePath -Value "`r`n`r`n$claudeIntegrationContent" -Encoding UTF8 -Force
        }
    } else {
        Set-Content -Path $claudeRulePath -Value $claudeIntegrationContent -Encoding UTF8 -Force
    }
}

# 3. Check for Codex installation (~/.codex)
$codexDir = Join-Path -Path $env:USERPROFILE -ChildPath ".codex"
if (Test-Path -Path $codexDir) {
    Write-Host "[INFO] Codex (.codex) directory detected! Installing AGENTS.md directives..." -ForegroundColor Yellow
    $codexRulePath = Join-Path -Path $codexDir -ChildPath "AGENTS.md"
    $codexIntegrationContent = Get-Content -Path (Join-Path -Path $repoRoot -ChildPath "integrations\AGENTS.md") -Raw -Encoding UTF8
    if (Test-Path -Path $codexRulePath) {
        if (-not (Get-Content -Path $codexRulePath -Raw -Encoding UTF8 | Select-String -SimpleMatch "save-clipboard-image.ps1")) {
            Add-Content -Path $codexRulePath -Value "`r`n`r`n$codexIntegrationContent" -Encoding UTF8 -Force
        }
    } else {
        Set-Content -Path $codexRulePath -Value $codexIntegrationContent -Encoding UTF8 -Force
    }
}

Write-Host "======================================================" -ForegroundColor Cyan
Write-Host " SUCCESS: Universal AI Clipboard Vision installed!    " -ForegroundColor Green
Write-Host " Ready for Antigravity, Claude Code, and Codex sessions!" -ForegroundColor White
Write-Host "======================================================" -ForegroundColor Cyan
