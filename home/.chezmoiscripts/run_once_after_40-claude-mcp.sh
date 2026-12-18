#!/usr/bin/env bash
set -euo pipefail
claude mcp get playwright >/dev/null 2>&1 || claude mcp add playwright -s user -- npx @playwright/mcp@latest --headless
