# Architecture Overview

This framework is built on the philosophy of **Separation of Concerns**.

## Directory Structure

- `core/`: **Immutable Logic**. Do not edit files here unless you are developing the framework. 
  - `registry/`: Defines what apps are available.
  - `services/`: POSIX scripts that launch apps based on the registry.
- `defaults/`: **Mutable Configs**. These are copied to your user directory (`~/.config`) during install.
- `vendor/`: **External Assets**. Themes and assets from other projects (e.g., Caelestia UI).

## The Registry System

Instead of hardcoding apps in your `hyprland.conf` or `sxhkdrc`, you use the **Service Layer**.

**Bad:**
```bash
bind = SUPER, Q, exec, kitty
```

**Good:**
```bash
bind = SUPER, Q, exec, /path/to/core/services/terminal.sh
```

This acts as a redirection layer. `terminal.sh` looks up "terminal" in `apps.conf` and launches it. This allows you to switch from Kitty to Alacritty instantly without reloading Hyprland or editing config files.
