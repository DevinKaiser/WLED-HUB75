# Compare SM16380 startup timing with the same stationary image throughout.
param(
  [Parameter(Mandatory, Position=0)]
  [ValidatePattern('^[a-zA-Z0-9.-]+$')]
  [string]$Device,
  [switch]$IncludeRegister,
  [switch]$CompareCombined,
  [switch]$Recover
)

$ErrorActionPreference = 'Stop'
$uri = "http://$Device/json/state"

# Wait for the worker to finish a page with the selected settings.
function Set-StartupTest([int]$Id) {
  $body = @{smTest = $Id} | ConvertTo-Json -Compress
  Invoke-RestMethod -Uri $uri -Method Post -Body $body -ContentType 'application/json' -TimeoutSec 5 | Out-Null
  for ($attempt = 0; $attempt -lt 12; $attempt++) {
    Start-Sleep -Milliseconds 250
    $state = Invoke-RestMethod -Uri $uri -TimeoutSec 5
    if ($null -ne $state.smTest -and $state.smTest -eq $Id) { return }
  }
  throw "No completed page reported for T$Id."
}

$initial = Invoke-RestMethod -Uri $uri -TimeoutSec 5
if ($null -eq $initial.smTest) { throw 'Install the SM16380 startup test firmware first.' }
if ($Recover) {
  if ($IncludeRegister -or $CompareCombined) { throw 'Use -Recover by itself.' }
  if ($initial.smTest -ne 6) { throw 'Recovery requires the combined T6 firmware with T6 active.' }
  # Leave the effect and brightness alone. Allow time for repeated register passes.
  try {
    foreach ($id in 2, 5) {
      Set-StartupTest $id
      Write-Host "T$id confirmed. Holding for two seconds."
      Start-Sleep -Seconds 2
    }
  } finally {
    Set-StartupTest 6
    Write-Host 'Controller reports T6. Check the panel for alignment.'
  }
  return
}
if (!$initial.on -or $initial.bri -ne 1) { throw 'Select Solid white, turn on and set brightness to 1/255.' }
$labels = @('Baseline', '8-clock pulse', '4-clock pulse', 'Early address', 'Late address', 'Reference register 0x1630', '4-clock pulse + 0x1630')
$sequence = @(0, 1, 2, 3, 4)
if ($IncludeRegister) { $sequence += 5 }
if ($CompareCombined) { $sequence = @(2, 5, 6) }
$completed = $false
try {
  foreach ($id in $sequence) {
    Set-StartupTest $id
    $reply = Read-Host "T$id $($labels[$id]). Take one photo. Enter to continue, Q to stop if unstable"
    if ($reply -eq 'Q') { return }
  }
  $completed = $true
} finally {
  if ($completed -and $CompareCombined) {
    Write-Host 'Combined profile T6 remains active.'
  } else {
    Set-StartupTest 0
    Write-Host 'Baseline T0 restored until reboot.'
  }
}
