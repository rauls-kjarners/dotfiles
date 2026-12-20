# Dotfiles 🚀

Cross-platform dotfiles for Linux and macOS. Features a unified Gruvbox Dark / Light theme that auto-switches with the OS, and ergonomic keyboard mappings (`j k l ;` instead of `h j k l`).

Uses **Homebrew** and **Mise** for native OS package management, ensuring perfect compatibility with enterprise EDR/security policies.

## 📦 Prerequisites

1. Install [Homebrew](https://brew.sh/)
2. Install `just` and `chezmoi`:

   ```sh
   brew install just chezmoi
   ```

## 🚀 Installation

To install all tools, link all configurations, and set up the environment natively, run:

```sh
just setup
```

[chezmoi](https://www.chezmoi.io/) manages the home directory from `home/`, in [symlink mode](https://www.chezmoi.io/reference/configuration-file/variables/#mode): each plain file in `home/` is linked to its place in `$HOME`, so edits in either place change the repo. Templates (`*.tmpl`) are rendered and copied.

| Path                                                 | Purpose                                                          |
| ---------------------------------------------------- | ---------------------------------------------------------------- |
| `home/`                                              | Files under their chezmoi target names (`private_dot_config/…`)  |
| `home/.chezmoiscripts/`                              | Setup scripts; each reruns when its input changes                |
| `home/private_dot_local/private_share/switch_theme/` | Base configs and dark/light fragments that `switch_theme` merges |
| `Brewfile`, `linux/`                                 | Packages, Flatpaks and Distrobox containers                      |
| `vimium/`                                            | Vimium C options to import by hand                               |

[nix-config](https://github.com/rauls-kjarners/nix-config) (NixOS-WSL) links its app configs straight to files in `home/`. Renaming or moving a shared file there breaks that link until nix-config follows.

- Preview changes: `chezmoi diff`
- Apply changes: `chezmoi apply`
- Install the git hooks: `pre-commit install`

### 📝 Post-Install / First Run

1. **Neovim**: `just setup` clones the external Neovim config to `../nvim-config` and links it.
2. **Browser (Tridactyl)**: Run `:installnative` in the browser and execute the downloaded script to enable native messaging. Then run `source ~/.config/tridactyl/tridactylrc`.

## 📂 Architecture & Core Tools

### 🖥️ Herdr (Multiplexer)

Primary workspace multiplexer, pre-configured for ergonomic use and seamless integration. Zellij remains configured as a fallback/backup.
Movement keys mirror Neovim: `j=left`, `k=down`, `l=up`, `;=right`.

| Keybind                | Action           |
| ---------------------- | ---------------- |
| `Alt + j/k/l/;`        | Navigate panes   |
| `Prefix+Shift+j/k/l/;` | Swap panes       |
| `Alt + 1..9`           | Switch workspace |

### 🌐 Browser Navigation (Tridactyl & Vimium C)

Brings Neovim-like keyboard navigation to web browsers.

- **Movement**: `j=left`, `k=down`, `l=up`, `;=right` for ergonomic home-row usage.
- **Tridactyl** (Zen Browser / Firefox):
  - **External Editor**: `<C-i>` in any text box opens a **Wezterm** window running Neovim to write web comments natively.
  - **Hints**: Bound to left-hand keys (`sadfqewcxz`) so the right hand never leaves movement keys.
- **Vimium C** (Chromium): Configured with the same custom mappings and hint logic.

### 💻 IDE (IdeaVim)

Provides JetBrains IDEs with the custom `j k l ;` motion layout, matching the Neovim and Herdr workflows. Integrates plugins like Flash, Dial, and matches LazyVim keybinds for native IDE actions.

### 🔗 Common Aliases

- `lzg`: Launches `lazygit`
- `lzd`: Launches `lazydocker`
- `lzs`: Launches `lazysql`
- `y`: Launches `yazi` and automatically `cd`s to the last directory on exit.
- `zj` / `zjc`: Attach to main Zellij session (`zjc` uses compact mode).
- `box`: Alias for `distrobox`.
- `dark` / `light`: Manually force a theme switch (`switch_theme dark|light`).
- `update`: Calls `topgrade` directly to update all system packages and dotfile-managed tools.

## 🤖 Unified System Automation (Justfile)

Uses a unified `justfile` to provide a seamless setup and update experience:

| Command           | Description                                                        |
| ----------------- | ------------------------------------------------------------------ |
| `just setup`      | Runs `chezmoi init --apply`: installs packages and links configs.  |
| `just update`     | The daily driver: topgrade (brew, mise, fisher…).                  |
| `just clean`      | Runs `topgrade --cleanup`: cleans caches of all managed tools.     |
| `just clean-nvim` | Wipes Neovim data/cache directories (`~/.local/share/nvim`, etc.). |

## 🖥️ Terminals & Theme Switching

Dynamic theme switching architecture:

1. **Terminal GUI**: WezTerm, Ghostty, and Herdr query the OS for Dark/Light mode and switch automatically using built-in original Gruvbox themes.
2. **CLI Tools (Zellij, Bat, Btop, delta, fzf, yazi, lazydocker, pgcli, tealdeer, glamour…)**: The `switch_theme dark|light` fish function rewrites their configs with native Gruvbox Material themes. lazygit follows the terminal appearance itself; K9s stays dark.
   - **macOS**: `dark-notify` runs as a `launchd` user agent; it calls `switch_theme <mode>` on startup and on every Appearance change.
   - **Linux**: A `systemd` user service watches for theme changes and calls `switch_theme`.
