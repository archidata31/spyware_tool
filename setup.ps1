Write-Host "Setting up Spyware Detection Toolkit for Windows..." -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green

# Check if running as administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")

if ($isAdmin) {
    Write-Host "✓ Running with administrator privileges" -ForegroundColor Green
} else {
    Write-Host "⚠ Running without administrator privileges (some features may be limited)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Checking system requirements..." -ForegroundColor Cyan

# Check PowerShell version
$psVersion = $PSVersionTable.PSVersion
Write-Host "✓ PowerShell Version: $psVersion" -ForegroundColor Green

Write-Host ""
Write-Host "Setup completed successfully!" -ForegroundColor Green
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Run: .\main.ps1" -ForegroundColor White
Write-Host "2. Start with option 6 (Quick Scan) for initial assessment" -ForegroundColor White
Write-Host ""
Write-Host "Note: For full functionality, run PowerShell as Administrator" -ForegroundColor Cyan

Write-Host ""
Write-Host "Press any key to continue..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
