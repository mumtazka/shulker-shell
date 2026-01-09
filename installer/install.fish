#!/usr/bin/env fish

# ============================================
# Shulker Shell Framework - Installer
# ============================================
# 
# Usage:
#   ./install.fish          # Full interactive install
#   ./install.fish --minimal # Minimal install (panic mode config)
#   ./install.fish --repair  # Fix broken install without overwriting user configs
#

set SHULKER_ROOT (dirname (dirname (status current-filename)))
set CONFIG_DIR "$HOME/.config"
set BACKUP_TIMESTAMP (date +%Y%m%d_%H%M%S)

# Parse arguments
set INSTALL_MODE "full"
for arg in $argv
    switch $arg
        case "--minimal"
            set INSTALL_MODE "minimal"
        case "--repair"
            set INSTALL_MODE "repair"
        case "--help" "-h"
            echo "Shulker Shell Framework Installer"
            echo ""
            echo "Usage: ./install.fish [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  --minimal   Install bare minimum for recovery"
            echo "  --repair    Fix broken install without overwriting user configs"
            echo "  --help      Show this message"
            exit 0
    end
end

# Colors
set GREEN (set_color green)
set YELLOW (set_color yellow)
set RED (set_color red)
set BLUE (set_color blue)
set BOLD (set_color --bold)
set RESET (set_color normal)

function info
    echo -e "$BLUE[INFO]$RESET $argv"
end

function success
    echo -e "$GREEN[OK]$RESET $argv"
end

function warn
    echo -e "$YELLOW[WARN]$RESET $argv"
end

function error
    echo -e "$RED[ERROR]$RESET $argv"
end

function header
    echo ""
    echo "$BOLD============================================$RESET"
    echo "$BOLD $argv $RESET"
    echo "$BOLD============================================$RESET"
    echo ""
end

function prompt_confirm
    while true
        read -l -P "$YELLOW$argv [y/N] $RESET" confirm
        switch $confirm
            case Y y
                return 0
            case '' N n
                return 1
        end
    end
end

# ============================================
# HEADER
# ============================================

header "🟪 Shulker Shell Framework"
echo "A shell for people who break their systems — and rebuild them better."
echo ""
echo "Install mode: $BOLD$INSTALL_MODE$RESET"
echo ""

# ============================================
# 1. DISTRO CHECK
# ============================================

header "1. Checking Distribution"

if test -f /etc/arch-release
    success "Arch Linux detected."
else
    warn "Not running on Arch Linux."
    warn "This framework is designed for Arch. Some features may not work."
    if not prompt_confirm "Continue anyway?"
        exit 1
    end
end

# ============================================
# 2. PREVIOUS INSTALL CHECK
# ============================================

header "2. Checking Previous Installation"

set BROKEN_INSTALL 0

# Check for orphaned symlinks
for config in kitty fish hypr shell
    set path "$CONFIG_DIR/$config"
    if test -L "$path"
        if not test -e "$path"
            warn "Broken symlink: $path"
            set BROKEN_INSTALL 1
        end
    end
end

# Check if core exists
if not test -d "$SHULKER_ROOT/core"
    error "Core directory missing! Repository may be corrupted."
    set BROKEN_INSTALL 1
end

if test $BROKEN_INSTALL -eq 1
    warn "Previous installation appears broken."
    if test "$INSTALL_MODE" != "repair"
        info "Consider running: ./install.fish --repair"
    end
end

# ============================================
# 3. DEPENDENCY CHECK
# ============================================

header "3. Checking Dependencies"

if test "$INSTALL_MODE" = "minimal"
    set deps kitty fish
else
    set deps kitty fish fuzzel micro thunar git curl wget btop grim slurp wl-clipboard
end

set missing_deps
for dep in $deps
    if not type -q $dep
        set -a missing_deps $dep
        echo "  $RED✗$RESET $dep"
    else
        echo "  $GREEN✓$RESET $dep"
    end
end

if test (count $missing_deps) -gt 0
    echo ""
    warn "Missing: $missing_deps"
    
    if prompt_confirm "Install missing dependencies?"
        if type -q yay
            info "Installing with yay..."
            yay -S --needed $missing_deps
        else if type -q pacman
            info "Installing with pacman..."
            sudo pacman -S --needed $missing_deps
        else
            error "No package manager found. Install manually."
        end
    end
