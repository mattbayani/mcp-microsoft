# Business Central MCP Servers - Quick Reference

## Installation Commands

### Install Python-based BC MCP

```powershell
pip install mcp-business-central-server
```

### Install Node.js-based Admin MCP

```powershell
npm install -g d365bcadminmcp
```

### Clone and Setup AL-Go MCP

```powershell
git clone https://github.com/microsoft/AL-Go
cd AL-Go/mcp
npm install
```

### Clone and Setup Web UI MCP

```powershell
git clone https://github.com/SShadowS/bc-webclient-mcp-server
cd bc-webclient-mcp-server
npm install
```

## Quick Start Commands

### Start BC API MCP

```powershell
mcp-business-central-server
```

### Start BC API MCP with Environment Variables

```powershell
$env:BC_API_URL = "https://api.businesscentral.dynamics.com/v2.0/PROD/ODataV4/"
$env:BC_USERNAME = "your_user"
$env:BC_PASSWORD = "your_webservice_key"
$env:BC_COMPANY = "your_company"
mcp-business-central-server
```

### Start Admin MCP

```powershell
d365bcadminmcp
```

### Start AL-Go MCP

```powershell
cd AL-Go/mcp
npm start
```

### Start Web UI MCP

```powershell
cd bc-webclient-mcp-server
npm start
```

## Server Ports

| Server                   | Default Port | URL                                 |
| ------------------------ | ------------ | ----------------------------------- |
| Business Central API MCP | 3333         | http://localhost:3333               |
| Admin MCP (YAMPI)        | 3000         | http://localhost:3000               |
| AL-Go MCP                | 3500         | http://localhost:3500               |
| Web UI MCP               | 4040         | http://localhost:4040               |
| Microsoft Learn MCP      | -            | https://learn.microsoft.com/api/mcp |

## Configuration Snippets

### VS Code Settings

```json
{
  "github.copilot.chat.mcp.servers": {
    "microsoft-learn": {
      "type": "http",
      "url": "https://learn.microsoft.com/api/mcp"
    },
    "business-central-api": {
      "type": "http",
      "url": "http://localhost:3333"
    },
    "bc-admin": {
      "type": "http",
      "url": "http://localhost:3000"
    },
    "al-go": {
      "type": "http",
      "url": "http://localhost:3500"
    },
    "bc-web-ui": {
      "type": "http",
      "url": "http://localhost:4040"
    }
  }
}
```

### Claude Desktop Config

```json
{
  "mcpServers": {
    "microsoft-learn": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://learn.microsoft.com/api/mcp"]
    }
  }
}
```

### Generic MCP Client Config

```json
{
  "name": "Business Central MCP",
  "url": "http://localhost:3333",
  "trust": true
}
```

## Automated Scripts

### Install All Servers

```powershell
.\scripts\install-bc-mcps.ps1
```

### Configure Environment

```powershell
.\scripts\configure-bc-mcp.ps1
```

### Start All Servers

```powershell
.\scripts\start-all-bc-mcps.ps1
```

## Example Prompts

### API Queries

- "Show me all customers with credit limit over $10,000"
- "Get the top 10 sales orders from last month"
- "What items are currently out of stock?"

### Administration

- "List all Business Central environments"
- "Check the health status of production environment"
- "Show me active user sessions"

### DevOps

- "Generate an AL-Go workflow for automated testing"
- "What's the recommended branching strategy for BC projects?"
- "Create a release pipeline for my BC app"

### Documentation

- "Search Microsoft Learn for AL test framework documentation"
- "Show me the best practices for Business Central API integration"
- "Fetch the complete guide for Business Central extensions"

## Troubleshooting

### Check if servers are running

```powershell
Test-NetConnection localhost -Port 3333
Test-NetConnection localhost -Port 3000
Test-NetConnection localhost -Port 3500
Test-NetConnection localhost -Port 4040
```

### Check versions

```powershell
python --version  # Should be 3.8+
node --version    # Should be 16.x+
npm --version
```

### Clear authentication cache (Admin MCP)

```powershell
Remove-Item -Path "$env:USERPROFILE\.IdentityService" -Recurse -Force
```

## Resources

- [Full Documentation](../BUSINESS_CENTRAL_MCP.md)
- [Microsoft Learn MCP](../README.md)
- [AL-Go for GitHub](https://github.com/microsoft/AL-Go)
- [Business Central API Docs](https://learn.microsoft.com/dynamics365/business-central/dev-itpro/api-reference/v2.0/)
