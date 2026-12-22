# AGENTS.md

- When you rename, move or delete a file or directory under `home/`, grep `../nix-config/home` for its path relative to `home/`. Update any links, then run `just check-links` in `../nix-config`.
