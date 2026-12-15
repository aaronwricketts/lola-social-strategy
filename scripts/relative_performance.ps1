<#
  relative_performance.ps1  -  computes relative performance (RP) per post and
  summaries by format and hook type.

  RP = views of the post / median views of the same account on the same platform,
  over eligible posts (post_age_days >= MinAge, views public).
  RP = 1.0 means a typical post for that account.

  Writes, with a prefix taken from the input file name:
    output/<name>_rp.csv              one row per eligible post
    output/<name>_rp_by_format.csv    n, median, Q1, Q3 of RP per format
    output/<name>_rp_by_hook.csv      n, median, Q1, Q3 of RP per hook type

  Usage (from the repository root):
    powershell -ExecutionPolicy Bypass -File scripts/relative_performance.ps1 -In data/simulated/simulated_pilot.csv
#>
param(
  [Parameter(Mandatory = $true)][string]$In,
  [string]$OutDir = '',
  [int]$MinAge = 14
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $OutDir) { $OutDir = Join-Path $here '..\output' }

function Get-Quantile([double[]]$Values, [double]$P) {
  # Linear interpolation between order statistics (same as R's default, type 7)
  $s = @($Values | Sort-Object)
  $n = $s.Count
  if ($n -eq 0) { return $null }
  if ($n -eq 1) { return $s[0] }
  $h = ($n - 1) * $P
  $lo = [math]::Floor($h)
  $hi = [math]::Ceiling($h)
  return $s[$lo] + ($h - $lo) * ($s[$hi] - $s[$lo])
}

$name = [IO.Path]::GetFileNameWithoutExtension($In)
$rows = @(Import-Csv $In | Where-Object { [int]$_.post_age_days -ge $MinAge -and [string]$_.views -ne '' })

$medians = @{}
foreach ($g in ($rows | Group-Object account_id, platform)) {
  $medians[$g.Name] = Get-Quantile ([double[]]@($g.Group | ForEach-Object { [double]$_.views })) 0.5
}

$rp = foreach ($r in $rows) {
  $key = '{0}, {1}' -f $r.account_id, $r.platform
  $m = $medians[$key]
  [pscustomobject][ordered]@{
    post_id              = $r.post_id
    data_status          = $r.data_status
    account_id           = $r.account_id
    category             = $r.category
    platform             = $r.platform
    format               = $r.format
    hook_type            = $r.hook_type
    views                = [double]$r.views
    account_median_views = [math]::Round($m, 1)
    relative_performance = [math]::Round([double]$r.views / $m, 4)
    outcome_basis        = 'views'
  }
}

function Get-Summary($Items, [string]$By) {
  foreach ($g in ($Items | Group-Object $By | Sort-Object Name)) {
    $v = [double[]]@($g.Group | ForEach-Object { $_.relative_performance })
    [pscustomobject][ordered]@{
      $By       = $g.Name
      n         = $g.Count
      median_rp = [math]::Round((Get-Quantile $v 0.5), 3)
      q1_rp     = [math]::Round((Get-Quantile $v 0.25), 3)
      q3_rp     = [math]::Round((Get-Quantile $v 0.75), 3)
    }
  }
}

if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }
$rp | Export-Csv (Join-Path $OutDir "${name}_rp.csv") -NoTypeInformation -Encoding UTF8
$byFormat = @(Get-Summary $rp 'format')
$byHook   = @(Get-Summary $rp 'hook_type')
$byFormat | Export-Csv (Join-Path $OutDir "${name}_rp_by_format.csv") -NoTypeInformation -Encoding UTF8
$byHook   | Export-Csv (Join-Path $OutDir "${name}_rp_by_hook.csv") -NoTypeInformation -Encoding UTF8

$all = [double[]]@($rp | ForEach-Object { $_.relative_performance })
$share2 = @($all | Where-Object { $_ -ge 2 }).Count / $all.Count
Write-Output ("Eligible posts: {0} | accounts x platforms: {1}" -f $rp.Count, $medians.Count)
Write-Output ("Format medians range {0:N2} to {1:N2} | posts at 2x median or more: {2:P0} | max RP: {3:N1}" -f `
  ($byFormat | Measure-Object median_rp -Minimum).Minimum, ($byFormat | Measure-Object median_rp -Maximum).Maximum, $share2, ($all | Measure-Object -Maximum).Maximum)
$byFormat | Format-Table -AutoSize | Out-String | Write-Output
