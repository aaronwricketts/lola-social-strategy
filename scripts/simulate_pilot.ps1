<#
  simulate_pilot.ps1  -  SIMULATED pilot data in the Layer 2 codebook format.

  Purpose: test the pipeline (code checks, relative performance, charts) before
  any real data exist. The output is NOT evidence and must never be reported
  as a finding.

  Design: 10 simulated accounts (2 per benchmark category), 15 posts each = 150 posts.
  NO EFFECTS ARE BUILT IN. Views depend only on an account baseline plus random
  noise; every content code is drawn at random, independently of views.
  Any pattern that appears in the output is therefore noise.

  Simplification: all simulated posts are videos with public view counts.

  Usage (from the repository root):
    powershell -ExecutionPolicy Bypass -File scripts/simulate_pilot.ps1
#>
param(
  [int]$Seed = 20261216,
  [string]$Out = '',
  [string]$ObservedOn = '2026-12-15'
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $Out) { $Out = Join-Path $here '..\data\simulated\simulated_pilot.csv' }
$script:rng = New-Object System.Random($Seed)

function Get-Normal {
  # Box-Muller transform: standard normal draw
  $u1 = 1.0 - $script:rng.NextDouble()
  $u2 = $script:rng.NextDouble()
  [math]::Sqrt(-2.0 * [math]::Log($u1)) * [math]::Cos(2.0 * [math]::PI * $u2)
}
function Get-Pick([object[]]$Items) { $Items[$script:rng.Next($Items.Count)] }
function Get-Chance([double]$P) { $script:rng.NextDouble() -lt $P }

$categories = 'direct_adjacent', 'viral_first', 'product_led', 'founder_led', 'local_utility'
$pillars    = 'product', 'education', 'entertainment', 'community', 'founder', 'local', 'promotion'
$formats    = 'talking_head', 'skit', 'tutorial_demo', 'pov', 'listicle', 'street_interview', 'trend_montage', 'ugc_review'
$hooks      = 'question', 'bold_claim', 'surprising_object', 'price_reveal', 'problem_statement', 'visual_interrupt', 'story_opener', 'none'
$appeals    = 'awe', 'amusement', 'surprise', 'curiosity', 'anxiety', 'anger', 'sadness', 'practical_utility', 'none'
$stories    = 'none', 'problem_solution', 'before_after', 'reveal', 'narrative_arc', 'list'
$brand      = 'none', 'incidental', 'featured', 'central'
$persons    = 'none', 'founder', 'employee', 'creator', 'customer'
$interact   = 'none', 'none', 'none', 'question', 'prompt_to_comment', 'poll', 'contest'
$ctas       = 'none', 'follow', 'comment', 'save_share', 'link_in_bio', 'download', 'dm'
$highArousal = 'awe', 'amusement', 'surprise', 'anxiety', 'anger'

$observed = [datetime]::ParseExact($ObservedOn, 'yyyy-MM-dd', $null)
$rows = New-Object System.Collections.Generic.List[object]
$acc = 0

foreach ($cat in $categories) {
  foreach ($platform in 'instagram', 'tiktok') {
    $acc++
    $accountId = 'SIM{0:D2}' -f $acc
    # Account baseline: log-normal, median about 8,000 views
    $baseline = [math]::Exp(9.0 + 1.2 * (Get-Normal))
    for ($p = 1; $p -le 15; $p++) {
      $age      = 14 + $script:rng.Next(0, 227)
      $views    = [math]::Max(50, [math]::Round($baseline * [math]::Exp(1.0 * (Get-Normal))))
      $likes    = [math]::Round($views * (0.02 + 0.07 * $script:rng.NextDouble()))
      $comments = [math]::Round($likes * (0.01 + 0.05 * $script:rng.NextDouble()))
      $appeal   = Get-Pick $appeals
      $arousal  = if ($highArousal -contains $appeal) { 'high' } elseif ($appeal -eq 'sadness') { 'low' } else { 'none' }
      $person   = Get-Pick $persons
      $rows.Add([pscustomobject][ordered]@{
        post_id           = ('{0}_{1:D2}' -f $accountId, $p)
        data_status       = 'simulated'
        account_id        = $accountId
        category          = $cat
        platform          = $platform
        url               = 'SIMULATED'
        date_posted       = $observed.AddDays(-$age).ToString('yyyy-MM-dd')
        observed_on       = $ObservedOn
        post_age_days     = $age
        views             = [int64]$views
        likes             = [int64]$likes
        comments          = [int64]$comments
        duration_s        = 7 + $script:rng.Next(0, 84)
        media_type        = 'video'
        pillar            = Get-Pick $pillars
        format            = Get-Pick $formats
        hook_type         = Get-Pick $hooks
        emotional_appeal  = $appeal
        arousal           = $arousal
        storytelling      = Get-Pick $stories
        brand_integration = Get-Pick $brand
        person_on_camera  = $person
        creator_collab    = if ($person -eq 'creator' -and (Get-Chance 0.5)) { 'yes' } else { 'no' }
        interactivity     = Get-Pick $interact
        vividness         = 'high'
        local_reference   = if (Get-Chance 0.25) { 'yes' } else { 'no' }
        cta               = Get-Pick $ctas
        paid_flag         = if (Get-Chance 0.05) { 'yes' } else { 'no' }
        coded_by          = 'simulated'
      })
    }
  }
}

$dir = Split-Path $Out -Parent
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
$rows | Export-Csv -Path $Out -NoTypeInformation -Encoding UTF8
Write-Output ("Wrote {0} SIMULATED rows to {1} (seed {2})" -f $rows.Count, (Resolve-Path $Out), $Seed)
