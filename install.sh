#!/bin/bash
# Typst REPL Installer

set -e

INSTALL_DIR="${INSTALL_DIR:-$HOME/bin}"
CONFIG_DIR="${CONFIG_DIR:-$HOME/.config/typrepl}"

echo "Typst REPL Installer"
echo "===================="
echo ""
echo "Install directory: $INSTALL_DIR"
echo "Config directory:  $CONFIG_DIR"
echo ""

# Check typst
if ! command -v typst &>/dev/null; then
    echo "Warning: typst not found. Install with: pacman -S typst"
fi

# Create directories
mkdir -p "$INSTALL_DIR"
mkdir -p "$CONFIG_DIR"/{plugins,themes,snippets,sessions,history,projects}

# Copy binaries
echo "Installing binaries..."
cp bin/typrepl "$INSTALL_DIR/"
cp bin/typst-tui "$INSTALL_DIR/"
cp bin/typst-new "$INSTALL_DIR/"
cp bin/typst-compile "$INSTALL_DIR/"
cp bin/typst-convert "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR"/typrepl "$INSTALL_DIR"/typst-*

# Copy shared files
echo "Installing shared files..."
cp -r share/plugins/* "$CONFIG_DIR/plugins/" 2>/dev/null || true
cp -r share/themes/* "$CONFIG_DIR/themes/" 2>/dev/null || true
cp -r share/snippets/* "$CONFIG_DIR/snippets/" 2>/dev/null || true
cp share/completion.bash "$CONFIG_DIR/" 2>/dev/null || true

# Add completion to bashrc
if ! grep -q "typrepl/completion.bash" "$HOME/.bashrc" 2>/dev/null; then
    echo "" >> "$HOME/.bashrc"
    echo "# Typst REPL completion" >> "$HOME/.bashrc"
    echo '[ -f ~/.config/typrepl/completion.bash ] && source ~/.config/typrepl/completion.bash' >> "$HOME/.bashrc"
    echo "Added bash completion"
fi

echo ""
echo "✓ Installation complete!"
echo ""
echo "Commands:"
echo "  typrepl          - Start REPL"
echo "  typst-new        - Create project"
echo "  typst-tui        - Terminal UI"
echo "  typst-compile    - Compile documents"
echo "  typst-convert    - Convert formats"
echo ""
echo "Quick start:"
echo "  typrepl new mypaper paper"
echo "  typrepl open mypaper"
