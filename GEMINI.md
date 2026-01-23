# 🎯 NEXT STEPS: AI Core (Modular Phase 2)

## 🛠 Operation: VOX Brain Stabilization
The RAG server has been migrated to the Model Context Protocol (MCP) using FastMCP. The dispatcher is renamed to `vox`.

### 📋 TODO List
- [ ] **Verify MCP Tools**: Run `vox-brain inspect` and test `index_project` / `search_project` in the TUI.
- [ ] **Fix Shell Pipe**: `vox search-v` currently uses stdio. We need to ensure the JSON-RPC response from `vox-brain` is parsed correctly by the Zsh dispatcher.
- [ ] **Environment Sync**: Automate `uv sync` inside `rag-brain` during the main `./install.sh` run.
- [ ] **Mammoth Logging**: Verify that `vox-brain` logs to `~/.opencode/context/logs/brain.log` as expected.
- [ ] **Submodule Push**: Ensure all changes in `rag-brain` are pushed to its own origin (`deceptikon/rag-mcp`).
- [ ] **MCP Manifest**: Prepare a manifest file for the local MCP server to make `vox-brain` discoverable via the Model Context Protocol.

### 📖 Reference Specs
- **MCP Architecture**: [https://modelcontextprotocol.io/docs/learn/architecture](https://modelcontextprotocol.io/docs/learn/architecture)
- **FastMCP SDK**: [https://github.com/modelcontextprotocol/python-sdk](https://github.com/modelcontextprotocol/python-sdk)

### 🚀 Restoration Command
```bash
vox get-full 2ad33e6a0d0f9735
```

---
*Last Session: 2026-01-21 06:15*
*Status: MCP Server Integrated, Cleanup Complete.*
