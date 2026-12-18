#!/usr/bin/env bash
set -euo pipefail
[ -f ~/.local/bin/agy ] || curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- --dir ~/.local/bin
