<#
.SYNOPSIS
    Retrieves the file paths of the N most recent screen snips saved by Windows 11 in the Pictures\Screenshots folder.
.DESCRIPTION
    Windows 11 automatically saves every snip taken via (Win + Shift + S) into either the local user profile or OneDrive profile.
    This script discovers the active Screenshots directory, sorts the image files by creation timestamp in descending order,
    and prints out the exact absolute paths for Antigravity AI to inspect simultaneously.
.PARAMETER Count
    The number of recent screenshots to retrieve (default is 2).
#>
param (
    [ValidateRange(1, [int]::MaxValue)]
    [int]$Count = 2
)

# 1. Define potential system screenshot locations (Windows standard vs OneDrive folder redirection).
# Why check both? Windows 11 often redirects the default "Pictures" library to OneDrive automatically on modern user setups.
# Why wrap each Join-Path in parentheses? In PowerShell, commas bind tighter than command arguments, so omitting parentheses passes an array to -ChildPath and causes a runtime ParameterBindingException.
$candidateDirectories = @(
    (Join-Path -Path $env:USERPROFILE -ChildPath "Pictures\Screenshots"),
    (Join-Path -Path $env:USERPROFILE -ChildPath "OneDrive\Pictures\Screenshots")
)

# Find the first valid Screenshots directory that exists on the computer
$screenshotsDir = $candidateDirectories | Where-Object { Test-Path -Path $_ } | Select-Object -First 1

# 2. Handle missing directory scenario cleanly
if (-not $screenshotsDir) {
    Write-Error "[ERROR] Could not locate a default Windows Screenshots directory in Pictures or OneDrive\Pictures!"
    exit 1
}

Write-Host "[INFO] Scanning directory: $screenshotsDir for the $Count most recent screenshot(s)..."

# 3. Query the directory for image files (PNG, JPG), sort by newest first, and select the requested count.
# Why sort by CreationTime descending? We always want the most recent snips taken during your active session.
$recentScreenshots = Get-ChildItem -Path $screenshotsDir -File |
    Where-Object { $_.Extension -match "\.(png|jpg|jpeg)$" } |
    Sort-Object CreationTime -Descending |
    Select-Object -First $Count

# 4. If no images are found, output a readable warning message
if (-not $recentScreenshots) {
    Write-Warning "[WARN] No screenshot images found in: $screenshotsDir"
    exit 0
}

# 5. Print out the absolute path of each matching screenshot file on a dedicated line for Antigravity vision analysis.
foreach ($file in $recentScreenshots) {
    Write-Output "SCREENSHOT_FOUND: $($file.FullName)"
}
