 Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, OsArchitecture | Format-List

Get-MpComputerStatus | Select-Object AntivirusEnabled, RealTimeProtectionEnabled, AMRunningMode | Format-List

Get-NetFirewallProfile | Select-Object Name, Enabled | Format-List

Get-LocalGroupMember -Group "Administrators" | Select-Object Name, PrincipalSource | Format-List

manage-bde -status C: Get-PSDrive C | Select-Object Used, Free | Format-List

Get-WinEvent -FilterHashtable @{LogName='System','Application'; Level=1,2; StartTime=(Get-Date).AddDays(-7)} -ErrorAction SilentlyContinue | Select-Object -First 5 TimeCreated, LevelDisplayName, ProviderName | Format-Table


.\health-report.ps1 | Out-File health-report-output.txt. Verify with Get-Content health-report-output.txt.
