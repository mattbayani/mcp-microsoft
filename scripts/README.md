# Business Central MCP Scripts

Automated PowerShell scripts for installing, configuring, and running Business Central MCP servers.

## Available Scripts

### 📦 install-bc-mcps.ps1

Installs all Business Central MCP servers and their dependencies.

**What it does:**

- Checks for Python, Node.js, npm, and Git
- Installs Business Central API MCP (Python package)
- Installs Admin MCP - YAMPI (Node.js global package)
- Clones and sets up AL-Go MCP Server
- Clones and sets up Web UI MCP Server

**Usage:**

```powershell
.\scripts\install-bc-mcps.ps1
```

**Requirements:**

- Python 3.8 or higher
- Node.js 16.x or higher
- npm
- Git

---

### ⚙️ configure-bc-mcp.ps1

Interactive configuration script for Business Central API environment variables.

**What it does:**

- Prompts for Business Central username
- Prompts for web service key (secure input)
- Prompts for company name
- Sets environment variables for current session

**Usage:**

```powershell
.\scripts\configure-bc-mcp.ps1
```

**Environment Variables Set:**

- `BC_API_URL` - Business Central API endpoint
- `BC_USERNAME` - Your BC username
- `BC_PASSWORD` - Your web service key
- `BC_COMPANY` - Your company name

**Note:** Environment variables are set for the current PowerShell session only. To persist them, add to your PowerShell profile as instructed by the script.

---

### 🚀 start-all-bc-mcps.ps1

Starts all Business Central MCP servers in separate PowerShell windows.

**What it does:**

- Checks prerequisites (Python, Node.js)
- Starts Business Central API MCP (port 3333)
- Starts Admin MCP (port 3000)
- Starts AL-Go MCP (port 3500) if available
- Starts Web UI MCP (port 4040) if available
- Displays server URLs and status

**Usage:**

```powershell
.\scripts\start-all-bc-mcps.ps1
```

**Server Ports:**
| Server | Port | URL |
|--------|------|-----|
| Business Central API MCP | 3333 | <http://localhost:3333> |
| Admin MCP (YAMPI) | 3000 | <http://localhost:3000> |
| AL-Go MCP | 3500 | <http://localhost:3500> |
| Web UI MCP | 4040 | <http://localhost:4040> |

**Stopping Servers:**
Close the individual PowerShell windows or press Ctrl+C in each window.

## Quick Start Workflow

### First Time Setup

```powershell
# 1. Install all servers
.\scripts\install-bc-mcps.ps1

# 2. Configure environment variables
.\scripts\configure-bc-mcp.ps1

# 3. Start all servers
.\scripts\start-all-bc-mcps.ps1
```

### Subsequent Runs

```powershell
# Just start the servers
.\scripts\start-all-bc-mcps.ps1
```

**Note:** You may need to reconfigure environment variables if you restart PowerShell.

## Troubleshooting

### Permission Errors

If you get execution policy errors, run:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Port Already in Use

If a port is already in use, you can:

1. Find and stop the conflicting process:

```powershell
Get-NetTCPConnection -LocalPort 3333 | Select-Object -Property State, OwningProcess
Stop-Process -Id <ProcessId>
```

2. Or specify a different port when starting the server manually

### Missing Dependencies

If servers fail to start due to missing dependencies:

```powershell
# For Python packages
pip install mcp-business-central-server

# For Node.js packages
npm install -g d365bcadminmcp

# For cloned repositories
cd AL-Go\mcp
npm install
cd ..\..

cd bc-webclient-mcp-server
npm install
cd ..
```

### Environment Variables Not Persisting

To persist environment variables across sessions, add them to your PowerShell profile:

```powershell
# Open profile in notepad
notepad $PROFILE

# Add these lines:
$env:BC_API_URL = "https://api.businesscentral.dynamics.com/v2.0/PROD/ODataV4/"
$env:BC_USERNAME = "your_username"
$env:BC_PASSWORD = "your_webservice_key"
$env:BC_COMPANY = "your_company"
```

## Advanced Usage

### Running Individual Servers

You can run servers individually instead of using the start-all script:

```powershell
# Business Central API MCP
mcp-business-central-server

# Admin MCP
d365bcadminmcp

# AL-Go MCP
cd AL-Go\mcp
npm start

# Web UI MCP
cd bc-webclient-mcp-server
npm start
```

### Custom Ports

To use custom ports, set environment variables before starting:

```powershell
$env:PORT = "3334"
mcp-business-central-server --port 3334
```

## Additional Resources

- [Business Central MCP Guide](../BUSINESS_CENTRAL_MCP.md) - Comprehensive setup guide
- [Examples](../examples/) - Configuration examples and quick reference
- [Main README](../README.md) - Microsoft Learn MCP Server documentation

## Support

For issues or questions:

- [GitHub Discussions](https://github.com/MicrosoftDocs/mcp/discussions)
- [GitHub Issues](https://github.com/MicrosoftDocs/mcp/issues)
