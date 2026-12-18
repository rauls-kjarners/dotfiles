#!/usr/bin/env bash
set -euo pipefail
# The native installer puts claude in ~/.local/bin, which may not be on PATH yet.
export PATH="$HOME/.local/bin:$PATH"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
claude mcp get playwright >/dev/null 2>&1 || claude mcp add playwright -s user -- npx @playwright/mcp@latest --headless
