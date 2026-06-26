Add-Type -AssemblyName PresentationFramework

#[System.Windows.MessageBox]::Show("Microsoft Defender Quick Scan will start now, feel free to continue working. Dont forget to check logs")

Start-MpScan -ScanType QuickScan
Add-Content -Path "C:\SecurityLogs\Scans.log" -Value "$(Get-Date) - Quick Scan Started"