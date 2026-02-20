#!/bin/bash
# Uninstall Typst REPL

set -e

INSTALL_DIR="${INSTALL_DIR:-$HOME/bin}"
CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/typrepl}"

echo "Uninstall Typst REPL"
echo "===================="
echo ""

read -p "Remove binaries from $INSTALL_DIR? [y/N] " ans
if [[ "$ans" =~ ^[yY] ]]; then
    rm -f "$INSTALL_DIR/typrepl"
    rm -f "$INSTALL_DIR/typst-tui"
    rm -f "$INSTALL_DIR/typst-new"
    rm -f "$INSTALL_DIR/typst-compile"
    rm -f "$INSTALL_DIR/typst-convert"
    echo "Binaries removed"
fi

read -p "Remove config from $CONFIG_DIR? [y/N] " ans
if [[ "$ans" =~ ^[yY] ]]; then
    rm -rf "$CONFIG_DIR"
    echo "Config removed"
fi

# Remove bash completion line
sed -i '/typrepl\/completion.bash/d' "$HOME/.bashrc" 2>/dev/null || true

echo ""
echo "✓ Uninstall complete"
