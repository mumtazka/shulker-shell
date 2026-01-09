#!/bin/sh
# browser.sh - Launch the registered browser
# Part of Shulker Shell Framework

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SHULKER_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

. "$SHULKER_ROOT/core/utils/registry.sh"

cmd=$(get_registry_val "browser" "firefox")

if ! command -v "$cmd" >/dev/null 2>&1; then
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -u critical "Shulker Shell" "Browser '$cmd' not found."
    fi
    echo "ERROR: Browser '$cmd' not found." >&2
    exit 1
fi

exec "$cmd" "$@"
