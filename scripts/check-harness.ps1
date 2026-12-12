param(
  [ValidateSet('dsh', 'opencode')]
  [string]$Harness,
  [string]$RepoRoot,
  [string]$ProjectRoot
)

$ErrorActionPreference = 'Stop'
if (-not $RepoRoot) { $RepoRoot = Split-Path -Parent $PSScriptRoot }

$operations = @(
  'SPAWN_WORKER',
  'SPAWN_REVIEWER',
  'BOARD',
  'WORKSPACE',
  'CHECKPOINT',
  'COMPILE',
  'TEST',
  'PLAYTEST',
  'EDIT_ASSET',
  'HUMAN_GATE',
  'GOAL',
  'SKILLS'
)

# Strings that must never appear in the neutral core.
$forbidden = @(
  'Antigravity',
  'Gemini',
  'gemini-',
  'unity_open_mcp',
  'unity_senses_',
  'Roblox_Studio',
  'workspace: "share"'
)

$failures = New-Object System.Collections.ArrayList

function Test-Operations([string]$label, [string]$text) {
  foreach ($op in $operations) {
    if ($text -notmatch [regex]::Escape($op)) {
      [void]$failures.Add("${label}: operation $op is not defined")
    }
  }
}

$harnessDir = Join-Path $RepoRoot 'harness'
if (Test-Path $harnessDir) {
  $files = @()
  if ($Harness) {
    $files += (Join-Path $harnessDir ($Harness + '.md'))
  }
  else {
    $files += Get-ChildItem $harnessDir -Filter '*.md' | Where-Object { $_.Name -ne 'README.md' } | ForEach-Object { $_.FullName }
  }

  foreach ($file in $files) {
    if (-not (Test-Path $file)) {
      [void]$failures.Add("missing harness file: $file")
      continue
    }
    Test-Operations -label (Split-Path $file -Leaf) -text (Get-Content -Path $file -Raw)
  }
}

$brain = Join-Path $RepoRoot 'Brain~'
if (Test-Path $brain) {
  Get-ChildItem $brain -Recurse -File | Where-Object { $_.Extension -in @('.md', '.ps1', '.json') } | ForEach-Object {
    $name = $_.FullName.Substring($RepoRoot.Length + 1)
    $text = Get-Content -Path $_.FullName -Raw
    foreach ($word in $forbidden) {
      if ($text -match [regex]::Escape($word)) {
        [void]$failures.Add("${name}: harness-specific text found: $word")
      }
    }
  }
}

if ($ProjectRoot) {
  $installed = Join-Path (Join-Path $ProjectRoot 'Brain~') '00_Company_Rules\HARNESS.md'
  if (-not (Test-Path $installed)) {
    [void]$failures.Add("installed HARNESS.md is missing: $installed")
  }
  else {
    Test-Operations -label 'installed HARNESS.md' -text (Get-Content -Path $installed -Raw)
  }
}

if ($failures.Count -gt 0) {
  foreach ($failure in $failures) { Write-Host "FAIL  $failure" -ForegroundColor Red }
  exit 1
}

Write-Host 'OK: harness bindings define every operation and the core is neutral.' -ForegroundColor Green
exit 0
