<#
.SYNOPSIS
    Extracts Windows Autopilot hardware hash for MDM device enrollment.
#>
New-Item -Type Directory -Path "C:\HWID" -Force | Out-Null
Set-Location -Path "C:\HWID"
$env:Path += ";C:\Program Files\WindowsPowerShell\Scripts"
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force
Install-Script -Name Get-WindowsAutopilotInfo -Force
Get-WindowsAutopilotInfo -OutputFile AutopilotHWID.csv
Write-Output "Hardware hash exported to C:\HWID\AutopilotHWID.csv"
