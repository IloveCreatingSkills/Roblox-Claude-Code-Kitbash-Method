<#
.SYNOPSIS
  Keeps the Claude and Codex copies of the roblox-kitbash skill in sync.

.DESCRIPTION
  Source of truth: skills/roblox-kitbash (Claude).
  1. Refreshes references/ in the Claude skill from docs/, examples/ and scripts/
     (including docs/STUDIO_WALKTHROUGH.md and scripts/build_kit_parts.luau).
  2. Mirrors the Claude skill folder into .agents/skills/roblox-kitbash (Codex),
     except SKILL.md, which differs on purpose (Codex has "Tooling notes (Codex)").
  3. Checks that every references/ file in both skills is identical to its source.
  4. Compares the two SKILL.md files: Hard rules and Score criteria must be identical;
     other differences are listed.
  Nothing is uploaded or deleted outside the Codex references/ folder.

.PARAMETER DryRun
  Only report what would change.
#>
param([switch]$DryRun)

$ErrorActionPreference = 'Stop'
$root   = Split-Path -Parent $PSScriptRoot
$claude = Join-Path $root 'skills\roblox-kitbash'
$codex  = Join-Path $root '.agents\skills\roblox-kitbash'
$utf8   = New-Object System.Text.UTF8Encoding($false)

function Copy-IfDifferent($src, $dst) {
  if (-not (Test-Path $src)) { Write-Host "MISSING source: $src" -ForegroundColor Red; return $false }
  $same = (Test-Path $dst) -and ((Get-FileHash $src).Hash -eq (Get-FileHash $dst).Hash)
  if ($same) { return $false }
  Write-Host ("  update: " + $dst.Substring($root.Length + 1))
  if (-not $DryRun) {
    New-Item -ItemType Directory -Force (Split-Path $dst) | Out-Null
    Copy-Item $src $dst -Force
  }
  return $true
}

function Get-Section($path, $startPattern) {
  $lines = ([System.IO.File]::ReadAllText($path, $utf8) -replace "`r`n", "`n") -split "`n"
  $out = @(); $on = $false
  foreach ($l in $lines) {
    if ($on -and $l -match '^#{1,2} ' -and $l -notmatch $startPattern) { break }
    if ($l -match $startPattern) { $on = $true }
    if ($on) { $out += $l }
  }
  return ($out -join "`n").Trim()
}

function Get-ScoreTable($path) {
  $lines = ([System.IO.File]::ReadAllText($path, $utf8) -replace "`r`n", "`n") -split "`n"
  # The score table is the first table whose header row starts "| Item | 1 | 2 |".
  # SKILL.md has it under "Step 5" and METHOD.md under "Score criteria", so do not rely on a heading.
  $start = -1
  for ($k = 0; $k -lt $lines.Count; $k++) {
    if ($lines[$k] -match '^\|\s*Item\s*\|\s*1\s*\|\s*2\s*\|') { $start = $k; break }
  }
  if ($start -lt 0) { return '' }
  $tbl = @()
  for ($j = $start; $j -lt $lines.Count; $j++) {
    if ($lines[$j] -match '^\|') { $tbl += $lines[$j].TrimEnd() } else { break }
  }
  return ($tbl -join "`n")
}

$changed = 0
Write-Host "Step 1: refresh references/ from docs/, examples/ and scripts/"
$refs = @(
  @('docs\METHOD.md', 'references\METHOD.md'),
  @('docs\GLOSSARY.md', 'references\GLOSSARY.md'),
  @('examples\parts_kit_example.json', 'references\parts_kit_example.json'),
  @('examples\model_brief_example.md', 'references\model_brief_example.md'),
  @('examples\worked_example.md', 'references\worked_example.md'),
  @('docs\STUDIO_WALKTHROUGH.md', 'references\STUDIO_WALKTHROUGH.md'),
  @('scripts\build_kit_parts.luau', 'references\build_kit_parts.luau')
)
foreach ($r in $refs) { if (Copy-IfDifferent (Join-Path $root $r[0]) (Join-Path $claude $r[1])) { $changed++ } }

