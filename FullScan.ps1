Add-Type -AssemblyName PresentationFramework

#[System.Windows.MessageBox]::Show("Microsoft Defender Full Scan will start now, feel free to continue working.`nMake sure to check scan logs")

Start-MpScan -ScanType FullScan
Add-Content -Path "C:\SecurityLogs\Scans.log" -Value "$(Get-Date) - Full Scan Started"