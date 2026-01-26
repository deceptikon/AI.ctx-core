#!/bin/bash
# install.sh - Install OpenCode Context Dispatcher
# This script sets up the complete context management system in $VOX_HOME/

set -e

REPO_DIR="/home/lexx/MyWork/AI/vox-core"
# REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VOX_HOME="${HOME}/.vox-brain"
echo $VOX_HOME
export VOX_HOME=$VOX_HOME
export PATH="$VOX_HOME/bin:$PATH"
touch "$HOME/.voxenv"
chmod 777 "$HOME/.voxenv"
echo "export VOX_HOME=${VOX_HOME}" > "$HOME/.voxenv"

echo "🚀 Installing OpenCode Context Dispatcher"
echo ""
echo "Repository: $REPO_DIR"
echo "Install location: $VOX_HOME"
echo ""

# Create directory structure
echo "📁 Creating directories..."
mkdir -p "$VOX_HOME"/{bin,templates,context/{projects,docs,agents,cache,logs},extensions}

# Copy core files
echo "📋 Installing core files..."

# Main dispatcher (as symlink to avoid duplication)
ln -sf "$REPO_DIR/context-dispatcher.zsh" "$VOX_HOME/context-dispatcher.zsh"
echo "  ✓ context-dispatcher.zsh"

# Executables
# cp "$REPO_DIR/vox" "$VOX_HOME/bin/vox"
# chmod +x "$VOX_HOME/bin/vox"
# echo "  ✓ vox (Python wrapper)"

cp "$REPO_DIR/vox" "$VOX_HOME/bin/vox"
chmod +x "$VOX_HOME/bin/vox"
echo "  ✓ vox (Next-gen command)"

cp "$REPO_DIR/vox-brain" "$VOX_HOME/bin/vox-brain"
chmod +x "$VOX_HOME/bin/vox-brain"
echo "  ✓ vox-brain (MCP Server launcher)"

# Install prerequisites
echo " Download and install prerequisites..."
"$REPO_DIR"/install-vox-prerequisites.sh

# Install RAG Brain (MCP Server)
echo "🧠 Installing RAG Brain..."
rm -rf "$VOX_HOME/rag-mcp"
# Copy source files, ignoring the virtual environment and caches for speed
mkdir -p "$VOX_HOME/rag-mcp"
cp -rp "$REPO_DIR/../rag-brain/." "$VOX_HOME/rag-mcp/"
rm -rf "$VOX_HOME/rag-mcp/.venv" "$VOX_HOME/rag-mcp/__pycache__"

echo "  ✓ rag-brain source installed to $VOX_HOME/rag-mcp"
(cd "$VOX_HOME/rag-mcp" && uv sync --quiet)
echo "  ✓ rag-brain dependencies synced"

# Install MCP Config
if [[ -f "$REPO_DIR/mcp_servers.json" ]]; then
    cp "$REPO_DIR/mcp_servers.json" "$VOX_HOME/mcp_servers.json"
    echo "  ✓ mcp_servers.json installed to $VOX_HOME/mcp_servers.json"
fi

cp "$REPO_DIR/ocx" "$VOX_HOME/bin/ocx"
chmod +x "$VOX_HOME/bin/ocx"
echo "  ✓ ocx (main command)"

cp "$REPO_DIR/runocx" "$VOX_HOME/bin/runocx"
chmod +x "$VOX_HOME/bin/runocx"
echo "  ✓ runocx (preset runner)"

