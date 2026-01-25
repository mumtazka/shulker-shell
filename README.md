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

## ✨ Features & Shortcuts

### 🎮 Keyboard Shortcuts (Hyprland)

All keyboard shortcuts use `Super` (Windows/Command key) as the main modifier.

#### Application Launchers
| Shortcut | Action | Service |
|----------|--------|---------|
| `Super + Q` | Open Terminal | Uses registry: `terminal` |
| `Super + E` | Open File Manager | Uses registry: `file_manager` |
| `Super + Space` | Open App Launcher | Uses registry: `launcher` |

#### Window Management
| Shortcut | Action |
|----------|--------|
| `Super + C` | Close active window |
| `Super + M` | Exit Hyprland (logout) |
| `Super + V` | Toggle floating mode |
| `Super + F` | Toggle fullscreen |

#### Focus Navigation
| Shortcut | Action |
|----------|--------|
| `Super + Left` | Move focus left |
| `Super + Right` | Move focus right |
| `Super + Up` | Move focus up |
| `Super + Down` | Move focus down |

#### Workspace Management
| Shortcut | Action |
|----------|--------|
| `Super + 1-5` | Switch to workspace 1-5 |
| `Super + Shift + 1-5` | Move window to workspace 1-5 |

---

### 🛠️ Terminal Commands (shellctl)

The `shellctl` command is the main CLI tool for managing Shulker Shell.

#### System Health & Recovery
| Command | Description | Example |
|---------|-------------|---------|
| `shellctl doctor` | Check system health, missing deps, broken symlinks | `shellctl doctor` |
| `shellctl panic` | Enter recovery mode with minimal Hyprland config | `shellctl panic` |
| `shellctl reload` | Reload Hyprland configuration | `shellctl reload` |
| `shellctl version` | Show Shulker version and installation path | `shellctl version` |

#### Configuration Management
| Command | Description | Example |
|---------|-------------|---------|
| `shellctl get <key>` | Get value from registry | `shellctl get terminal` |
| `shellctl set <key> <value>` | Set registry value | `shellctl set terminal alacritty` |
| `shellctl explain <service>` | Show detailed info about how a service works | `shellctl explain terminal` |
| `shellctl mode [stable\|experimental]` | Switch between stable/experimental modes | `shellctl mode experimental` |

**Available Registry Keys:**
- `terminal` - Terminal emulator (default: kitty)
- `file_manager` - File manager (default: thunar)
- `launcher` - Application launcher (default: fuzzel)
- `browser` - Web browser (default: firefox)
- `editor` - Text editor (default: micro)
- `mode` - System mode (stable/experimental)

#### Snapshot & Backup System
| Command | Description | Example |
|---------|-------------|---------|
| `shellctl snapshot <name>` | Create named snapshot of current config | `shellctl snapshot before-experiment` |
| `shellctl restore <name>` | Restore from a snapshot | `shellctl restore before-experiment` |
| `shellctl snapshots` | List all available snapshots | `shellctl snapshots` |

**What gets saved in snapshots:**
- Registry file (`apps.conf`)
- Hyprland configuration
- Kitty configuration
- Fish shell configuration
- Metadata (timestamp, mode, version)

#### Direct Service Launchers
| Command | Description | Example |
|---------|-------------|---------|
| `shellctl terminal` | Launch terminal from registry | `shellctl terminal` |
| `shellctl filemanager` | Launch file manager from registry | `shellctl filemanager` |
| `shellctl launcher` | Launch application launcher | `shellctl launcher` |
| `shellctl browser` | Launch web browser | `shellctl browser` |
| `shellctl editor` | Launch text editor | `shellctl editor` |

---

### 🚨 Recovery Features

#### Panic Mode
**Trigger:** `shellctl panic` or from TTY (`Ctrl + Alt + F2`)

**What it does:**
- Loads a minimal, guaranteed-working Hyprland configuration
- Bypasses all custom configs and services
- Allows you to fix broken configurations
- Provides basic window manager functionality

**When to use:**
- Black screen after login
- Hyprland won't start
- Keybindings are broken
- Display/compositor issues

#### Doctor Command
**Trigger:** `shellctl doctor`

**What it checks:**
- ✓ Core applications (kitty, thunar, fish, fuzzel, micro, firefox)
- ✓ System tools (yay, git, curl, wget, grim, slurp, wl-copy, notify-send)
- ✓ Compositor (Hyprland)
- ✓ Config symlinks and integrity
- ✓ Hardcoded apps detection (anti-pattern warning)
- ✓ Framework integrity
- ✓ Registry status

**Output:** Detailed report with warnings and errors, plus suggestions for fixes.

---

### 🔍 Explain Mode

**Trigger:** `shellctl explain <service>`

**Services available:** `terminal`, `file_manager`, `launcher`, `browser`, `editor`

**What it shows:**
- Current registry value
- Configuration file locations
- Service script path and status
- Binary availability
- How to change the setting
- Call chain (where it's invoked from)

**Example:**
```bash
shellctl explain terminal
```

**Output:**
```
🔍 Service: terminal

┌── Source ──────────────────────────────────────────┐
│ Registry Key:   terminal
│ Current Value:  kitty
│ User Config:    ~/.config/shell/apps.conf
│ Default:        core/registry/apps.conf
└────────────────────────────────────────────────────┘

┌── Execution ───────────────────────────────────────┐
│ Service Script: core/services/terminal.sh
│ Status:         ✓ Available
│ Binary:         ✓ Installed
│ Called By:      Hyprland keybind / shellctl
└────────────────────────────────────────────────────┘

┌── How to Change ───────────────────────────────────┐
│ shellctl set terminal <new_app>
│ Example: shellctl set terminal alacritty
└────────────────────────────────────────────────────┘
```

---

### 🧪 Mode System

**Modes:** `stable` (default) | `experimental`

| Mode | Description | Use Case |
|------|-------------|----------|
| **stable** | Default mode, tested features only | Daily driver, production use |
| **experimental** | Bleeding-edge features, unstable | Testing, development, experimentation |

**Commands:**
```bash
# Check current mode
shellctl mode

# Switch to experimental
shellctl mode experimental

# Switch back to stable
shellctl mode stable
```

**Best Practice:** Always create a snapshot before switching to experimental mode:
```bash
shellctl snapshot before-experimental
shellctl mode experimental
```

---

### 📦 Registry System

The registry is a centralized configuration file that defines which applications to use for different services.

**Location:** `~/.config/shell/apps.conf`  
**Default:** `~/SHELL/core/registry/apps.conf`

**How it works:**
1. Hyprland keybinds call **service scripts**, not apps directly
2. Service scripts read the **registry** to find which app to launch
3. You can change apps **without editing any config files**

**Example workflow:**
```bash
# Old way (editing multiple files)
# - Edit hyprland.conf to change terminal
# - Edit launcher configs
# - Update multiple keybinds

# New way (one command)
shellctl set terminal alacritty
# Press Super+Q → alacritty launches automatically
```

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
