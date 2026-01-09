#!/bin/sh
# safe-env.sh - Sets a minimal, known-good environment for recovery
# This script is sourced, not executed.

# Panic mode indicator - services will check this and use hardcoded fallbacks
export SHELL_PANIC_MODE=1

# Force known-good XDG values
export XDG_CURRENT_DESKTOP=Hyprland
export XDG_SESSION_TYPE=wayland

# Disable any experimental features
export SHELL_MODE=stable

# Use hardcoded terminal fallback
export TERMINAL=kitty

# Minimal PATH (in case user broke it)
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$HOME/.local/bin"

# Disable any custom shell integrations that might cause issues
unset STARSHIP_CONFIG
unset FISH_CONFIG

echo "[SAFE-ENV] Recovery environment loaded."
echo "[SAFE-ENV] SHELL_PANIC_MODE=1"
