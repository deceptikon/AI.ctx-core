#!/bin/bash
# uninstall.sh - Uninstall OpenCode Context Dispatcher
# This script removes the installation but PRESERVES your context data

set -e

VOX_HOME="${HOME}/.rag-brain"

echo "🗑️  Removing OpenCode Context Dispatcher"
echo ""
echo "⚠️  This will remove the installation but KEEP your context data in:"
echo "   $VOX_HOME/context/"
echo ""

# Auto-confirm if --force or -f flag passed, otherwise ask
if [[ "$1" != "-f" && "$1" != "--force" ]]; then
    read -p "Continue? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Cancelled."
        exit 1
    fi
else
    echo "(Force mode - skipping confirmation)"
fi

echo ""
echo "Removing symlinks and binaries..."

# Remove symlinks in ~/.local/bin
rm -f "$HOME/.local/bin/vox"
echo "  ✓ Removed vox"

rm -f "$HOME/.local/bin/ocx"
echo "  ✓ Removed ocx"

rm -f "$HOME/.local/bin/ocx-onboard"
echo "  ✓ Removed ocx-onboard"

# Remove bin directory but keep context
if [[ -d "$VOX_HOME/bin" ]]; then
    rm -rf "$VOX_HOME/bin"
    echo "  ✓ Removed bin/"
fi

# Remove templates
if [[ -d "$VOX_HOME/templates" ]]; then
    rm -rf "$VOX_HOME/templates"
    echo "  ✓ Removed templates/"
fi

# Remove lib and extensions (but not context)
if [[ -d "$VOX_HOME/lib" ]]; then
    rm -rf "$VOX_HOME/lib"
    echo "  ✓ Removed lib/"
fi

if [[ -d "$VOX_HOME/extensions" ]]; then
    rm -rf "$VOX_HOME/extensions"
    echo "  ✓ Removed extensions/"
fi

echo ""
echo "⚡ Reloading shell environment..."
if [[ -f "$HOME/.zshrc" ]]; then
    source "$HOME/.zshrc" 2>/dev/null || true
elif [[ -f "$HOME/.bashrc" ]]; then
    source "$HOME/.bashrc" 2>/dev/null || true
fi

echo ""
echo "✅ Uninstall complete!"
echo ""
echo "Your context data is still at:"
echo "   $VOX_HOME/context/"
echo ""
echo "Commands removed from PATH. Ready for fresh install!"
echo ""
echo "To fully remove (DELETE CONTEXT DATA):"
echo "   rm -rf $VOX_HOME"
echo ""
