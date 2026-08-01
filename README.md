# 👁️ Antigravity Clipboard Vision & Screenshot Reader

> Bring effortless, zero-click image inspection and multi-screenshot visual debugging to **Google Antigravity CLI** on Windows!

When working in command-line AI coding assistants, sharing screenshots typically breaks your creative flow: you have to manually open File Explorer, save your snips as files, and drag-and-drop file paths into the terminal prompt. 

**Antigravity Clipboard Vision** completely solves this problem. Take screenshots with your native Windows Snipping Tool (`Win + Shift + S`) and instantly chat with Antigravity about your UI designs, React components, or stack trace error logs without ever saving a file manually!

---

## ✨ Key Features

* 🚀 **Zero-Click Clipboard Inspection:** Simply copy an image or snip your screen with `Win + Shift + S` and ask Antigravity to check your clipboard.
* 🖼️ **Multi-Screenshot Visual Analyzer:** Took 3 quick design snapshots or log traces in a row? Ask Antigravity to *"check my last 3 screenshots"* and it will load all of them into vision simultaneously!
* ⚡ **Millisecond Execution Speed:** Utilizes PowerShell's `-NoProfile` flag to skip interactive startup scripts (like Oh My Posh or Fastfetch) for silent, instantaneous execution.
* 🧹 **Automatic Self-Cleaning Cache:** Rapid UI prototyping generates tons of temp screenshots. Our helper script silently deletes cached screenshots older than 3 days so your hard drive stays clean and organized!
* 🌐 **Universal Windows Support:** Handles standard folder structures as well as modern OneDrive-redirected `Pictures\Screenshots` folders seamlessly.

---

## 📥 One-Click Installation

You can install this skill globally into your Antigravity setup in just a few seconds.

### Step 1: Clone the Repository
Open your terminal and run:
```powershell
git clone https://github.com/1himanshu1804442/antigravity-clipboard-vision.git
cd antigravity-clipboard-vision
```

### Step 2: Run the Automated Installer
Execute the included one-click installer script:
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

🎉 **That's it!** The skill is now installed globally into your `~/.gemini/config/skills/clipboard-vision` directory. It is immediately active across **all** your future Antigravity CLI chat sessions!

---

## 💡 How to Use It in Antigravity

Once installed, simply talk to Antigravity naturally using basic prompts! Here are the two core workflows:

### 1. Inspecting a Single Screen Snip
1. Press `Win + Shift + S` to open the Windows Snipping Tool and highlight any area on your screen.
2. In your Antigravity CLI session, type:
   > *"Check my clipboard and help me fix the vertical alignment on this React navbar."*
3. Antigravity automatically dumps your clipboard image to cache and inspects it instantly!

### 2. Inspecting Multiple Recent Screenshots
Did you take multiple quick screenshots while stepping through an app flow or comparing UI themes?
1. Take 2, 3, or more consecutive screen snips using `Win + Shift + S` (Windows 11 automatically saves these to your `Pictures\Screenshots` folder).
2. In your Antigravity CLI session, type:
   > *"Check my last 3 screenshots and compare the visual consistency across these pages."*
3. Antigravity dynamically fetches the newest screen snips and loads all of them into its vision engine at once!

---

## 🛠️ Architecture & Under the Hood

This skill enforces high standards of code organization, readability, and reliability:
* **Single-Threaded Apartment (`-sta`):** Native PowerShell CLI cannot safely access Windows OLE/COM clipboard memory without running in an STA architecture. Our scripts invoke `powershell.exe -sta` to guarantee 100% thread safety and zero assembly load crashes.
* **No Obscure One-Liners:** All clipboard extraction and file sorting logic is neatly decoupled into dedicated helper scripts (`scripts/save-clipboard-image.ps1` and `scripts/get-recent-screenshots.ps1`) for effortless debuggability.

---

## 🤝 Contributing & License
Built with passion by [Himanshu Yadav](https://github.com/1himanshu1804442). Open-sourced under the MIT License. Contributions, pull requests, and feedback are warmly welcomed!
