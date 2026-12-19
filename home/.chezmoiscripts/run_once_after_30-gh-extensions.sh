#!/usr/bin/env bash
set -euo pipefail
grep -q dlvhdr/gh-dash <<<"$(gh extension list)" || gh extension install dlvhdr/gh-dash
