$LogFile = "C:\SecurityLogs\DefenderHealth.log"
$Status = Get-MpComputerStatus

@"
=======================================
Date: $(Get-Date)

Antivirus Enabled: $($Status.AntivirusEnabled)
Realtime Protection: $($Status.RealTimeProtectionEnabled)
AM Service Enabled: $($Status.AMServiceEnabled)

Signature Version: $($Status.AntivirusSignatureVersion)
Signature Updated: $($Status.AntivirusSignatureLastUpdated)

Quick Scan Age: $($Status.QuickScanAge)
Full Scan Age: $($Status.FullScanAge)

"@ | Add-Content $LogFile