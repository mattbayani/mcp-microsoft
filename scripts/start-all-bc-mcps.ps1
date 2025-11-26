# Start All Business Central MCP Servers
# This script launches all BC MCP servers in separate PowerShell windows

Write-Host "🚀 Starting Business Central MCP Servers" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Check if required tools are installed
$pythonInstalled = Get-Command python -ErrorAction SilentlyContinue
$nodeInstalled = Get-Command node -ErrorAction SilentlyContinue
$npmInstalled = Get-Command npm -ErrorAction SilentlyContinue

if (-not $pythonInstalled) {
    Write-Host "❌ Python is not installed. Please install Python 3.8 or higher." -ForegroundColor Red
    exit 1
}

if (-not $nodeInstalled -or -not $npmInstalled) {
    Write-Host "❌ Node.js/npm is not installed. Please install Node.js 16.x or higher." -ForegroundColor Red
    exit 1
}

Write-Host "✓ Python installed: $($pythonInstalled.Version)" -ForegroundColor Green
Write-Host "✓ Node.js installed: $(node --version)" -ForegroundColor Green
Write-Host "✓ npm installed: $(npm --version)" -ForegroundColor Green
Write-Host ""

# Start Business Central API MCP (Python)
Write-Host "Starting Business Central API MCP Server (port 3333)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Write-Host '🧩 Business Central API MCP Server' -ForegroundColor Cyan; mcp-business-central-server"

Start-Sleep -Seconds 2

# Start Admin MCP (Node.js)
Write-Host "Starting Admin MCP Server (port 3000)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Write-Host '🛠️ Admin MCP Server (YAMPI)' -ForegroundColor Cyan; d365bcadminmcp"

Start-Sleep -Seconds 2

# Check if AL-Go directory exists
if (Test-Path ".\AL-Go\mcp") {
    Write-Host "Starting AL-Go MCP Server (port 3500)..." -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "Write-Host '🧪 AL-Go MCP Server' -ForegroundColor Cyan; cd AL-Go\mcp; npm start"
    Start-Sleep -Seconds 2
} else {
    Write-Host "⚠️  AL-Go directory not found. Skipping AL-Go MCP Server." -ForegroundColor Yellow
    Write-Host "   Clone from: https://github.com/microsoft/AL-Go" -ForegroundColor Gray
}

# Check if Web UI MCP directory exists
if (Test-Path ".\bc-webclient-mcp-server") {
    Write-Host "Starting Web UI MCP Server (port 4040)..." -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "Write-Host '🧭 Business Central Web UI MCP Server' -ForegroundColor Cyan; cd bc-webclient-mcp-server; npm start"
    Start-Sleep -Seconds 2
} else {
    Write-Host "⚠️  Web UI MCP directory not found. Skipping Web UI MCP Server." -ForegroundColor Yellow
    Write-Host "   Clone from: https://github.com/SShadowS/bc-webclient-mcp-server" -ForegroundColor Gray
}

Write-Host ""
Write-Host "✅ All available MCP servers started!" -ForegroundColor Green
Write-Host ""
Write-Host "Server URLs:" -ForegroundColor Cyan
Write-Host "  • Business Central API MCP: http://localhost:3333" -ForegroundColor White
Write-Host "  • Admin MCP (YAMPI):        http://localhost:3000" -ForegroundColor White
Write-Host "  • AL-Go MCP:                http://localhost:3500" -ForegroundColor White
Write-Host "  • Web UI MCP:               http://localhost:4040" -ForegroundColor White
Write-Host "  • Microsoft Learn MCP:      https://learn.microsoft.com/api/mcp" -ForegroundColor White
Write-Host ""
Write-Host "To stop all servers, close the PowerShell windows." -ForegroundColor Gray
