#!/bin/sh
# launcher.sh - Launch the registered app launcher
# Part of Shulker Shell Framework

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SHULKER_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

. "$SHULKER_ROOT/core/utils/registry.sh"

cmd=$(get_registry_val "launcher" "fuzzel")

if ! command -v "$cmd" >/dev/null 2>&1; then
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -u critical "Shulker Shell" "Launcher '$cmd' not found."
    fi
    echo "ERROR: Launcher '$cmd' not found." >&2
    exit 1
fi

exec "$cmd" "$@"
