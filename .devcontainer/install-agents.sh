#!/usr/bin/env bash
# postStartCommand: installs Codex, then Claude Code, when missing

set -u -o pipefail

line='export PATH=$HOME/.local/bin:$PATH'
grep -qxF "$line" ~/.bashrc 2>/dev/null || echo "$line" >> ~/.bashrc
export PATH="$HOME/.local/bin:$PATH"

failed=""

if [ ! -x ~/.local/bin/codex ]; then
    # Unset, the installer waits for an answer on the terminal
    curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=1 sh ||
        failed="$failed Codex"
fi

if [ ! -x ~/.local/bin/claude ]; then
    # Its installer downloads the program first and prints nothing meanwhile
    echo "install-agents: downloading Claude Code. Nothing is shown until the download ends."
    curl -fsSL https://claude.ai/install.sh | bash ||
        failed="$failed ClaudeCode"
fi

if [ -n "$failed" ]; then
    echo "install-agents: not installed:$failed. The next start tries again." >&2
    exit 1
fi
echo "install-agents: Codex and Claude Code are installed."
