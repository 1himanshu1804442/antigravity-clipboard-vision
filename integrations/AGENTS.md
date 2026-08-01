# Codex & Agent Directives - Windows Clipboard Vision

## System Capability: Clipboard & Screenshot Reading
When instructed to view a Windows clipboard image, screen snip, or recent design captures:
1. **Single Clipboard Image Check:**
   Invoke the standalone Single-Threaded Apartment (-sta) PowerShell script:
   `powershell.exe -NoProfile -sta -ExecutionPolicy Bypass -File "%USERPROFILE%\.gemini\config\skills\clipboard-vision\scripts\save-clipboard-image.ps1"`
   Read the resulting image path from `SUCCESS_IMAGE_SAVED:` and process via vision models.
2. **Multiple Recent Snips (Pictures\Screenshots):**
   Invoke: `powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%USERPROFILE%\.gemini\config\skills\clipboard-vision\scripts\get-recent-screenshots.ps1" -Count <N>`
   Read all image paths from `SCREENSHOT_FOUND:` and inspect simultaneously.
