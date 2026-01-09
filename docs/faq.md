# ❓ Frequently Asked Questions

## General

### What is Caelestia?

Caelestia is a **shell framework**, not a dotfiles collection. It provides:
- A central registry for your app preferences
- Service scripts that abstract app launches
- Recovery tools for when you break things
- Snapshot/restore for safe experimentation

### Is this just dotfiles?

No. Dotfiles are config files. Caelestia is an *architecture* that manages how configs are loaded, separated, and recovered.

### Why should I use this instead of copying someone's dotfiles?

Because when you copy dotfiles:
- You don't understand what they do
- You can't easily change defaults
- When things break, you're stuck

Caelestia gives you:
- Separation of concerns
- One command to recover from disasters
- The ability to change defaults without editing multiple files

---

## Installation

### What distro is supported?

**Arch Linux** is the primary target. It will work on Arch-based distros (EndeavourOS, Manjaro, etc.) but package names may differ.

### Can I use this on Ubuntu/Fedora?

Technically possible, but not recommended. You'll need to manually install all dependencies.

### What if I already have a hyprland.conf?

The installer will **back it up** before overwriting. Your original file will be at:
```
~/.config/hypr/hypr.backup.20240109_153042
```

---

## Usage

### How do I change my default terminal?

```bash
shellctl set terminal alacritty
```

The change takes effect immediately. No restart needed.

### How do I add a new app to the registry?

Edit `~/.config/shell/apps.conf`:
```ini
terminal=kitty
file_manager=thunar
music_player=spotify
```

Then create a service script if needed in `core/services/`.

### What's the difference between stable and experimental mode?

| Mode | Description |
|------|-------------|
| `stable` | Conservative defaults, no risky features |
| `experimental` | Bleeding-edge features, aggressive animations |

Switch with:
```bash
shellctl mode experimental
```

---

## Recovery

### I have a black screen. What do I do?

1. `Ctrl + Alt + F2` to switch to TTY
2. Log in
3. Run `shellctl panic` or `~/SHELL/core/recovery/panic-mode.sh`

### What does panic mode do?

- Kills all running compositors
- Loads a minimal, known-good Hyprland config
- Disables all plugins and quickshell
- Gives you a working terminal to debug

### How do I restore a snapshot?

```bash
shellctl snapshots        # List available
shellctl restore <name>   # Restore one
```

---

## Troubleshooting

### shellctl command not found

Add the bin folder to your PATH. In fish:
```fish
set -U fish_user_paths ~/SHELL/bin $fish_user_paths
```

### hyprctl: command not found

You're not in a Hyprland session, or Hyprland isn't installed:
```bash
sudo pacman -S hyprland
```

### My keybindings don't work

Check if the service scripts exist and are executable:
```bash
ls -la ~/SHELL/core/services/
```

Run one manually to test:
```bash
~/SHELL/core/services/terminal.sh
```

---

*Still stuck? Open an issue on GitHub.*
