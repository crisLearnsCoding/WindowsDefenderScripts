$Prefs = Get-MpPreference
$ExclusionPath = $Prefs.ExclusionPath
$ExlusionProcess = $Prefs.ExclusionProcess

Add-Content -Path "C:\SecurityLogs\Exclusions.log" -Value "$(Get-Date) - $ExclusionPath"
Add-Content -Path "C:\SecurityLogs\ExcludedProcesses.log" -Value "$(Get-Date) - $ExlusionProcess"