Write-Host "Step 2: mirror Claude skill folder to Codex folder (SKILL.md excluded)"
Get-ChildItem (Join-Path $claude 'references') -File | ForEach-Object {
  if (Copy-IfDifferent $_.FullName (Join-Path $codex ('references\' + $_.Name))) { $changed++ }
}
$codexRefs = Join-Path $codex 'references'
if (Test-Path $codexRefs) {
  Get-ChildItem $codexRefs -File | Where-Object { -not (Test-Path (Join-Path $claude ('references\' + $_.Name))) } | ForEach-Object {
    Write-Host ("  extra file only in Codex references (not removed): " + $_.Name) -ForegroundColor Yellow
  }
}

Write-Host "Step 2b: check that references/ files are identical to their sources in both skills"
$identProblems = 0
foreach ($r in $refs) {
  $srcPath = Join-Path $root $r[0]
  foreach ($skill in @($claude, $codex)) {
    $dstPath = Join-Path $skill $r[1]
    $label = $dstPath.Substring($root.Length + 1)
    if (-not (Test-Path $srcPath)) { Write-Host "  MISSING source $($r[0])" -ForegroundColor Red; $identProblems++; continue }
    if (-not (Test-Path $dstPath)) {
      $tag = if ($DryRun) { 'MISSING (would be created)' } else { 'MISSING' }
      Write-Host "  $tag $label" -ForegroundColor Yellow
      if (-not $DryRun) { $identProblems++ }
      continue
    }
    if ((Get-FileHash $srcPath).Hash -ne (Get-FileHash $dstPath).Hash) {
      Write-Host "  DIFF $label differs from $($r[0])" -ForegroundColor Yellow
      if (-not $DryRun) { $identProblems++ }
    }
  }
}
if ($identProblems -eq 0) { Write-Host "  OK   references/ files match their sources (or only a dry run is pending)" }
Write-Host "Step 3: compare SKILL.md files"
$cs = Join-Path $claude 'SKILL.md'; $xs = Join-Path $codex 'SKILL.md'
$problems = $identProblems
$hc = Get-Section $cs '^## Hard rules'; $hx = Get-Section $xs '^## Hard rules'
if ($hc -ne '' -and $hc -eq $hx) { Write-Host "  OK   Hard rules identical" }
else { Write-Host "  DIFF Hard rules differ or missing" -ForegroundColor Red; $problems++ }
$tc = Get-ScoreTable $cs; $tx = Get-ScoreTable $xs; $tm = Get-ScoreTable (Join-Path $root 'docs\METHOD.md')
if ($tc -ne '' -and $tc -ceq $tx -and $tc -ceq $tm) { Write-Host "  OK   Score criteria identical (Claude, Codex, METHOD.md)" }
else { Write-Host "  DIFF Score criteria differ or missing" -ForegroundColor Red; $problems++ }

$a = [System.IO.File]::ReadAllLines($cs, $utf8); $b = [System.IO.File]::ReadAllLines($xs, $utf8)
$d = Compare-Object $a $b | Where-Object { $_.InputObject.Trim() -ne '' }
Write-Host ("  Other line differences (Claude '<=' vs Codex '=>'): " + @($d).Count)
$d | ForEach-Object { Write-Host ("    " + $_.SideIndicator + " " + $_.InputObject) }
Write-Host ("  Lines: Claude " + $a.Count + ", Codex " + $b.Count + " (keep both under about 250)")
if ($a.Count -gt 250 -or $b.Count -gt 250) { Write-Host "  WARN a SKILL.md is over 250 lines" -ForegroundColor Yellow }

Write-Host ""
$mode = if ($DryRun) { ' (dry run, nothing written)' } else { '' }
Write-Host "Done$mode. Files updated: $changed. Section problems: $problems."
if ($problems -gt 0) { exit 1 }
