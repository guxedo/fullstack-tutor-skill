# Installer for the tutor-fullstack-react-node skill (Agent Skills / SKILL.md format) on Windows.
# Usage examples:
#   .\install.ps1                              # detected agents, global install
#   .\install.ps1 -Agent claude-code,codex     # specific agents
#   .\install.ps1 -Agent all -Project C:\code\jobtrail
#   .\install.ps1 -Zip                         # zip for Claude Desktop / claude.ai
#   .\install.ps1 -Uninstall -Agent all
param(
  [string[]]$Agent = @(),
  [string]$Project = "",
  [switch]$Link,
  [switch]$Zip,
  [switch]$Uninstall,
  [switch]$List
)
$ErrorActionPreference = "Stop"
$SkillName = "tutor-fullstack-react-node"
$RepoUrl = if ($env:TUTOR_REPO_URL) { $env:TUTOR_REPO_URL } else { "https://github.com/guxedo/fullstack-tutor-skill" }
$ScriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
$Src = Join-Path $ScriptDir "skills\$SkillName"
$AllAgents = @("claude-code","codex","cursor","gemini-cli","antigravity","devin","windsurf","copilot")
$H = $env:USERPROFILE

function Get-GlobalDir($a) {
  switch ($a) {
    "claude-code" { "$H\.claude\skills" }
    "codex"       { "$H\.agents\skills" }   # also read by Cursor and Devin
    "cursor"      { "$H\.cursor\skills" }
    "gemini-cli"  { "$H\.gemini\skills" }
    "antigravity" { "$H\.gemini\config\skills" }
    "devin"       { "$env:APPDATA\devin\skills" }
    "windsurf"    { "$H\.codeium\windsurf\skills" }
    "copilot"     { "$H\.copilot\skills" }
    default       { throw "Unknown agent: $a" }
  }
}
function Get-ProjectDir($a, $p) {
  switch ($a) {
    "claude-code" { "$p\.claude\skills" }
    { $_ -in "codex","antigravity" } { "$p\.agents\skills" }
    "cursor"      { "$p\.cursor\skills" }
    "gemini-cli"  { "$p\.gemini\skills" }
    "devin"       { "$p\.devin\skills" }
    "windsurf"    { "$p\.windsurf\skills" }
    "copilot"     { "$p\.github\skills" }
    default       { throw "Unknown agent: $a" }
  }
}
function Test-Detected($a) {
  switch ($a) {
    "claude-code" { Test-Path "$H\.claude" }
    "codex"       { Test-Path "$H\.codex" }
    "cursor"      { Test-Path "$H\.cursor" }
    "gemini-cli"  { (Test-Path "$H\.gemini") -and [bool](Get-Command gemini -ErrorAction SilentlyContinue) }
    "antigravity" { (Test-Path "$H\.gemini\antigravity") -or (Test-Path "$H\.gemini\config") }
    "devin"       { (Test-Path "$env:APPDATA\devin") -or [bool](Get-Command devin -ErrorAction SilentlyContinue) }
    "windsurf"    { Test-Path "$H\.codeium\windsurf" }
    "copilot"     { Test-Path "$H\.copilot" }
    default       { $false }
  }
}

# Running from a downloaded script without the repo next to it: clone first.
if (-not (Test-Path (Join-Path $Src "SKILL.md"))) {
  if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "git is required." }
  $Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ([System.Guid]::NewGuid())
  Write-Host "Downloading $RepoUrl ..."
  git clone --depth 1 -q $RepoUrl "$Tmp\repo"
  $ScriptDir = "$Tmp\repo"; $Src = Join-Path $ScriptDir "skills\$SkillName"
  if ($Link) { Write-Host "Note: -Link needs a permanent clone; copying instead."; $Link = $false }
}

if ($List) {
  "{0,-12} {1,-9} {2}" -f "AGENT","DETECTED","GLOBAL FOLDER"
  foreach ($a in $AllAgents) { "{0,-12} {1,-9} {2}" -f $a, $(if (Test-Detected $a) {"yes"} else {"no"}), (Get-GlobalDir $a) }
  exit 0
}

if ($Zip) {
  $Dist = Join-Path $ScriptDir "dist"; New-Item -ItemType Directory -Force -Path $Dist | Out-Null
  $Out = Join-Path $Dist "$SkillName.zip"
  if (Test-Path $Out) { Remove-Item $Out }
  Compress-Archive -Path $Src -DestinationPath $Out
  Write-Host "Created $Out"
  Write-Host "Upload it in Claude Desktop or claude.ai: Customize > Skills > Upload skill (needs 'Code execution and file creation' enabled)."
  if ($Agent.Count -eq 0) { exit 0 }
}

$Agent = @($Agent | ForEach-Object { $_ -split "," } | Where-Object { $_ })
if ($Agent.Count -eq 0) {
  $Agent = @($AllAgents | Where-Object { Test-Detected $_ })
  if ($Agent.Count -eq 0) { throw "No agents detected. Use -Agent (for example: -Agent claude-code,codex) or -Agent all." }
  Write-Host "Detected agents: $($Agent -join ', ')"
} elseif ($Agent -contains "all") { $Agent = $AllAgents }

$Done = @{}
foreach ($a in $Agent) {
  $dir = if ($Project) { Get-ProjectDir $a $Project } else { Get-GlobalDir $a }
  $target = Join-Path $dir $SkillName
  if ($Done.ContainsKey($dir)) { Write-Host "  ${a}: shares $dir (already done)"; continue }
  $Done[$dir] = $true
  if ($Uninstall) {
    if (Test-Path $target) { Remove-Item -Recurse -Force $target; Write-Host "  ${a}: removed $target" } else { Write-Host "  ${a}: not installed" }
    continue
  }
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  if (Test-Path $target) { Remove-Item -Recurse -Force $target }
  if ($Link) {
    New-Item -ItemType Junction -Path $target -Target $Src | Out-Null; $mode = "linked"
  } else {
    Copy-Item -Recurse $Src $target; $mode = "copied"
  }
  Write-Host "  ${a}: $mode to $target"
}
if (-not $Uninstall) { Write-Host "Done. Restart your agents so they pick up the skill, then ask for the `"$SkillName`" skill (or type /$SkillName where slash commands are supported)." }
