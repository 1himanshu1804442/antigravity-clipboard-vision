<#
.SYNOPSIS
    Grabs an image directly from the Windows system clipboard and saves it to a structured local cache directory.
.DESCRIPTION
    This script loads standard .NET WinForms assemblies to access the Windows system clipboard.
    It must be run in a Single-Threaded Apartment (-sta) mode because Windows OLE clipboard requires STA.
    Once saved, it prints out the absolute path so Antigravity AI can immediately view the file using vision tools.
#>

# 1. Load the necessary .NET assemblies for working with GUI features and image formatting.
# Why? Native PowerShell doesn't have a direct cmdlet for extracting raw bitmap image objects from clipboard.
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# 2. Define our structured cache folder inside the ~/.gemini directory to keep everything clean and organized.
$cacheDirectory = Join-Path -Path $env:USERPROFILE -ChildPath ".gemini\clipboard_cache"

# Ensure the cache folder exists before trying to write files into it.
if (-not (Test-Path -Path $cacheDirectory)) {
    Write-Host "[INFO] Cache directory not found. Creating: $cacheDirectory"
    New-Item -ItemType Directory -Path $cacheDirectory -Force | Out-Null
}

# 3. Automatic housekeeping: Clean up cached screenshots older than 3 days to prevent filling up the hard drive over time!
# Why? Rapid debugging and prototyping can generate many screenshots. This prevents clutter.
$expirationDate = (Get-Date).AddDays(-3)
Get-ChildItem -Path $cacheDirectory -Filter "*.png" -File | Where-Object { $_.CreationTime -lt $expirationDate } | ForEach-Object {
    Write-Host "[INFO] Cleaning up old cached screenshot: $($_.Name)"
    Remove-Item -Path $_.FullName -Force
}

# 4. Check if there is an image currently copied to the system clipboard.
if ([System.Windows.Forms.Clipboard]::ContainsImage()) {
    # Extract the raw Image object from the clipboard
    $clipboardImage = [System.Windows.Forms.Clipboard]::GetImage()
    
    # Generate a unique timestamped filename (with milliseconds) so rapid consecutive screenshots never overwrite each other
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss_fff"
    $filename = "clip_$timestamp.png"
    $absoluteSavePath = Join-Path -Path $cacheDirectory -ChildPath $filename
    
    # Save the image as a pristine PNG file
    $clipboardImage.Save($absoluteSavePath, [System.Drawing.Imaging.ImageFormat]::Png)
    
    # Always explicitly release image memory from RAM
    $clipboardImage.Dispose()
    
    # 5. Output ONLY the clear token and absolute file path on the final line for Antigravity AI to easily read.
    Write-Output "SUCCESS_IMAGE_SAVED: $absoluteSavePath"
} else {
    # If the user copied text or the clipboard is empty, provide an explicit, readable error message.
    Write-Error "[ERROR] No image detected on the system clipboard! Please copy an image or take a screenshot using (Win + Shift + S) and try again."
    exit 1
}
