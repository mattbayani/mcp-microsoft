# Business Central MCP Configuration Script
# Run this script to set up environment variables for Business Central MCP servers

Write-Host "🏢 Business Central MCP Configuration" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Business Central API Configuration
Write-Host "Setting up Business Central API environment variables..." -ForegroundColor Yellow

$env:BC_API_URL = "https://api.businesscentral.dynamics.com/v2.0/PROD/ODataV4/"
Write-Host "✓ BC_API_URL set" -ForegroundColor Green

# Prompt for username
$username = Read-Host "Enter your Business Central username"
$env:BC_USERNAME = $username
Write-Host "✓ BC_USERNAME set" -ForegroundColor Green

# Prompt for password/web service key
$password = Read-Host "Enter your web service key" -AsSecureString
$env:BC_PASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($password))
Write-Host "✓ BC_PASSWORD set" -ForegroundColor Green

# Prompt for company name
$company = Read-Host "Enter your company name"
$env:BC_COMPANY = $company
Write-Host "✓ BC_COMPANY set" -ForegroundColor Green

Write-Host ""
Write-Host "✅ Configuration complete!" -ForegroundColor Green
Write-Host ""
Write-Host "You can now run:" -ForegroundColor Cyan
Write-Host "  mcp-business-central-server" -ForegroundColor White
Write-Host ""
Write-Host "To save these settings, add them to your PowerShell profile:" -ForegroundColor Yellow
Write-Host "  notepad `$PROFILE" -ForegroundColor White
