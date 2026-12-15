<#
  check_codes.ps1  -  validates a coded data file against codebook/allowed_values.csv.

  Checks:
    1. every coded column holds an allowed code, 'unclear', or is blank
       (multi-coded values are separated by ';')
    2. post_id (or account_id for Layer 1 files) is present and unique
  Prints PASS or FAIL and exits with code 0 (pass) or 1 (fail).

  Usage (from the repository root):
    powershell -ExecutionPolicy Bypass -File scripts/check_codes.ps1 -Data data/simulated/simulated_pilot.csv
#>
param(
  [Parameter(Mandatory = $true)][string]$Data,
  [string]$Allowed = ''
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $Allowed) { $Allowed = Join-Path $here '..\codebook\allowed_values.csv' }
$allowedRows = Import-Csv $Allowed
$codes = @{}
foreach ($a in $allowedRows) {
  if (-not $codes.ContainsKey($a.variable)) { $codes[$a.variable] = New-Object System.Collections.Generic.HashSet[string] }
  [void]$codes[$a.variable].Add($a.code)
}

$rows = @(Import-Csv $Data)
if ($rows.Count -eq 0) { Write-Output 'FAIL: no rows'; exit 1 }
$columns = $rows[0].PSObject.Properties.Name
$errors = New-Object System.Collections.Generic.List[string]

# 1. allowed codes
$checked = @($columns | Where-Object { $codes.ContainsKey($_) })
foreach ($col in $checked) {
  $i = 1
  foreach ($r in $rows) {
    $i++
    $value = [string]$r.$col
    if ($value -eq '' -or $value -eq 'unclear') { continue }
    foreach ($part in ($value -split ';')) {
      if (-not $codes[$col].Contains($part.Trim())) { $errors.Add("line ${i}: $col = '$part' is not in the codebook") }
    }
  }
}

# 2. unique id
$idCol = if ($columns -contains 'post_id') { 'post_id' } elseif ($columns -contains 'account_id') { 'account_id' } else { $null }
if (-not $idCol) { $errors.Add('no post_id or account_id column') }
else {
  $missing = @($rows | Where-Object { [string]$_.$idCol -eq '' }).Count
  if ($missing) { $errors.Add("$missing rows without $idCol") }
  $dupes = @($rows | Group-Object $idCol | Where-Object Count -gt 1)
  foreach ($d in $dupes) { $errors.Add("duplicate ${idCol}: $($d.Name)") }
}

Write-Output ("Rows: {0} | Coded columns checked: {1} ({2})" -f $rows.Count, $checked.Count, ($checked -join ', '))
if ($errors.Count -eq 0) { Write-Output 'PASS: all codes valid, ids unique'; exit 0 }
$errors | Select-Object -First 50 | ForEach-Object { Write-Output $_ }
Write-Output ("FAIL: {0} problem(s)" -f $errors.Count)
exit 1
