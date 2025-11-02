# Spyware Detection Toolkit - SIMPLE WORKING VERSION
Clear-Host
Write-Host "==========================================" -ForegroundColor Green
Write-Host "    Spyware Detection Toolkit" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

# Load all modules
. .\modules\process_monitor.ps1
. .\modules\network_analyzer.ps1
. .\modules\file_integrity_checker.ps1
. .\modules\system_audit.ps1
. .\modules\real_time_monitor.ps1

Write-Host "All modules loaded! Press any key for menu..." -ForegroundColor Green
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

while ($true) {
    Clear-Host
    Write-Host "=== MAIN MENU ===" -ForegroundColor Cyan
    Write-Host "1. Process Monitoring" -ForegroundColor White
    Write-Host "2. Network Analysis" -ForegroundColor White  
    Write-Host "3. File Integrity Check" -ForegroundColor White
    Write-Host "4. System Security Audit" -ForegroundColor White
    Write-Host "5. Quick Scan (All)" -ForegroundColor White
    Write-Host "6. Exit" -ForegroundColor White
    $choice = Read-Host "`nSelect option"
    
    if ($choice -eq "1") { Monitor-Processes }
    elseif ($choice -eq "2") { Analyze-Network }
    elseif ($choice -eq "3") { Check-File-Integrity }
    elseif ($choice -eq "4") { Run-System-Audit }
    elseif ($choice -eq "5") { 
        Write-Host "`n=== RUNNING ALL CHECKS ===" -ForegroundColor Yellow
        Monitor-Processes
        Write-Host "`n" 
        Analyze-Network
        Write-Host "`n"
        Check-File-Integrity  
        Write-Host "`n"
        Run-System-Audit
        Write-Host "`n=== SCAN COMPLETE ===" -ForegroundColor Green
    }
    elseif ($choice -eq "6") { 
        Write-Host "Goodbye!" -ForegroundColor Green
        exit 
    }
    else { Write-Host "Invalid choice!" -ForegroundColor Red }
    
    Write-Host "`nPress Enter to continue..." -ForegroundColor Yellow
    Read-Host | Out-Null
}
