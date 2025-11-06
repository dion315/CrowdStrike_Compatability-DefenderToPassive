# Run as Administrator

# Enable Passive Mode
New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender" -Name "PassiveMode" -Value 1

# Disable Real-Time Monitoring and Scheduled Scans
Set-MpPreference -DisableRealtimeMonitoring $true
Set-MpPreference -DisableScheduledScan $true

# Add CrowdStrike Exclusions
$csPaths = @(
    "C:\Program Files\CrowdStrike",
    "C:\Windows\System32\drivers\CrowdStrike"
)
$csProcesses = @(
    "CSFalconService.exe",
    "CSFalconContainer.exe"
)

foreach ($path in $csPaths) {
    Add-MpPreference -ExclusionPath $path
}

foreach ($proc in $csProcesses) {
    Add-MpPreference -ExclusionProcess $proc
}

# Optional: Confirm Defender is in Passive Mode
$mode = (Get-MpComputerStatus).AMRunningMode
Write-Host "Defender AMRunningMode: $mode"
