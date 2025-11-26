# Install Business Central MCP Servers
# This script installs all required BC MCP server dependencies

Write-Host "📦 Installing Business Central MCP Servers" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host ""

# Check prerequisites
Write-Host "Checking prerequisites..." -ForegroundColor Yellow
$pythonInstalled = Get-Command python -ErrorAction SilentlyContinue
$nodeInstalled = Get-Command node -ErrorAction SilentlyContinue
$npmInstalled = Get-Command npm -ErrorAction SilentlyContinue
$gitInstalled = Get-Command git -ErrorAction SilentlyContinue

if (-not $pythonInstalled) {
    Write-Host "❌ Python is not installed." -ForegroundColor Red
    Write-Host "   Download from: https://www.python.org/downloads/" -ForegroundColor Yellow
    exit 1
}

if (-not $nodeInstalled -or -not $npmInstalled) {
    Write-Host "❌ Node.js/npm is not installed." -ForegroundColor Red
    Write-Host "   Download from: https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

if (-not $gitInstalled) {
    Write-Host "❌ Git is not installed." -ForegroundColor Red
    Write-Host "   Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Python: $($pythonInstalled.Version)" -ForegroundColor Green
Write-Host "✓ Node.js: $(node --version)" -ForegroundColor Green
Write-Host "✓ npm: $(npm --version)" -ForegroundColor Green
Write-Host "✓ Git: $(git --version)" -ForegroundColor Green
Write-Host ""

# Install Business Central API MCP (Python)
Write-Host "Installing Business Central API MCP Server..." -ForegroundColor Yellow
pip install mcp-business-central-server
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Business Central API MCP installed" -ForegroundColor Green
} else {
    Write-Host "❌ Failed to install Business Central API MCP" -ForegroundColor Red
}
Write-Host ""

# Install Admin MCP (Node.js)
Write-Host "Installing Admin MCP Server (YAMPI)..." -ForegroundColor Yellow
npm install -g d365bcadminmcp
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Admin MCP installed" -ForegroundColor Green
} else {
    Write-Host "❌ Failed to install Admin MCP" -ForegroundColor Red
}
Write-Host ""

# Clone and setup AL-Go MCP Server
Write-Host "Setting up AL-Go MCP Server..." -ForegroundColor Yellow
if (Test-Path ".\AL-Go") {
    Write-Host "⚠️  AL-Go directory already exists. Skipping clone." -ForegroundColor Yellow
} else {
    git clone https://github.com/microsoft/AL-Go
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ AL-Go repository cloned" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to clone AL-Go repository" -ForegroundColor Red
    }
}

if (Test-Path ".\AL-Go\mcp") {
    Push-Location ".\AL-Go\mcp"
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ AL-Go MCP dependencies installed" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to install AL-Go MCP dependencies" -ForegroundColor Red
    }
    Pop-Location
} else {
    Write-Host "⚠️  AL-Go MCP directory not found. Skipping setup." -ForegroundColor Yellow
}
Write-Host ""

# Clone and setup Web UI MCP Server
Write-Host "Setting up Web UI MCP Server..." -ForegroundColor Yellow
if (Test-Path ".\bc-webclient-mcp-server") {
    Write-Host "⚠️  Web UI MCP directory already exists. Skipping clone." -ForegroundColor Yellow
} else {
    git clone https://github.com/SShadowS/bc-webclient-mcp-server
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Web UI MCP repository cloned" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to clone Web UI MCP repository" -ForegroundColor Red
    }
}

if (Test-Path ".\bc-webclient-mcp-server") {
    Push-Location ".\bc-webclient-mcp-server"
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Web UI MCP dependencies installed" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to install Web UI MCP dependencies" -ForegroundColor Red
    }
    Pop-Location
} else {
    Write-Host "⚠️  Web UI MCP directory not found. Skipping setup." -ForegroundColor Yellow
}
Write-Host ""

Write-Host "✅ Installation complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Configure environment variables: .\scripts\configure-bc-mcp.ps1" -ForegroundColor White
Write-Host "  2. Start all servers: .\scripts\start-all-bc-mcps.ps1" -ForegroundColor White
Write-Host "  3. Configure your MCP client (see BUSINESS_CENTRAL_MCP.md)" -ForegroundColor White
