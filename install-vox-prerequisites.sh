#!/bin/bash
set -e

echo "=========================================="
echo "  Prerequisites Installation"
echo "=========================================="
echo ""

# Detect package manager
install_package() {
    local package="$1"
    if command -v brew &> /dev/null; then
        brew install "$package"
    elif command -v apt-get &> /dev/null; then
        sudo apt-get install -y "$package"
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y "$package"
    elif command -v yum &> /dev/null; then
        sudo yum install -y "$package"
    elif command -v pacman &> /dev/null; then
        sudo pacman -S --noconfirm "$package"
    else
        echo "Warning: No supported package manager found. Please install $package manually."
        return 1
    fi
}

# # 1. Create directories
# echo "[1/6] Creating directories..."
# mkdir -p $VOX_HOME/context/{projects,agents,cache,logs,docs,vectors}
# mkdir -p ~/bin

# # 2. Copy dispatcher
# echo "[2/6] Installing context dispatcher..."
# cp context-dispatcher.zsh $VOX_HOME/

# # 3. Copy wrapper and extensions
# echo "[3/6] Installing wrapper and extensions..."
# cp opencode-with-context ~/bin/
# chmod +x ~/bin/opencode-with-context

# # Copy Python extension if exists
# if [[ -d extensions ]]; then
#     mkdir -p $VOX_HOME/extensions
#     cp -r extensions/* $VOX_HOME/extensions/
#     chmod +x $VOX_HOME/extensions/vox-vector 2>/dev/null || true
# fi

# 4. Install shell dependencies
echo "Checking shell dependencies..."
if ! command -v jq &> /dev/null; then
    echo "  Installing jq..."
    install_package jq
else
    echo "  jq: OK"
fi

if ! command -v rg &> /dev/null; then
    echo "  Installing ripgrep..."
    install_package ripgrep
else
    echo "  ripgrep: OK"
fi

if ! command -v zsh &> /dev/null; then
    echo "  Installing zsh..."
    install_package zsh
else
    echo "  zsh: OK"
fi

cd $VOX_HOME/rag-mcp && uv sync

# Install the MCP CLI tool locally to avoid permissions issues
yarn --silent add @modelcontextprotocol/inspector@latest

# echo ""
# echo "=========================================="
# echo "  Installation Complete!"
# echo "=========================================="
# echo ""
# echo "Quick start:"
# echo ""
# echo '  1. Initialize a project:'
# echo '     vox init /path/to/project "Project Name"'
# echo ""
# echo "  2. Index the codebase:"
# echo "     vox reindex <project_id>"
# echo ""
# echo "  3. Add rules/documentation:"
# echo '     vox add-doc <project_id> rule "Always use TypeScript" "TS Rule"'
# echo ""
# echo "  4. Get full context for AI:"
# echo "     vox get-full <project_id>"
# echo ""
# echo "  5. List projects:"
# echo "     vox list"
# echo ""
# echo "  6. (Optional) Semantic search:"
# echo '     python $VOX_HOME/extensions/vector_store.py index <project_id>'
# echo '     python $VOX_HOME/extensions/vector_store.py search <project_id> "how does auth work"'
# echo ""
# echo "Run 'vox help' for all commands."
# echo ""
# echo "Restart your shell or run: source $SHELL_RC"
