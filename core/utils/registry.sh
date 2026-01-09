#!/bin/sh
# registry.sh - Read values from the Shulker Shell registry
# Part of Shulker Shell Framework
#
# This utility provides the get_registry_val function which:
# 1. Checks user override (~/.config/shell/apps.conf)
# 2. Falls back to framework defaults
# 3. Returns a hardcoded fallback if all else fails

# Determine SHULKER_ROOT dynamically
if [ -z "$SHULKER_ROOT" ]; then
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
    SHULKER_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
fi

get_registry_val() {
    key="$1"
    default_val="$2"
    
    # 1. Check user override first
    user_registry="$HOME/.config/shell/apps.conf"
    if [ -f "$user_registry" ]; then
        val=$(grep "^${key}=" "$user_registry" 2>/dev/null | cut -d'=' -f2- | head -1)
        if [ -n "$val" ]; then
            echo "$val"
            return 0
        fi
    fi
    
    # 2. Check framework defaults
    default_registry="$SHULKER_ROOT/core/registry/apps.conf"
    if [ -f "$default_registry" ]; then
        val=$(grep "^${key}=" "$default_registry" 2>/dev/null | cut -d'=' -f2- | head -1)
        if [ -n "$val" ]; then
            echo "$val"
            return 0
        fi
    fi
    
    # 3. Return hardcoded fallback
    echo "$default_val"
    return 0
}
