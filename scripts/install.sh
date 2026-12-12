#!/usr/bin/env bash
# Quick setup script for olcli (requires Node.js 22+ for npm install)

set -euo pipefail

if command -v olcli >/dev/null 2>&1; then
  echo "olcli is already installed ($(olcli --version))"
  exit 0
fi

# Prefer Homebrew on macOS/Linux (bundles Node runtime)
if command -v brew >/dev/null 2>&1; then
  echo "Installing olcli via Homebrew..."
  brew install aloth/tap/olcli
  echo "Installed olcli $(olcli --version)"
  exit 0
fi

# Fall back to npm (requires Node.js >= 22)
if command -v npm >/dev/null 2>&1; then
  if command -v node >/dev/null 2>&1; then
    NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
    if [ "${NODE_MAJOR:-0}" -lt 22 ]; then
      echo "Error: olcli requires Node.js 22 or newer (found $(node -v))." >&2
      exit 1
    fi
  fi
  echo "Installing olcli via npm..."
  npm install -g @aloth/olcli
  echo "Installed olcli $(olcli --version)"
  exit 0
fi

echo "Error: Neither Homebrew nor npm found. Install Homebrew or Node.js 22+ first." >&2
exit 1
