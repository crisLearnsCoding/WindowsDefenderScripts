Add-Type -AssemblyName PresentationFramework
$LogFile = "C:\SecurityLogs\OfflineScans.log"

$result = [System.Windows.MessageBox]::Show(
    "Microsoft Defender Offline Scan will restart this computer in approximately one minute. Save all work before continuing.`n`nClick OK to continue or Cancel to aboort.",
    "Offline Scan Warning",
    [System.Windows.MessageBoxButton]::OKCancel,
    [System.Windows.MessageBoxImage]::Warning
)

if ($result -eq [System.Windows.MessageBoxResult]::OK) {
    Add-Content -Path $LogFile -Value "$(Get-Date) - Offline Scan Approved by $(whoami)"
    
    Start-MpWDOScan
} else {
    Add-Content -Path $LogFile -Value "$(Get-Date) - Offline Scan Cancelled by $(whoami)"
}
