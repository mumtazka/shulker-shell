# � Shulker Shell Framework

> **A modular shell framework for people who break their systems — and rebuild them better.**

[![Arch Linux](https://img.shields.io/badge/Arch-Linux-1793D1?logo=arch-linux&logoColor=white)](https://archlinux.org/)
[![Wayland](https://img.shields.io/badge/Wayland-Native-FFBC00?logo=wayland&logoColor=black)](https://wayland.freedesktop.org/)
[![Hyprland](https://img.shields.io/badge/Hyprland-Compositor-00D4FF)](https://hyprland.org/)
[![Safe to Break](https://img.shields.io/badge/Safe-To%20Break-00C853)](/)
[![Recoverable](https://img.shields.io/badge/Always-Recoverable-9b59b6)](/)

---

## What is Shulker?

Shulker is a **shell framework**, not a dotfiles collection.

Think of it like a Minecraft Shulker Box — a portable container that holds your configs, tools, and preferences in an organized, recoverable way.

### What Shulker IS:
- ✅ A modular architecture for your shell environment
- ✅ A registry system that makes switching apps trivial
- ✅ A recovery system for when you break things
- ✅ A framework designed for experimentation

### What Shulker IS NOT:
- ❌ A rice or theme pack
- ❌ A one-click installer that hides complexity
- ❌ Magic that works without understanding

---

## 🧨 Philosophy

**Breaking things is how you learn.** We don't prevent mistakes — we make recovery trivial.

| Principle | Meaning |
|-----------|---------|
| **Logic ≠ Config** | Hyprland keybinds call services, not apps |
| **Registry First** | All apps defined in one place |
| **Vendor = Read-Only** | Never modify imported configs |
| **Recovery Always Works** | Panic mode works even with broken configs |
| **No Hardcoded Paths** | Framework relocatable |

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🚨 **Panic Mode** | One command to escape black screens |
| 📸 **Snapshots** | Save and restore your config state |
| 🔍 **Explain Mode** | Understand where any setting comes from |
| 🩺 **Doctor** | Diagnose missing deps, broken symlinks |
| 🔄 **Registry** | Switch apps without editing configs |
| 🧪 **Modes** | Stable vs Experimental modes |

---

## 📋 Requirements

| Requirement | Details |
|-------------|---------|
| **OS** | Arch Linux (or Arch-based) |
| **Compositor** | Hyprland |
| **Shell** | Fish (recommended) |
| **AUR Helper** | yay |

### Core Dependencies

```
kitty fish fuzzel thunar micro firefox
git curl wget yay grim slurp wl-clipboard notify-send
```

---

## 🚀 Installation

```bash
git clone https://github.com/your-repo/shulker-shell.git ~/SHELL
cd ~/SHELL
./installer/install.fish
```

### Install Options

| Flag | Description |
|------|-------------|
| `--minimal` | Bare minimum for recovery |
| `--repair` | Fix broken install without overwriting |
| `--help` | Show usage |

---

## 🎮 Usage

### The CLI: `shellctl`

```bash
shellctl help             # Show all commands
shellctl doctor           # Check system health
shellctl panic            # Enter recovery mode
shellctl version          # Show version and location
shellctl snapshot work    # Save current state
shellctl restore work     # Restore from snapshot
shellctl explain terminal # How terminal service works
```

### Changing Default Apps

```bash
# Old way (editing multiple config files)
# New way (one command)
shellctl set terminal alacritty
```

### Default Keybindings

| Keys | Action |
|------|--------|
| `Super + Q` | Terminal |
| `Super + E` | File Manager |
| `Super + Space` | Launcher |
| `Super + C` | Close Window |
| `Super + M` | Exit |

---

## 🚨 Recovery (Black Screen Survival)

1. Switch to TTY: `Ctrl + Alt + F2`
2. Log in
3. Run: `shellctl panic`

See [docs/recovery.md](docs/recovery.md) for detailed guide.

---

## 🚫 What NOT To Do

| ❌ Don't | ✅ Do Instead |
|----------|---------------|
| Edit `core/` files | Create overrides in `~/.config/shell/` |
| Hardcode apps in hyprland.conf | Use `core/services/terminal.sh` |
| Delete SHELL folder | Use `shellctl snapshot` first |

---

## 📂 Architecture

```
SHELL/
├── 🧠 core/           # IMMUTABLE LOGIC (don't edit)
│   ├── registry/      # apps.conf - defaults
│   ├── services/      # App launchers
│   ├── recovery/      # Panic mode
│   ├── utils/         # Helpers
│   └── state/         # Snapshots
│
├── ⚙️ defaults/        # Copied to ~/.config on install
│   ├── kitty/
│   ├── hypr/
│   └── fish/
│
├── 📦 vendor/         # External themes (read-only)
│
├── 🛠️ bin/            # CLI tools
│   └── shellctl
│
└── 💿 installer/      # Installation scripts
```

---

## 🧪 Testing

### Recommended Test Environment

- **VM**: QEMU/KVM or VirtualBox
- **Specs**: 2 cores, 4GB RAM, no GPU passthrough needed
- **Display**: Software rendering works fine

### Test Matrix

| Scenario | Command | Expected |
|----------|---------|----------|
| Fresh install | `./install.fish` | Completes without error |
| Missing binary | `shellctl terminal` (no kitty) | Error message, no crash |
| Broken registry | Delete apps.conf | Recreates from defaults |
| Panic mode | `shellctl panic` | Minimal Hyprland starts |

---

## 🔄 Updates

```bash
cd ~/SHELL
git pull
./installer/install.fish --repair
```

---

## 🗑️ Uninstall

Shulker doesn't deeply integrate with your system. To remove:

1. Remove configs: `rm -rf ~/.config/{kitty,fish,hypr,shell}`
2. Remove framework: `rm -rf ~/SHELL`
3. Optionally restore backups (`.backup.*` files)

---

## ❓ FAQ

**Q: My screen is black after login**
A: Switch to TTY (`Ctrl+Alt+F2`), run `shellctl panic`

**Q: How do I switch terminals?**
A: `shellctl set terminal alacritty`

**Q: Is this safe to daily drive?**
A: Yes, if you use snapshots before experiments.

**Q: Can I relocate the SHELL folder?**
A: Yes, paths are resolved dynamically.

---

## 📜 License

MIT — Do what you want. Break things. Build things.

---

*Built with 🟪 for the Arch Linux community.*
