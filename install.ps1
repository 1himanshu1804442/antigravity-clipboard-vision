<#
.SYNOPSIS
    One-click automated installer for the Antigravity Clipboard Vision skill.
.DESCRIPTION
    Creates the appropriate directory inside ~/.gemini/config/skills/clipboard-vision and copies over SKILL.md and scripts/.
#>
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host "   Installing Antigravity Clipboard Vision Skill  " -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan

# 1. Determine target installation path
$targetDir = Join-Path -Path $env:USERPROFILE -ChildPath ".gemini\config\skills\clipboard-vision"
$scriptsDir = Join-Path -Path $targetDir -ChildPath "scripts"

# 2. Ensure target directories exist
if (-not (Test-Path -Path $scriptsDir)) {
    Write-Host "[INFO] Creating installation directory: $targetDir" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $scriptsDir -Force | Out-Null
}

# 3. Copy files from local project folder to global custom skills path
Write-Host "[INFO] Copying SKILL.md to global configuration..." -ForegroundColor Green
Copy-Item -Path ".\SKILL.md" -Destination $targetDir -Force

Write-Host "[INFO] Copying PowerShell helper scripts..." -ForegroundColor Green
Copy-Item -Path ".\scripts\*.ps1" -Destination $scriptsDir -Force

Write-Host "=================================================" -ForegroundColor Cyan
Write-Host " SUCCESS: Clipboard Vision skill is installed!   " -ForegroundColor Green
Write-Host " You can now tell Antigravity in any session:     " -ForegroundColor White
Write-Host "   'Check my clipboard' or 'Check my last 2 snips'" -ForegroundColor Yellow
Write-Host "=================================================" -ForegroundColor Cyan
