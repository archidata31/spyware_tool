# Spyware Detection Toolkit - Educational Purpose Only
# PowerShell Version

$Global:CONFIG_DIR = "config"
$Global:MODULES_DIR = "modules"
$Global:LOG_DIR = "logs"
$Global:LOG_FILE = "$LOG_DIR\detection.log"
$Global:REPORT_FILE = "$LOG_DIR\security_report_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"

# Create necessary directories
foreach ($dir in @($CONFIG_DIR, $MODULES_DIR, $LOG_DIR)) {
    if (!(Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
}

# Logging functions
function Log-Event {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp`: INFO - $Message" | Out-File -FilePath $LOG_FILE -Append
    Write-Host "[INFO] $Message" -ForegroundColor Blue
}

function Log-Warning {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp`: WARNING - $Message" | Out-File -FilePath $LOG_FILE -Append
    Write-Host "[WARNING] $Message" -ForegroundColor Yellow
}

function Log-Alert {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp`: ALERT - $Message" | Out-File -FilePath $LOG_FILE -Append
    Write-Host "[ALERT] $Message" -ForegroundColor Red
    "ALERT: $Message" | Out-File -FilePath $REPORT_FILE -Append
}

function Log-Success {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp`: SUCCESS - $Message" | Out-File -FilePath $LOG_FILE -Append
    Write-Host "[SUCCESS] $Message" -ForegroundColor Green
}

# Banner
function Show-Banner {
    Clear-Host
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "    Spyware Detection Toolkit" -ForegroundColor Green
    Write-Host "    Educational Cybersecurity Project" -ForegroundColor Green
    Write-Host "         PowerShell Version" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Disclaimer: This tool is for educational purposes only." -ForegroundColor Cyan
    Write-Host "Use only on systems you own or have explicit permission to test." -ForegroundColor Yellow
    Write-Host ""
}

# Load modules
function Load-Modules {
    Log-Event "Loading security modules..."
    
    $moduleFiles = Get-ChildItem -Path $MODULES_DIR -Filter "*.ps1"
    
    if ($moduleFiles.Count -eq 0) {
        Log-Warning "No modules found! Please run setup first."
        return $false
    }
    
    foreach ($module in $moduleFiles) {
        try {
            . $module.FullName
            Log-Event "Loaded module: $($module.Name)"
        }
        catch {
            Log-Warning "Failed to load module: $($module.Name) - $($_.Exception.Message)"
        }
    }
    return $true
}

# Initialize security report
function Init-Report {
    "SECURITY ASSESSMENT REPORT" | Out-File -FilePath $REPORT_FILE
    "Generated on: $(Get-Date)" | Out-File -FilePath $REPORT_FILE -Append
    "Tool: Spyware Detection Toolkit PowerShell" | Out-File -FilePath $REPORT_FILE -Append
    "System: $([Environment]::OSVersion)" | Out-File -FilePath $REPORT_FILE -Append
    "======================================" | Out-File -FilePath $REPORT_FILE -Append
    "" | Out-File -FilePath $REPORT_FILE -Append
}

# View logs function
function View-Logs {
    Write-Host ""
    Write-Host "=== DETECTION LOGS ===" -ForegroundColor Cyan
    
    if (Test-Path $LOG_FILE) {
        Write-Host "Last 20 log entries:" -ForegroundColor Green
        Get-Content $LOG_FILE | Select-Object -Last 20
    }
    else {
        Write-Host "No logs found yet." -ForegroundColor Yellow
    }
}

# Generate report function  
function Generate-Report {
    Write-Host ""
    Write-Host "=== SECURITY REPORT ===" -ForegroundColor Cyan
    
    if (Test-Path $REPORT_FILE) {
        Write-Host "Security report generated:" -ForegroundColor Green
        Write-Host "File: $REPORT_FILE" -ForegroundColor White
        Write-Host ""
        Write-Host "Summary:" -ForegroundColor Yellow
        Get-Content $REPORT_FILE | Select-Object -Last 20
    }
    else {
        Write-Host "No security report found. Run a scan first." -ForegroundColor Yellow
    }
}

# Quick security scan
function Quick-Scan {
    Write-Host ""
    Write-Host "=== QUICK SECURITY SCAN ===" -ForegroundColor Cyan
    Log-Event "Starting quick security scan"
    
    Write-Host "Running comprehensive quick scan..." -ForegroundColor Yellow
    "QUICK SCAN RESULTS:" | Out-File -FilePath $REPORT_FILE -Append
    "===================" | Out-File -FilePath $REPORT_FILE -Append
    
    # Run basic checks
    Monitor-Processes
    Analyze-Network
    Check-File-Integrity
    Run-System-Audit
    
    Log-Success "Quick security scan completed"
    Write-Host "Scan completed. Check $REPORT_FILE for results." -ForegroundColor Green
}

# Main menu
function Show-Menu {
    Write-Host ""
    Write-Host "=== MAIN MENU ===" -ForegroundColor Cyan
    Write-Host "1. Process Monitoring" -ForegroundColor White
    Write-Host "2. Network Analysis" -ForegroundColor White
    Write-Host "3. File Integrity Check" -ForegroundColor White
    Write-Host "4. System Security Audit" -ForegroundColor White
    Write-Host "5. Real-time Monitoring" -ForegroundColor White
    Write-Host "6. Quick Security Scan" -ForegroundColor White
    Write-Host "7. View Logs" -ForegroundColor White
    Write-Host "8. Generate Report" -ForegroundColor White
    Write-Host "9. Exit" -ForegroundColor White
    Write-Host -NoNewline "Select an option [1-9]: " -ForegroundColor Yellow
}

# Main execution flow
function Main {
    Show-Banner
    
    # Check if running as admin
    $isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")
    if ($isAdmin) {
        Write-Host "Running with Administrator privileges" -ForegroundColor Green
    } else {
        Write-Host "Running without Admin privileges (some features limited)" -ForegroundColor Yellow
    }
    
    # Load modules
    if (-not (Load-Modules)) {
        Write-Host "Please run .\setup.ps1 first to initialize modules" -ForegroundColor Red
        exit 1
    }
    
    Init-Report
    Log-Event "Spyware Detection Toolkit started"
    
    while ($true) {
        Show-Menu
        $choice = Read-Host
        
        switch ($choice) {
            "1" { Monitor-Processes }
            "2" { Analyze-Network }
            "3" { Check-File-Integrity }
            "4" { Run-System-Audit }
            "5" { Real-Time-Monitoring }
            "6" { Quick-Scan }
            "7" { View-Logs }
            "8" { Generate-Report }
            "9" { 
                Log-Event "Toolkit session ended"
                Write-Host "Thank you for using the Spyware Detection Toolkit!" -ForegroundColor Green
                Write-Host "Report: $REPORT_FILE" -ForegroundColor Cyan
                Write-Host "Logs: $LOG_FILE" -ForegroundColor Cyan
                exit 0
            }
            default {
                Write-Host "Invalid option! Please select 1-9." -ForegroundColor Red
            }
        }
        
        Write-Host ""
        Write-Host "Press Enter to continue..." -ForegroundColor Yellow
        Read-Host | Out-Null
        Show-Banner
    }
}

# Start the application
Main
