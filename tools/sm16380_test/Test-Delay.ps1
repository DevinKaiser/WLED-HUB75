# Compare SM16380 data delays while leaving the current WLED image unchanged.
param(
  [Parameter(Mandatory, Position=0)]
  [ValidatePattern('^[a-zA-Z0-9.-]+$')]
  [string]$Device
)

$ErrorActionPreference = 'Stop'
$uri = "http://$Device/json/state"

# Wait for an actual DMA page handoff before prompting for a photograph.
function Set-PanelDelay([int]$Slots) {
  $body = @{smDelay = $Slots} | ConvertTo-Json -Compress
  Invoke-RestMethod -Uri $uri -Method Post -Body $body -ContentType 'application/json' -TimeoutSec 5 | Out-Null
  for ($attempt = 0; $attempt -lt 12; $attempt++) {
    Start-Sleep -Milliseconds 250
    $state = Invoke-RestMethod -Uri $uri -TimeoutSec 5
    if ($null -ne $state.smDelay -and $state.smDelay -eq $Slots) { return }
  }
  throw "The panel did not confirm delay $Slots."
}

$initial = Invoke-RestMethod -Uri $uri -TimeoutSec 5
if ($null -eq $initial.smDelay -or ($initial.smDelay -lt 0 -and !($initial.smTest -gt 0))) {
  throw 'No active SM16380 diagnostic output. Check firmware and LED configuration.'
}
try {
  foreach ($slots in 0, 4, 8, 10) {
    Set-PanelDelay $slots
    $reply = Read-Host "Delay $slots confirmed. Take photo D$slots. Press Enter to continue or Q to stop"
    if ($reply -eq 'Q') { break }
  }
} finally {
  Set-PanelDelay 0
  Write-Host 'Baseline timing restored.'
}
