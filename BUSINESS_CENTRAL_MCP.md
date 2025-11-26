# 🏢 Business Central MCP Servers Guide

This guide provides comprehensive setup instructions for integrating Business Central MCP servers with your development environment. These servers enable AI-powered assistance for Business Central development, administration, and DevOps workflows.

## 📑 Table of Contents

1. [Overview](#overview)
2. [Business Central MCP Server (Sofia's MCP)](#1-business-central-mcp-server-sofias-mcp)
3. [Admin MCP (Demiliani's YAMPI)](#2-admin-mcp-demilianis-yampi)
4. [AL-Go MCP Server](#3-al-go-mcp-server)
5. [Web UI MCP Server (SShadowS)](#4-web-ui-mcp-server-sshadows)
6. [Microsoft Learn MCP](#5-microsoft-learn-mcp)
7. [Configuration Examples](#configuration-examples)
8. [Troubleshooting](#troubleshooting)

## Overview

Business Central MCP servers provide AI agents with direct access to Business Central APIs, administration tools, DevOps pipelines, and official documentation. These tools enable:

- **API Integration**: Query and interact with Business Central OData APIs
- **Administration**: Manage environments, users, and configurations
- **DevOps Automation**: Integrate with AL-Go for GitHub workflows
- **Web UI Automation**: Interact with Business Central web client
- **Documentation Access**: Query official Microsoft Learn documentation

## 1. Business Central MCP Server (Sofia's MCP)

A Python-based MCP server that provides direct integration with Business Central OData APIs.

### Installation

```powershell
pip install mcp-business-central-server
```

### Basic Usage

Start the server with default settings (runs on `http://localhost:3333`):

```powershell
mcp-business-central-server
```

### Advanced Configuration

Run with environment variables for authenticated access:

```powershell
$env:BC_API_URL = "https://api.businesscentral.dynamics.com/v2.0/PROD/ODataV4/"
$env:BC_USERNAME = "your_user"
$env:BC_PASSWORD = "your_webservice_key"
$env:BC_COMPANY = "your_company"
mcp-business-central-server
```

### Agent Configuration

Add to your Copilot Agent config:

```json
{
  "name": "Business Central MCP",
  "url": "http://localhost:3333",
  "trust": true
}
```

### Capabilities

- Query Business Central OData endpoints
- Retrieve customer, vendor, and item data
- Access sales orders, purchase orders, and invoices
- Execute custom API queries

## 2. Admin MCP (Demiliani's YAMPI)

Node.js-based MCP server for Business Central administration tasks using Azure AD authentication.

### Installation

```powershell
npm install -g d365bcadminmcp
```

### Basic Usage

Start the server (runs on `http://localhost:3000`):

```powershell
d365bcadminmcp
```

On first run, you'll be prompted to authenticate with Azure AD to access Business Central Admin APIs.

### Agent Configuration

```json
{
  "name": "YAMPI - Admin MCP",
  "url": "http://localhost:3000",
  "trust": true
}
```

### Capabilities

- Manage Business Central environments
- Monitor environment health and status
- Configure user permissions and security
- Access admin center APIs
- Manage extensions and apps

## 3. AL-Go MCP Server

MCP server for AL-Go for GitHub integration, providing DevOps capabilities for Business Central projects.

### Installation

```powershell
git clone https://github.com/microsoft/AL-Go
cd AL-Go/mcp
npm install
npm start
```

The server runs on `http://localhost:3500` by default.

### Agent Configuration

```json
{
  "name": "AL-Go MCP Server",
  "url": "http://localhost:3500",
  "trust": true
}
```

### Capabilities

- AL-Go documentation and best practices
- GitHub Actions workflow generation
- CI/CD pipeline configuration
- Build and deployment automation
- Version management and release workflows
- Integration with GitHub repositories

## 4. Web UI MCP Server (SShadowS)

Node.js-based MCP server that enables browser automation and interaction with the Business Central web client.

### Installation

```powershell
git clone https://github.com/SShadowS/bc-webclient-mcp-server
cd bc-webclient-mcp-server
npm install
npm start
```

The server runs on `http://localhost:4040` by default.

### Agent Configuration

```json
{
  "name": "Business Central Web UI MCP",
  "url": "http://localhost:4040",
  "trust": true
}
```

### First Run

On startup, the server will launch a browser window for you to authenticate into your Business Central environment. Once authenticated, the session is maintained for subsequent operations.

### Capabilities

- Automated web client interactions
- Page navigation and data entry
- UI testing and validation
- Screenshot and recording capabilities
- Form filling and submission
- Report generation and export

## 5. Microsoft Learn MCP

The Microsoft Learn MCP Server is already available as a remote service - no installation needed!

### Direct Configuration

Add to your agent config:

```json
{
  "name": "Microsoft Learn Docs MCP",
  "url": "https://learn.microsoft.com/api/mcp",
  "trust": true
}
```

Or use the one-click install:
[![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_Microsoft_Learn_MCP-0098FF?style=flat-square&logo=visualstudiocode&logoColor=white)](https://vscode.dev/redirect/mcp/install?name=microsoft-learn&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Flearn.microsoft.com%2Fapi%2Fmcp%22%7D)

### Capabilities

- Search Microsoft Learn documentation
- Fetch full documentation pages in markdown
- Search code samples with language filtering
- Access Business Central official documentation
- AL language reference and tutorials

## Configuration Examples

### Complete Multi-Server Setup

Here's a complete configuration with all Business Central MCP servers:

```json
{
  "mcpServers": {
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

### VS Code Settings

For VS Code with Copilot Agent mode, create or update `.vscode/settings.json`:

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

### Environment Variables Setup Script

Create a PowerShell script to configure all environment variables:

```powershell
# bc-mcp-config.ps1

# Business Central API Configuration
$env:BC_API_URL = "https://api.businesscentral.dynamics.com/v2.0/PROD/ODataV4/"
$env:BC_USERNAME = "your_username"
$env:BC_PASSWORD = "your_webservice_key"
$env:BC_COMPANY = "your_company_name"

# Optional: Set custom ports
$env:BC_MCP_PORT = "3333"
$env:BC_ADMIN_PORT = "3000"
$env:AL_GO_PORT = "3500"
$env:BC_WEBUI_PORT = "4040"

Write-Host "Business Central MCP environment configured!" -ForegroundColor Green
```

Run with:

```powershell
. .\bc-mcp-config.ps1
```

## 🚀 Quick Start Guide

### 1. Install All Servers

```powershell
# Python-based BC MCP
pip install mcp-business-central-server

# Node.js-based servers
npm install -g d365bcadminmcp

# Clone and setup AL-Go
git clone https://github.com/microsoft/AL-Go
cd AL-Go/mcp
npm install
cd ../..

# Clone and setup Web UI MCP
git clone https://github.com/SShadowS/bc-webclient-mcp-server
cd bc-webclient-mcp-server
npm install
cd ..
```

### 2. Start All Servers

You can create a start script to run all servers:

```powershell
# start-bc-mcps.ps1

Start-Process powershell -ArgumentList "-NoExit", "-Command", "mcp-business-central-server"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "d365bcadminmcp"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd AL-Go/mcp; npm start"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd bc-webclient-mcp-server; npm start"

Write-Host "All Business Central MCP servers started!" -ForegroundColor Green
```

### 3. Configure Your Agent

Add all servers to your MCP configuration file as shown in the [Configuration Examples](#configuration-examples) section.

### 4. Test the Setup

Ask your AI agent:

- "Query the customers from Business Central"
- "What environments are available in my BC admin center?"
- "Show me the AL-Go workflow for continuous deployment"
- "Navigate to the sales orders page in BC web UI"

## Troubleshooting

### Port Conflicts

If default ports are in use, specify custom ports when starting servers:

```powershell
# Business Central MCP
mcp-business-central-server --port 3334

# Admin MCP
d365bcadminmcp --port 3001

# AL-Go (edit package.json or use environment variable)
$env:PORT = "3501"
npm start

# Web UI MCP
$env:PORT = "4041"
npm start
```

### Authentication Issues

**Business Central API Server:**

- Verify your web service key is correct
- Ensure your user has API access permissions
- Check the API URL format matches your environment

**Admin MCP:**

- Clear Azure AD cache: Remove tokens from `%USERPROFILE%\.IdentityService`
- Run as administrator if authentication fails
- Verify you have BC Admin Center permissions

**Web UI MCP:**

- Clear browser cache and cookies
- Ensure popup blockers are disabled
- Use an incognito/private browsing window for initial authentication

### Connection Errors

```powershell
# Test if servers are running
Test-NetConnection localhost -Port 3333
Test-NetConnection localhost -Port 3000
Test-NetConnection localhost -Port 3500
Test-NetConnection localhost -Port 4040
```

### Python/Node.js Version Issues

Required versions:

- Python: 3.8 or higher
- Node.js: 16.x or higher

Check versions:

```powershell
python --version
node --version
npm --version
```

## 📚 Example Prompts

Once configured, try these prompts with your AI agent:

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

### Web UI

- "Navigate to customer card for customer 10000"
- "Fill out a new sales order form"
- "Take a screenshot of the role center"

### Documentation

- "Search Microsoft Learn for AL test framework documentation"
- "Show me the best practices for Business Central API integration"
- "Fetch the complete guide for Business Central extensions"

## 🔗 Additional Resources

- [Business Central Developer Center](https://learn.microsoft.com/dynamics365/business-central/dev-itpro/)
- [AL-Go for GitHub](https://github.com/microsoft/AL-Go)
- [Business Central API Reference](https://learn.microsoft.com/dynamics365/business-central/dev-itpro/api-reference/v2.0/)
- [Model Context Protocol Specification](https://modelcontextprotocol.io)
- [Business Central Admin Center API](https://learn.microsoft.com/dynamics365/business-central/dev-itpro/administration/administration-center-api)

## 🤝 Contributing

To contribute improvements to this guide:

1. Fork the repository
2. Create a feature branch
3. Submit a pull request

For issues or questions, please [create an issue](https://github.com/MicrosoftDocs/mcp/issues).

---

**Note**: These MCP servers are community-driven projects. Always verify compatibility with your Business Central version and environment before use in production scenarios.
