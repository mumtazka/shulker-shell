#!/bin/sh
# filemanager.sh - Launch the registered file manager
# Part of Shulker Shell Framework

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SHULKER_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

. "$SHULKER_ROOT/core/utils/registry.sh"

cmd=$(get_registry_val "file_manager" "thunar")

if ! command -v "$cmd" >/dev/null 2>&1; then
    if command -v notify-send >/dev/null 2>&1; then
        notify-send -u critical "Shulker Shell" "File manager '$cmd' not found."
    fi
    echo "ERROR: File manager '$cmd' not found." >&2
    exit 1
fi

exec "$cmd" "$@"
