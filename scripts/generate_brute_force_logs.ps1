# Simulates Windows Event ID 4625 (Failed Logon) for Splunk ingest testing
param (
    [int]$Attempts = 20,
    [string]$TargetUser = "Administrator",
    [string]$SourceIp = "192.168.1.100"
)

Write-Host "Starting Brute Force Simulation against user: $TargetUser from IP: $SourceIp..." -ForegroundColor Yellow

for ($i = 1; $i -le $Attempts; $i++) {
    Write-Host "[$i/$Attempts] Simulating failed login..." -ForegroundColor Red
    
    # In a real environment, we would use New-EventLog or Write-EventLog to write to the Security log,
    # but the Security log is protected. For lab purposes, we output to Application or echo out.
    Write-EventLog -LogName Application -Source "Splunk-Lab-Simulator" -EntryType Warning -EventId 4625 -Message "Failed login attempt from $SourceIp for user $TargetUser. (Simulated Event)"
    
    Start-Sleep -Milliseconds (Get-Random -Minimum 100 -Maximum 500)
}

Write-Host "Simulation complete. Check Splunk Search for EventCode=4625." -ForegroundColor Green