# Templates
echo "📄 Installing templates..."
cp "$REPO_DIR"/templates/*.md "$VOX_HOME/templates/"
echo "  ✓ onboarding templates"

# Copy optional extensions
# if [[ -f "$REPO_DIR/extensions/vector_store.py" ]]; then
#     cp "$REPO_DIR/extensions/vector_store.py" "$VOX_HOME/extensions/"
#     echo "  ✓ vector_store.py (optional)"
# fi

# Create symlinks in ~/.local/bin (or ~/bin if preferred)
echo ""
echo "🔗 Creating command symlinks..."

mkdir -p "$HOME/.local/bin"

# ln -sf "$VOX_HOME/bin/vox" "$HOME/.local/bin/vox"
# echo "  ✓ vox → ~/.local/bin/vox"

ln -sf "$VOX_HOME/bin/vox" "$HOME/.local/bin/vox"
echo "  ✓ vox → ~/.local/bin/vox"

ln -sf "$VOX_HOME/bin/vox-brain" "$HOME/.local/bin/vox-brain"
echo "  ✓ vox-brain → ~/.local/bin/vox-brain"

# ln -sf "$VOX_HOME/bin/vox" "$HOME/.local/bin/dex"
# echo "  ✓ dex → ~/.local/bin/dex"

ln -sf "$VOX_HOME/bin/ocx" "$HOME/.local/bin/ocx"
echo "  ✓ ocx → ~/.local/bin/ocx"

# ln -sf "$VOX_HOME/bin/ocx" "$HOME/.local/bin/opencode-with-context"
# echo "  ✓ opencode-with-context → ~/.local/bin/opencode-with-context"

ln -sf "$VOX_HOME/bin/runocx" "$HOME/.local/bin/runocx"
echo "  ✓ runocx → ~/.local/bin/runocx"

# Add to shell profile if not already there
echo ""
echo "⚙️  Configuring shell..."

for SHELL_RC in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.bash_profile"; do
    if [[ -f "$SHELL_RC" ]]; then
        if ! grep -q "\.local/bin" "$SHELL_RC"; then
            echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$SHELL_RC"
            echo "  ✓ Added ~/.local/bin to PATH in $(basename "$SHELL_RC")"
        fi
    fi
done

# # Setup Python virtual environment if not exists
# if command -v python3 &> /dev/null; then
#     if [[ ! -d "$VOX_HOME/venv" ]]; then
#         echo "🐍 Creating Python virtual environment..."
#         # Prefer Python 3.12 for stability with heavy dependencies
#         PYTHON_STABLE="/usr/bin/python3.12"
#         if [[ -x "$PYTHON_STABLE" ]]; then
#             $PYTHON_STABLE -m venv "$VOX_HOME/venv"
#         else
#             python3 -m venv "$VOX_HOME/venv"
#         fi
#         echo "  ✓ venv created in $VOX_HOME/venv"
#         echo "  ℹ Note: To enable semantic search, run:"
#         echo "    $VOX_HOME/venv/bin/pip install chromadb llama-index llama-index-vector-stores-chroma"
#     fi
# fi

# Verify installation
echo ""
echo "✅ Verifying installation..."

# if command -v vox &> /dev/null; then
#     echo "  ✓ vox command available"
# else
#     echo "  ⚠️  vox not in PATH (reload shell or check PATH)"
# fi

if command -v ocx &> /dev/null; then
    echo "  ✓ ocx command available"
else
    echo "  ⚠️  ocx not in PATH (reload shell or check PATH)"
fi

if command -v ocx-onboard &> /dev/null; then
    echo "  ✓ ocx-onboard command available"
else
    echo "  ⚠️  ocx-onboard not in PATH (reload shell or check PATH)"
fi

# Update current session PATH
export PATH="$HOME/.local/bin:$PATH"

# Re-verify after PATH update
echo ""
echo "✅ Final verification..."
if command -v vox &> /dev/null; then
    echo "  ✓ vox ready"
else
    echo "  ⚠️  vox still not found - try: export PATH=\"\$HOME/.local/bin:\$PATH\""
fi

if command -v ocx &> /dev/null; then
    echo "  ✓ ocx ready"
else
    echo "  ⚠️  ocx still not found - try: source ~/.bashrc"
fi

# Summary
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║          ✅ Installation Complete & Ready!                 ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "📍 Install location: $VOX_HOME"
echo ""
echo "🚀 You can now use:"
echo "VOX - Voice of the Index (RAG + Context Manager)"
echo "Usage: vox <command> [args]"
echo ""
echo "1. Start Here:"
echo "   init <path> [name]       Register a project and get ID"
echo "   list                     List all registered projects"
echo ""
echo "2. AI Memory (RAG):"
echo "   sync-v <id>              Index codebase for AI"
echo "   search-v <id> <q>        Find relevant code"
echo "   ask-v <id> <q>           Ask AI about the code"
echo ""
echo "3. Rules & Docs:"
echo "   add-doc <id> rule \"...\"  Add a rule"
echo "   list-docs <id>           Show docs/rules"
echo ""
echo "4. Advanced / Maintenance:"
echo "   update <id>              Incremental update (git)"
echo "   reindex <id>             Full reindex"
echo "   stats <id>               Show stats"
echo "   sync-env <src> <dest>    Sync .env vars"
echo "   (See source for full list of low-level commands)"
echo "📖 Documentation:"
echo "   - README.md                          - Main guide"
echo "   - ONBOARDING_PROMPT_TEMPLATE.md     - Generic onboarding prompt"
echo "   - POC_TEST_GUIDE.md                 - How to test the system"
echo ""
echo "🔧 Everything is in: $VOX_HOME"
echo ""
echo "Run 'vox help' for all commands."

bash -c "notify-send 'VOX-BRAIN: $(date)' 'vox cli reinstalled' -u normal -a OPENCODE"