else
    success "All dependencies found."
end

# ============================================
# 4. SETUP CONFIGS
# ============================================

header "4. Setting Up Configurations"

function backup_and_copy
    set name $argv[1]
    set src "$SHULKER_ROOT/defaults/$name"
    set dest "$CONFIG_DIR/$name"
    
    if not test -d "$src"
        if not test -f "$src"
            warn "Source not found: $src"
            return
        end
    end
    
    echo ""
    info "Configuring $name..."
    
    if test -e "$dest" -o -L "$dest"
        if test "$INSTALL_MODE" = "repair"
            # In repair mode, only fix if broken
            if test -L "$dest" && not test -e "$dest"
                info "Removing broken symlink: $dest"
                rm "$dest"
                cp -r "$src" "$dest"
                success "Restored $name"
            else
                info "Skipping $name (repair mode, config exists)"
            end
        else
            if prompt_confirm "Backup and replace $name?"
                set backup_path "$dest.backup.$BACKUP_TIMESTAMP"
                mv "$dest" "$backup_path"
                success "Backed up to $backup_path"
                cp -r "$src" "$dest"
                success "Installed $name"
            else
                info "Skipping $name"
            end
        end
    else
        if test "$INSTALL_MODE" = "repair"
            cp -r "$src" "$dest"
            success "Restored missing $name"
        else
            if prompt_confirm "Install $name config?"
                cp -r "$src" "$dest"
                success "Installed $name"
            else
                info "Skipping $name"
            end
        end
    end
end

if test "$INSTALL_MODE" = "minimal"
    # Minimal install - just use panic mode config
    info "Installing minimal configuration..."
    
    mkdir -p "$CONFIG_DIR/hypr"
    cp "$SHULKER_ROOT/core/recovery/minimal-hypr.conf" "$CONFIG_DIR/hypr/hyprland.conf"
    success "Installed minimal hyprland.conf"
    
else
    # Full or repair install
    backup_and_copy "kitty"
    backup_and_copy "fish"
    backup_and_copy "hypr"
    backup_and_copy "thunar"
end

# ============================================
# 5. REGISTRY SETUP
# ============================================

header "5. Setting Up Registry"

set registry_dir "$CONFIG_DIR/shell"
set registry_file "$registry_dir/apps.conf"

if not test -d "$registry_dir"
    mkdir -p "$registry_dir"
end

if not test -f "$registry_file"
    cp "$SHULKER_ROOT/core/registry/apps.conf" "$registry_file"
    success "Created registry at $registry_file"
else
    if test "$INSTALL_MODE" = "repair"
        info "Registry exists, skipping (repair mode)"
    else
        info "Registry exists at $registry_file"
        if prompt_confirm "Reset registry to defaults?"
            cp "$SHULKER_ROOT/core/registry/apps.conf" "$registry_file"
            success "Registry reset"
        end
    end
end

# ============================================
# 6. PATH SETUP
# ============================================

header "6. Setting Up CLI"

if not contains "$SHULKER_ROOT/bin" $PATH
    warn "$SHULKER_ROOT/bin is not in your PATH"
    
    if prompt_confirm "Add to fish PATH?"
        set -U fish_user_paths $SHULKER_ROOT/bin $fish_user_paths
        success "Added to fish_user_paths"
    else
        echo ""
        info "Add this to your shell config manually:"
        echo "  export PATH=\"\$PATH:$SHULKER_ROOT/bin\""
    end
else
    success "shellctl is in PATH"
end

# ============================================
# 7. INITIAL SNAPSHOT
# ============================================

if test "$INSTALL_MODE" = "full"
    header "7. Creating Initial Snapshot"
    
    if prompt_confirm "Create a 'fresh-install' snapshot?"
        "$SHULKER_ROOT/bin/shellctl" snapshot fresh-install
    end
end

# ============================================
# COMPLETE
# ============================================

header "✅ Installation Complete!"

echo "Next steps:"
echo ""
echo "  1. Log out and log back in (or run: exec fish)"
echo "  2. Start Hyprland"
echo "  3. Run: shellctl doctor"
echo ""
echo "If something breaks:"
echo "  • Switch to TTY: Ctrl+Alt+F2"
echo "  • Run: shellctl panic"
echo ""
echo "Happy hacking! 🚀"
