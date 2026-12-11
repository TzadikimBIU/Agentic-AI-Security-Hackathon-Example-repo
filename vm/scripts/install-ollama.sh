#!/usr/bin/env bash
# Opt-in setup for local LLM testing: Ollama (MIT License)
set -euo pipefail

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "Error: install-ollama.sh must be run inside Linux (detected: $(uname -s))." >&2
  exit 1
fi

echo "==> Installing Ollama (MIT)..."
curl -fsSL https://ollama.com/install.sh | sh

echo "==> Verifying Ollama installation:"
ollama --version
echo "Done. Pull a small local model with e.g.: ollama pull qwen2.5:3b"
