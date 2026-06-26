$LogDir = "C:\SecurityLogs"

$ReportFile = Join-Path $LogDir ("DefenderReport_{0}.log" -f (Get-Date -Format "yyyy-MM-dd"))

$StartDate = (Get-Date).AddDays(-7)

$InterestingEvents = @(
    1000, #Scan Started
    1001, #Scan Finished
    1116, #Threat Detected
    1117, #Threat Remediated
    5001, #Engine Updated
    5007  #Configuration Changed
)

$Events = Get-WinEvent -FilterHashtable @{
    LogName = "Microsoft-Windows-Windows Defender/Operational"
    StartTime = $StartDate
    Id = $InterestingEvents
} -ErrorAction SilentlyContinue | Sort-Object TimeCreated

Set-Content -Path $ReportFile -Value @"
============================================
Microsoft Defender Weekly Report
Generated: $(Get-Date)
Period: Last 7 Days
============================================
"@

if (-not $Events) {
    Add-Content -Path $ReportFile -Value "No Defender Events Found."
} else {
    foreach($Event in $Events) {
        Add-Content -Path $ReportFile -Value @"
        
-----------------------------------------
Time: $($Event.TimeCreated)
Event ID: $($Event.Id)
        
$($Event.Message)
"@
    }
}

$Status = Get-MpComputerStatus

Add-Content -Path $ReportFile -Value @"

=========================================================
Current Defender Status
=========================================================
Antivirus Enabled: $($Status.AntivirusEnabled)
Real Time Protection: $($Status.RealTimeProtection)
AM Service Enabled: $($Status.AMServiceEnabled)

Signature Version: $($Status.AntivirusSignatureVersion)
Signature Updated: $($Status.AntivirusSignatureLastUpdated)

Quick Scan Age: $($Status.QuickScanAge)
Full Scan Age: $($Status.FullScanAge)

"@
