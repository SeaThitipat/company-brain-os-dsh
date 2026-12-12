param(
  [ValidateSet('web', 'game-roblox', 'game-unity', 'mcu', 'research', 'all')]
  [string]$Type = 'all',
  [ValidateSet('dsh', 'opencode')]
  [string]$Harness = 'dsh',
  [string]$Target = '.',
  [switch]$UpdateCore,
  [switch]$AllowPreview,
  [switch]$NoRootShim,
  [switch]$NoSkills,
  [switch]$SkipCheck
)

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceBrain = Join-Path $repoRoot 'Brain~'
$harnessDir = Join-Path $repoRoot 'harness'
$harnessFile = Join-Path $harnessDir ($Harness + '.md')
$resolvedTarget = (Resolve-Path $Target).Path
$destBrain = Join-Path $resolvedTarget 'Brain~'

if (-not (Test-Path $sourceBrain)) { throw "Brain~ template not found: $sourceBrain" }
if (-not (Test-Path $harnessFile)) { throw "Harness file not found: $harnessFile. Add harness/$Harness.md first." }

function Get-FrontmatterValue([string]$Path, [string]$Key) {
  $line = Select-String -Path $Path -Pattern ('^' + [regex]::Escape($Key) + ':\s*(.+)$') | Select-Object -First 1
  if ($null -eq $line) { return $null }
  return $line.Matches[0].Groups[1].Value.Trim()
}

$status = Get-FrontmatterValue $harnessFile 'status'
if ($status -eq 'preview' -and -not $AllowPreview) {
  throw "Harness '$Harness' has status 'preview'. Finish harness/$Harness.md first, or pass -AllowPreview."
}

function Remove-PlaybookAndDept([string]$brainRoot, [string]$playbook, [string]$dept) {
  $deptDir = Join-Path $brainRoot '01_Project\Departments'
  $playbookDir = Join-Path $brainRoot '00_Company_Rules\Playbooks'
  if ($playbook) { Remove-Item (Join-Path $playbookDir $playbook) -Force -ErrorAction SilentlyContinue }
  if ($dept) { Remove-Item (Join-Path $deptDir $dept) -Force -ErrorAction SilentlyContinue }
}

