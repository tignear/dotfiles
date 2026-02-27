#!/bin/bash

if ! command -v pnpm &> /dev/null; then
    echo "pnpm not found. Installing via standalone script..."
    curl -fsSL https://get.pnpm.io/install.sh | SHELL="$(which bash)" bash -
    
    export PNPM_HOME="$HOME/.local/share/pnpm"
    export PATH="$PNPM_HOME:$PATH"
fi

if ! command -v claude &> /dev/null; then
    echo "Claude Code not found. Installing via pnpm..."
    pnpm add -g @anthropic-ai/claude-code
fi

echo "pnpm & Claude Code setup complete."
