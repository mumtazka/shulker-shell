# 🐚 Caelestia Shell Framework

> **A production-quality, AI-ready shell framework for Arch Linux.**

Welcome! This is not just a collection of dotfiles. It is a **modular framework** designed to make your Linux desktop (Hyprland) easier to manage, safer to upgrade, and simpler to customize.

---

## ✨ Features

- **🧱 Modular Architecture**: Clean separation between core logic, default configs, and your personal changes.
- **🛡️ Safety First**: The installer *never* deletes your files. It backs up everything before making changes.
- **🔄 Registry System**: Switch default apps (like terminal or file manager) instantly without editing complex config files.
- **🔧 CLI Tool (`shellctl`)**: A dedicated tool to manage your shell health and settings.
- **📦 Out-of-the-Box**: Comes with sensible defaults for **Kitty**, **Fish**, **Thunar**, and **Hyprland**.

---

## 📋 Requirements

Before you start, ensure you are running **Arch Linux** (or an Arch-based distro) and have an internet connection.

The installer will handle most dependencies, but it helps to have:
- `git`
- `yay` (or another AUR helper)

---

## 🚀 Installation Guide

### 1. Download the Framework
Clone this repository to a safe location (we recommend keeping it, as it serves as the "brain" of your shell).

```bash
git clone https://github.com/your-repo/SHELL.git ~/SHELL
cd ~/SHELL
```

### 2. Run the Installer
We have a friendly, interactive installer written in Fish.

```fish
./installer/install.fish
```

**What it does:**
1.  Checks if you are on Arch Linux.
2.  Checks for required tools (`kitty`, `fish`, `fuzzel`, etc.) and offers to install them via `yay`.
3.  Backs up your existing configs in `~/.config/` (e.g., `kitty.backup.2023...`).
4.  Copies the framework's default configurations.
5.  Sets up the App Registry.

---

## 🎮 How to Use

### The "Registry" (Changing your Default Apps)
In traditional dotfiles, if you want to switch from **Kitty** to **Alacritty**, you have to find every config file where you wrote `kitty` and change it.

**In Caelestia, you just do this:**

```bash
shellctl set terminal alacritty
```

**Done.**
Your Hyprland keybindings call a *service script* (`core/services/terminal.sh`), which looks up your preference in the registry.

### Core Keybindings (Hyprland)

| Key Combination | Action |
| :--- | :--- |
| `Super` + `Q` | Open Terminal (defined in registry) |
| `Super` + `E` | Open File Manager |
| `Super` + `Space` | Open App Launcher |
| `Super` + `W` | Open Browser |
| `Super` + `C` | Close Active Window |
| `Super` + `M` | Exit/Logout |

### The CLI Tool: `shellctl`

Use `shellctl` to manage your system.

**Check System Health:**
```bash
shellctl doctor
```
*Prints a report of missing dependencies or configuration issues.*

**Get Current Settings:**
```bash
shellctl get terminal
# Output: kitty
```

**Launch Apps Manually (via Service Layer):**
```bash
shellctl terminal
shellctl browser
```

---

## 📂 Folder Structure Explained

For the curious, here is how the magic happens:

```text
SHELL/
├── 🧠 core/           # THE BRAIN (Do not edit)
│   ├── registry/      # Database of your preferred apps
│   ├── services/      # Scripts that launch your apps
│   └── utils/         # Helper functions
│
├── ⚙️ defaults/        # SENSIBLE DEFAULTS
│   ├── kitty/         # Default terminal config
│   ├── hypr/          # Default window manager config
│   └── fish/          # Default shell config
│
├── 📦 vendor/         # EXTERNAL THEMES
│   └── caelestia/     # Visual assets (read-only)
│
├── 🛠️ bin/            # TOOLS
│   └── shellctl       # The CLI utility
│
└── 💿 installer/      # INSTALL SCRIPTS
```

---

## ❓ FAQ

**Q: Can I customize the config files?**
A: Yes! Once installed, the configs live in your `~/.config/` folder. You can edit them there. However, the *framework logic* stays in `~/SHELL/core`.

**Q: How do I update Caelestia?**
A: Go to `~/SHELL`, run `git pull`, and re-run `./installer/install.fish`. It will ask if you want to overwrite your configs (say "No" if you want to keep your custom changes, say "Yes" if you want the latest defaults).

**Q: Is this safe?**
A: **Yes.** The installer never deletes files. It moves existing configs to a backup file (e.g., `~/.config/kitty.backup...`).

---

*Built with ❤️ for the Linux Community.*
