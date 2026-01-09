#!/bin/sh
# panic-mode.sh - Emergency recovery script
# Part of Shulker Shell Framework
#
# Run this when your compositor is broken and you're staring at a black screen.
#
# USAGE (from TTY):
#   ~/SHELL/core/recovery/panic-mode.sh
#
# OR via shellctl:
#   shellctl panic

# Resolve paths dynamically
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SHULKER_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
RECOVERY_DIR="$SCRIPT_DIR"

echo "============================================"
echo "  🚨 SHULKER PANIC MODE 🚨"
echo "============================================"
echo ""
echo "Framework: $SHULKER_ROOT"
echo ""

# Step 1: Kill any running compositor/UI
echo "[1/4] Killing existing sessions..."
pkill -9 Hyprland 2>/dev/null
pkill -9 quickshell 2>/dev/null
pkill -9 waybar 2>/dev/null
pkill -9 ags 2>/dev/null
sleep 1

# Step 2: Source safe environment
echo "[2/4] Loading safe environment..."
if [ -f "$RECOVERY_DIR/safe-env.sh" ]; then
    . "$RECOVERY_DIR/safe-env.sh"
else
    echo "  [WARN] safe-env.sh not found, using defaults"
    export SHELL_PANIC_MODE=1
    export XDG_CURRENT_DESKTOP=Hyprland
fi

# Step 3: Verify terminal exists
echo "[3/4] Checking for terminal..."
TERMINAL=""
if command -v kitty >/dev/null 2>&1; then
    TERMINAL="kitty"
    echo "  ✓ kitty found"
elif command -v foot >/dev/null 2>&1; then
    TERMINAL="foot"
    echo "  ✓ foot found (fallback)"
elif command -v alacritty >/dev/null 2>&1; then
    TERMINAL="alacritty"
    echo "  ✓ alacritty found (fallback)"
elif command -v xterm >/dev/null 2>&1; then
    TERMINAL="xterm"
    echo "  ✓ xterm found (last resort)"
else
    echo "  ✗ No terminal found!"
    echo "    Install one: sudo pacman -S kitty"
    exit 1
fi
export TERMINAL

# Step 4: Launch minimal Hyprland
echo "[4/4] Launching minimal Hyprland..."
echo ""
echo "╔══════════════════════════════════════════╗"
echo "║  Press Super+Return to open a terminal  ║"
echo "║  Run 'shellctl doctor' to diagnose      ║"
echo "╚══════════════════════════════════════════╝"
echo ""

if [ -f "$RECOVERY_DIR/minimal-hypr.conf" ]; then
    exec Hyprland -c "$RECOVERY_DIR/minimal-hypr.conf"
else
    echo "❌ minimal-hypr.conf not found!"
    echo "   Your Shulker installation is corrupted."
    exit 1
fi
