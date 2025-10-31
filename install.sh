#!/bin/bash
# DNALang CLI Installation Script
# This script installs the fixed dnalang executable

set -e

echo "🔧 DNALang CLI Installer"
echo "========================"
echo ""

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
DNALANG_BIN="$SCRIPT_DIR/bin/dnalang"

# Check if the binary exists
if [ ! -f "$DNALANG_BIN" ]; then
    echo "❌ Error: dnalang binary not found at $DNALANG_BIN"
    exit 1
fi

# Make sure it's executable
chmod +x "$DNALANG_BIN"

# Determine installation method
echo "Choose installation method:"
echo "  1) System-wide (/usr/local/bin) - Requires sudo"
echo "  2) User local (~/.local/bin) - No sudo required"
echo "  3) Add to PATH only (no copy)"
echo ""
read -p "Enter choice [1-3]: " choice

case $choice in
    1)
        echo ""
        echo "📦 Installing to /usr/local/bin..."
        sudo cp "$DNALANG_BIN" /usr/local/bin/dnalang
        sudo chmod +x /usr/local/bin/dnalang
        echo "✅ Installed to /usr/local/bin/dnalang"
        INSTALL_PATH="/usr/local/bin/dnalang"
        ;;
    2)
        echo ""
        echo "📦 Installing to ~/.local/bin..."
        mkdir -p ~/.local/bin
        cp "$DNALANG_BIN" ~/.local/bin/dnalang
        chmod +x ~/.local/bin/dnalang
        echo "✅ Installed to ~/.local/bin/dnalang"
        INSTALL_PATH="~/.local/bin/dnalang"

        # Check if ~/.local/bin is in PATH
        if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
            echo ""
            echo "⚠️  Note: ~/.local/bin is not in your PATH"
            echo "Add this line to your ~/.bashrc or ~/.zshrc:"
            echo ""
            echo '  export PATH="$HOME/.local/bin:$PATH"'
            echo ""
        fi
        ;;
    3)
        echo ""
        echo "📦 Adding to PATH (no copy)..."
        INSTALL_PATH="$DNALANG_BIN"

        # Detect shell
        if [ -n "$ZSH_VERSION" ]; then
            RC_FILE="$HOME/.zshrc"
        else
            RC_FILE="$HOME/.bashrc"
        fi

        # Check if already in PATH
        if grep -q "dnalang-quantum-cli/bin" "$RC_FILE" 2>/dev/null; then
            echo "✅ Already in PATH (found in $RC_FILE)"
        else
            echo ""
            echo "Add this line to your $RC_FILE:"
            echo ""
            echo "  export PATH=\"$SCRIPT_DIR/bin:\$PATH\""
            echo ""
            read -p "Add automatically? [y/N]: " add_path
            if [[ "$add_path" =~ ^[Yy]$ ]]; then
                echo "" >> "$RC_FILE"
                echo "# DNALang CLI" >> "$RC_FILE"
                echo "export PATH=\"$SCRIPT_DIR/bin:\$PATH\"" >> "$RC_FILE"
                echo "✅ Added to $RC_FILE"
                echo "Run: source $RC_FILE"
            fi
        fi
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "🎉 Installation complete!"
echo ""
echo "Test the installation:"
echo "  $ dnalang --version"
echo ""
echo "List deployment strategies:"
echo "  $ dnalang autopoiesis list-strategies"
echo ""
echo "Deploy with quantum_darwinism:"
echo "  $ dnalang autopoiesis deploy \\"
echo "      --strategy=quantum_darwinism \\"
echo "      --target=block:0x549316ab \\"
echo "      --coherence=0.9953"
echo ""
