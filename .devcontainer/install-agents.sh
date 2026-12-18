#!/usr/bin/env bash
# postCreateCommand: Codex, then Claude Code; one failing does not stop the other

set -u -o pipefail

line='export PATH=$HOME/.local/bin:$PATH'
grep -qxF "$line" ~/.bashrc 2>/dev/null || echo "$line" >> ~/.bashrc

failed=""

# Unset, the installer waits for an answer on the terminal
curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=1 sh ||
    failed="$failed Codex"

curl -fsSL https://claude.ai/install.sh | bash ||
    failed="$failed ClaudeCode"

if [ -n "$failed" ]; then
    echo "install-agents: not installed:$failed. Run this script again to retry." >&2
    exit 1
fi