function Prune-BrainByType([string]$brainRoot, [string]$projectType) {
  $visualReview = Join-Path $brainRoot '06_Tools\visual-review.template.mjs'

  switch ($projectType) {
    'web' {
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
    }
    'game-roblox' {
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'game-unity' {
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'mcu' {
      Remove-PlaybookAndDept $brainRoot 'ART_DIRECTION_PLAYBOOK.md' 'Art_Direction.md'
      Remove-PlaybookAndDept $brainRoot 'DESIGN_UI_PLAYBOOK.md' 'Design_UI.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'research' {
      Remove-PlaybookAndDept $brainRoot 'ART_DIRECTION_PLAYBOOK.md' 'Art_Direction.md'
      Remove-PlaybookAndDept $brainRoot 'DESIGN_UI_PLAYBOOK.md' 'Design_UI.md'
      Remove-PlaybookAndDept $brainRoot 'HARDWARE_MCU_PLAYBOOK.md' 'Hardware_MCU.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_ROBLOX_PLAYBOOK.md' 'Game_Roblox.md'
      Remove-PlaybookAndDept $brainRoot 'GAME_UNITY_PLAYBOOK.md' 'Game_Unity.md'
      Remove-Item $visualReview -Force -ErrorAction SilentlyContinue
    }
    'all' { }
  }
}

function Install-Harness([string]$brainRoot) {
  $rulesDir = Join-Path $brainRoot '00_Company_Rules'
  Copy-Item -Path $harnessFile -Destination (Join-Path $rulesDir 'HARNESS.md') -Force
}

function Write-RootShim([string]$root) {
  $shimPath = Join-Path $root 'AGENTS.md'
  $templatePath = Join-Path $repoRoot 'templates\root-AGENTS.md'
  $marker = 'company-brain-os'
  if (-not (Test-Path $templatePath)) { throw "Root shim template not found: $templatePath" }
  $shim = Get-Content -Path $templatePath -Raw
  if (Test-Path $shimPath) {
    $existing = Get-Content -Path $shimPath -Raw
    if ($existing -notmatch [regex]::Escape($marker)) {
      Write-Warning "AGENTS.md already exists and was not written by Company Brain OS. Left unchanged."
      return
    }
  }
  Set-Content -Path $shimPath -Value $shim -NoNewline
}

function Install-Skills([string]$root) {
  if ($NoSkills) { return }
  $sourceSkills = Join-Path $repoRoot 'templates\skills'
  if (-not (Test-Path $sourceSkills)) { return }
  $destSkills = Join-Path $root '.agents\skills'
  New-Item -ItemType Directory -Path $destSkills -Force | Out-Null
  Get-ChildItem $sourceSkills -Directory | ForEach-Object {
    $dest = Join-Path $destSkills $_.Name
    if (Test-Path $dest) {
      Write-Host "Skill already present, kept: $($_.Name)"
    }
    else {
      Copy-Item -Path $_.FullName -Destination $dest -Recurse -Force
      Write-Host "Skill installed: $($_.Name)"
    }
  }
}

function Invoke-HarnessCheck([string]$root) {
  if ($SkipCheck) { return }
  & (Join-Path $PSScriptRoot 'check-harness.ps1') -RepoRoot $repoRoot -ProjectRoot $root
  if ($LASTEXITCODE -ne 0) { throw 'Harness check failed. Fix the reported items before installing.' }
}

if ($UpdateCore) {
  if (-not (Test-Path $destBrain)) {
    throw "Destination '$destBrain' does not exist. Run without -UpdateCore for a fresh install."
  }

  $stageDir = Join-Path ([System.IO.Path]::GetTempPath()) ('brain-stage-' + [System.Guid]::NewGuid().ToString('N'))
  try {
    Copy-Item -Path $sourceBrain -Destination $stageDir -Recurse -Force
    Prune-BrainByType -brainRoot $stageDir -projectType $Type

    Copy-Item -Path (Join-Path $stageDir 'AGENTS.md') -Destination (Join-Path $destBrain 'AGENTS.md') -Force

    foreach ($syncFolder in @('00_Company_Rules', '06_Tools')) {
      $destFolder = Join-Path $destBrain $syncFolder
      if (Test-Path $destFolder) {
        Remove-Item -Path $destFolder -Recurse -Force
      }
      Copy-Item -Path (Join-Path $stageDir $syncFolder) -Destination $destFolder -Recurse -Force
    }

    Install-Harness -brainRoot $destBrain
  }
  finally {
    if (Test-Path $stageDir) {
      Remove-Item -Path $stageDir -Recurse -Force -ErrorAction SilentlyContinue
    }
  }

  if (-not $NoRootShim) { Write-RootShim -root $resolvedTarget }
  Install-Skills -root $resolvedTarget
  Invoke-HarnessCheck -root $resolvedTarget

  Write-Host "Synced Brain~ core ($Type, harness: $Harness) at: $destBrain"
  Write-Host 'Preserved: 01_Project/, 02_Tasks/, 03_Reports/, 04_Logs/, 05_Diagrams/.'
  exit 0
}

if (Test-Path $destBrain) {
  throw "Destination '$destBrain' already exists. Pass -UpdateCore to sync core rules, or remove/back it up first."
}

Copy-Item -Path $sourceBrain -Destination $destBrain -Recurse -Force
Prune-BrainByType -brainRoot $destBrain -projectType $Type
Install-Harness -brainRoot $destBrain
if (-not $NoRootShim) { Write-RootShim -root $resolvedTarget }
Install-Skills -root $resolvedTarget
Invoke-HarnessCheck -root $resolvedTarget

Write-Host "Initialized Brain~ ($Type, harness: $Harness) at: $destBrain"
Write-Host "Harness binding: $(Join-Path $destBrain '00_Company_Rules\HARNESS.md')"
Write-Host 'Next: fill Brain~/01_Project/Overview.md and Brain~/01_Project/PROJECT_STACK.md.'
