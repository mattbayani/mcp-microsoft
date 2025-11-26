# Examples and Configuration Files

This directory contains example configurations and quick reference guides for setting up MCP servers.

## Files in This Directory

### Configuration Examples

- **`vscode-mcp-config.json`** - VS Code settings for MCP server configuration with all Business Central servers
- **`QUICK_REFERENCE.md`** - Quick reference guide with common commands and configurations

## Usage

### VS Code Configuration

To use the VS Code configuration, add the contents of `vscode-mcp-config.json` to your workspace or user settings:

1. Open VS Code settings (File → Preferences → Settings)
2. Click the "Open Settings (JSON)" icon in the top right
3. Add or merge the MCP server configuration from `vscode-mcp-config.json`

Alternatively, copy the file to your `.vscode` directory:

```powershell
Copy-Item .\examples\vscode-mcp-config.json .\.vscode\settings.json
```

### Quick Reference

See `QUICK_REFERENCE.md` for:

- Installation commands for all MCP servers
- Quick start commands
- Configuration snippets for different clients
- Example prompts to test your setup
- Troubleshooting commands

## Available MCP Servers

### Microsoft Learn MCP (Remote)

- **URL**: `https://learn.microsoft.com/api/mcp`
- **Type**: Remote HTTP server
- **Setup**: No installation required

### Business Central API MCP (Local)

- **URL**: `http://localhost:3333`
- **Type**: Python-based local server
- **Installation**: `pip install mcp-business-central-server`

### Admin MCP - YAMPI (Local)

- **URL**: `http://localhost:3000`
- **Type**: Node.js-based local server
- **Installation**: `npm install -g d365bcadminmcp`

### AL-Go MCP Server (Local)

- **URL**: `http://localhost:3500`
- **Type**: Node.js-based local server
- **Installation**: Clone from GitHub and run npm install

### Web UI MCP Server (Local)

- **URL**: `http://localhost:4040`
- **Type**: Node.js-based local server
- **Installation**: Clone from GitHub and run npm install

## Additional Resources

- [Main README](../README.md) - Microsoft Learn MCP Server documentation
- [Business Central MCP Guide](../BUSINESS_CENTRAL_MCP.md) - Comprehensive BC MCP setup guide
- [Installation Scripts](../scripts/) - Automated installation and startup scripts
