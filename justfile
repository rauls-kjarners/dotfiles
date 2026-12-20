# Pick a recipe with gum, or list them without it
default:
    @if command -v gum >/dev/null; then \
        recipe=$(just --summary | tr ' ' '\n' | grep -vx default | gum choose --header "Select a recipe to run:") && just "$recipe"; \
    else \
        just --list; \
    fi

# Install packages, link configs and run setup scripts
setup:
    chezmoi init --apply --source {{ justfile_directory() }}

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
