# 🚨 Recovery Guide - Black Screen Survival

> **Rule #1: Don't panic. Rule #2: There's always a TTY.**

This guide helps you recover from common disasters when using Shulker Shell Framework.

---

## Quick Recovery

```bash
# From TTY (Ctrl+Alt+F2):
~/SHELL/core/recovery/panic-mode.sh

# Or if shellctl is in PATH:
shellctl panic
```

---

## Common Scenarios

### 1. Black Screen After Login

**Symptoms**: You log in, screen goes black, no cursor, no response.

**Cause**: Usually a broken Hyprland config or missing dependency.

**Fix**:
1. Switch to TTY: `Ctrl + Alt + F2`
2. Log in with your username/password
3. Run panic mode:
   ```bash
   ~/SHELL/core/recovery/panic-mode.sh
   ```
4. You'll get a minimal Hyprland session with just basic keybinds
5. Open terminal (`Super + Return`) and run:
   ```bash
   shellctl doctor
   ```

---

### 2. Compositor Crashes Immediately

**Symptoms**: Hyprland starts then crashes within seconds.

**Cause**: Config syntax error or incompatible plugin.

**Fix**:
1. From TTY, check Hyprland logs:
   ```bash
   cat ~/.local/share/hyprland/hyprland.log | tail -50
   ```
2. Look for error messages
3. Run with minimal config:
   ```bash
   Hyprland -c ~/SHELL/core/recovery/minimal-hypr.conf
   ```

---

### 3. Terminal Won't Open

**Symptoms**: Keybind works but no terminal appears.

**Cause**: Terminal not installed or wrong registry entry.

**Fix**:
1. Check what terminal is set:
   ```bash
   shellctl get terminal
   ```
2. Check if it exists:
   ```bash
   which kitty
   ```
3. Install if missing:
   ```bash
   sudo pacman -S kitty
   ```
4. Or change to one you have:
   ```bash
   shellctl set terminal foot
   ```

---

### 4. Can't Log Into TTY

**Symptoms**: Even TTY shows errors or won't accept login.

**Cause**: Catastrophic system issue, possibly broken shell.

**Fix**:
1. Boot from Arch USB
2. Mount your root partition
3. Chroot in
4. Fix your shell:
   ```bash
   chsh -s /bin/bash yourusername
   ```

---

## Prevention Tips

### Always Snapshot Before Experimenting

```bash
shellctl snapshot before-experiment
```

### Use Experimental Mode Explicitly

```bash
shellctl mode experimental
# Do risky stuff
shellctl mode stable
```

### Check Doctor Regularly

```bash
shellctl doctor
```

---

## Emergency Links

- [Hyprland Troubleshooting](https://wiki.hyprland.org/Getting-Started/Troubleshooting/)
- [Wayland Issues](https://wiki.archlinux.org/title/Wayland)
- [Chroot Guide](https://wiki.archlinux.org/title/Chroot)

---

*Every black screen is an opportunity to learn.*
