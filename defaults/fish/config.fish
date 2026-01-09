# defaults/fish/config.fish

if status is-interactive
    # Commands to run in interactive sessions can go here
    set -g fish_greeting

    # Environment
    set -gx EDITOR micro
    set -gx TERMINAL kitty
    set -gx BROWSER firefox

    # Aliases
    alias ls="expected_ls" # Placeholder if user wants special ls
    if type -q eza
        alias ls="eza --icons"
        alias ll="eza -l --icons"
        alias la="eza -la --icons"
    else
        alias ll="ls -l"
        alias la="ls -la"
    end

    alias cat="bat"
    alias grep="rg"
    
    # Prompt (using starship if available, else simple)
    if type -q starship
        starship init fish | source
    end
end

# Add shell-cli to path if sourcing from shell root (optional)
# set -gx PATH $PATH /home/munas/SHELL/bin
