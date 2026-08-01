---
name: Clipboard Vision & Screenshot Reader
description: Allows Antigravity to effortlessly view and inspect whatever image or screenshot is currently on the user's Windows system clipboard. Activate this skill when the user says things like "check my clipboard", "look at my screenshot", "read my clipboard image", or takes a snip to debug UI or error logs.
---

# Clipboard Vision & Screenshot Reader

This skill enables seamless, zero-click image inspection directly from the user's Windows clipboard. Instead of requiring the user to save screenshots manually and drag-and-drop file paths into the CLI, this skill extracts the image automatically and loads it into vision analysis.

## When to Activate
Activate this skill whenever the user:
- Asks you to check or look at their **clipboard**, **screenshot**, or **snip**.
- Mentions copying an image, error dialog, UI mock-up, or design bug to their clipboard for inspection.
- Wants visual feedback on a frontend React component or UI layout without providing an explicit file path.

## Execution Procedure

Follow these exact steps depending on the user's request:

### Case 1: Single Clipboard Screenshot / Snip Inspection
When the user says check clipboard, look at snip, or inspect screenshot without specifying multiple files:
1. **Extract the Clipboard Image via Terminal**:
   - Execute the helper script using `powershell.exe -NoProfile -sta` via the `run_command` tool.
   - **Why `-NoProfile`?** Skipping profile scripts (like Oh My Posh or Fastfetch) avoids terminal pollution and brings execution time down to milliseconds.
   - **Why `-sta`?** Windows COM/OLE clipboard architecture strictly requires a Single-Threaded Apartment mode (`-sta`).
   - **Command to run**:
     ```powershell
     powershell.exe -NoProfile -sta -ExecutionPolicy Bypass -File "$env:USERPROFILE\.gemini\config\skills\clipboard-vision\scripts\save-clipboard-image.ps1"
     ```

2. **Inspect the Output**:
   - If the command succeeds, it will print a line like: `SUCCESS_IMAGE_SAVED: C:\Users\<Username>\.gemini\clipboard_cache\clip_YYYYMMDD_HHMMSS.png`.
   - Extract that absolute image file path.
   - If it outputs an error stating that no image was detected, inform the user to copy an image or take a new snip using `Win + Shift + S`.

3. **View and Analyze the Image**:
   - Immediately call the `view_file` tool using the extracted absolute file path and fulfill the user's coding/design request!

### Case 2: Inspecting Multiple Recent Screenshots
When the user asks to check their "last 2 screenshots", "last 3 snips", or multiple images at once:
1. **Fetch Latest Screenshot Paths via Terminal**:
   - Run our dedicated helper script using `powershell.exe -NoProfile` and pass the `-Count <N>` parameter for how many recent screenshots to fetch:
     ```powershell
     powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.gemini\config\skills\clipboard-vision\scripts\get-recent-screenshots.ps1" -Count 3
     ```
   - Change `-Count 3` to whatever quantity N the user requested.
2. **View All Images Simultaneously**:
   - For each `SCREENSHOT_FOUND: <absolute_path>` returned, execute `view_file` on each path so you can analyze all requested screenshots at once!
