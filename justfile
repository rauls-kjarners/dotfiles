# default recipe presents an interactive menu using gum
default:
    @if command -v gum > /dev/null; then \
        just $(just --summary | tr ' ' '\n' | gum choose --header "Select a recipe to run:"); \
    else \
        just --list; \
    fi

# Install packages, link configs and run setup scripts
setup:
    chezmoi init --apply --source {{justfile_directory()}}

# Update system packages and dotfile-managed tools
update:
    @topgrade

# Clean system and dotfile tool caches
clean:
    @topgrade --cleanup

# Wipe Neovim data and cache directories (fixes state corruption)
clean-nvim:
    #!/usr/bin/env bash
    rm -rf ~/.local/share/nvim
    rm -rf ~/.local/state/nvim
    rm -rf ~/.cache/nvim
