#!/bin/sh
# terminal.sh - Launch the registered terminal emulator
# Part of Shulker Shell Framework
#
# This script is called by Hyprland keybinds, not the terminal directly.
# It reads the "terminal" key from the registry and launches it.

# Resolve SHULKER_ROOT dynamically (relative to this script)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SHULKER_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Source registry utility
. "$SHULKER_ROOT/core/utils/registry.sh"

# Get terminal from registry
cmd=$(get_registry_val "terminal" "kitty")

# Validate binary exists
if ! command -v "$cmd" >/dev/null 2>&1; then
    # Try to notify user
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -u critical "Shulker Shell" "Terminal '$cmd' not found. Install it or run: shellctl set terminal <your-terminal>"
    fi
    echo "ERROR: Terminal '$cmd' not found." >&2
    exit 1
fi

# Launch terminal
exec "$cmd" "$@"
