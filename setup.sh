#!/bin/bash

echo "NeoDash Desktop Setup"
echo "====================="
echo ""

# Check for Rust
if ! command -v rustc &> /dev/null; then
    echo "Rust nicht gefunden. Installiere..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    source "$HOME/.cargo/env"
else
    echo "Rust: $(rustc --version)"
fi

# Check for Node
if ! command -v node &> /dev/null; then
    echo "Node.js nicht gefunden. Bitte installieren: https://nodejs.org"
    exit 1
else
    echo "Node: $(node --version)"
fi

# Check for Yarn
if ! command -v yarn &> /dev/null; then
    echo "Yarn nicht gefunden. Installiere..."
    npm install -g yarn
else
    echo "Yarn: $(yarn --version)"
fi

echo ""
echo "Installiere Dependencies..."
yarn install

echo ""
echo "Setup abgeschlossen."
echo ""
echo "Befehle:"
echo "  yarn tauri:dev   - Entwicklung mit Hot-Reload"
echo "  yarn tauri:build - Produktions-Build erstellen"
