# Claude Code - Clipboard Vision & Screenshot Reader Rules

When the user asks you to inspect their **clipboard**, **screenshot**, or **snip**, or asks to compare recent design mockups/error logs without providing an explicit file path, follow these instructions:

## 1. Single Clipboard Screenshot Inspection
- Execute our standard Windows helper script via your terminal/bash execution capability using `powershell.exe -NoProfile -sta`:
  ```powershell
  powershell.exe -NoProfile -sta -ExecutionPolicy Bypass -File "$env:USERPROFILE\.gemini\config\skills\clipboard-vision\scripts\save-clipboard-image.ps1"
  ```
- Parse the output line `SUCCESS_IMAGE_SAVED: <file_path>` and immediately execute your file viewing/reading tools on that absolute path to inspect the image!

## 2. Multi-Screenshot Inspection (Last N Screenshots)
- If the user asks to check their "last 2 screenshots" or "last 3 snips", execute:
  ```powershell
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.gemini\config\skills\clipboard-vision\scripts\get-recent-screenshots.ps1" -Count 3
  ```
- For each `SCREENSHOT_FOUND: <file_path>` line returned, read all image paths simultaneously and address the user's inquiry.
