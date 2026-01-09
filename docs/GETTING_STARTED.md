# Getting Started Guide

## Prerequisite
You should be on **Arch Linux** or an Arch-based distro.
Ensure you have `git` installed.

## 1. Install Dependencies
Run the installer, it will offer to install dependencies for you.
```fish
./installer/install.fish
```
Dependencies include: `kitty`, `fish`, `fuzzel`, `thunar`, `micro`, `yay`.

## 2. Customize Your Shell
Want to use a different terminal?
```bash
shellctl set terminal alacritty
```
*Note: You must have alacritty installed.*

## 3. Keyboard Shortcuts
By default, the framework uses Hyprland.
- `Super + Q`: Terminal
- `Super + E`: File Manager
- `Super + Space`: App Launcher
- `Super + C`: Close Window
- `Super + M`: Exit Hyprland

## 4. Updates
To update the framework, simply `git pull` in the `SHELL` directory and re-run the installer if core changes were made.
