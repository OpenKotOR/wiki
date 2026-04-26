#Requires -Version 5.1
<#
.SYNOPSIS
  Interactive TUI to push the OpenKotOR/wiki clone to:
    - origin  → https://github.com/OpenKotOR/wiki.git
    - website-wiki → https://github.com/OpenKotOR/website.wiki (mirror; may need first wiki page in the GitHub UI)
#>
param(
  [switch]$Help
)

$ErrorActionPreference = "Stop"

$WikiRemote    = "website-wiki"
$WikiRemoteUrl = "https://github.com/OpenKotOR/website.wiki.git"
$OriginHint    = "OpenKotOR/wiki"

$RepoRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot ".."))
Set-Location $RepoRoot

if (-not (Test-Path (Join-Path $RepoRoot ".git"))) {
  Write-Error "Not a git repository: $RepoRoot. Run this from a clone of OpenKotOR/wiki (repo contains scripts/ at its root)."
  exit 1
}

function Write-Title([string]$t)  { Write-Host $t -ForegroundColor Cyan }
function Write-Ok([string]$t)    { Write-Host $t -ForegroundColor Green }
function Write-Warn([string]$t)  { Write-Host $t -ForegroundColor Yellow }
function Write-Err([string]$t)   { Write-Host $t -ForegroundColor Red }
function Write-Dim([string]$t)  { Write-Host $t -ForegroundColor DarkGray }

function Get-GitBranch {
  (git rev-parse --abbrev-ref HEAD).Trim()
}

function Test-ReadYes {
  param(
    [string]$Default = "y",  # "y" or "n"
    [Parameter(Mandatory)][string]$Prompt
  )
  if ($Default -match '^[yY]') { $h = "Y/n" } else { $h = "y/N" }
  $r = Read-Host "$Prompt [$h]"
  if ([string]::IsNullOrWhiteSpace($r)) { $r = $Default }
  return $r -match '^[yY]'
}

function Show-Banner {
  Write-Host "OpenKotOR wiki - push to remotes" -ForegroundColor White
  Write-Dim "Repository: $RepoRoot"
  Write-Host ""
  Write-Title "Current branch: $(Get-GitBranch)"
  Write-Host ""
}

function Test-OriginWarning {
  try {
    $o = (git remote get-url origin 2>$null)
    if (-not $o) { Write-Err "No 'origin' remote. Add it or clone from OpenKotOR/wiki."; return }
    if ($o -notmatch "openkotor/wiki") { Write-Warn "origin may not be $OriginHint: $o" }
  } catch { }
}

function Show-FirstWikiNote {
  Write-Warn "Note: Pushing to $WikiRemote can fail with 'Repository not found' until someone"
  Write-Host "  creates the first page at: https://github.com/OpenKotOR/website/wiki" 
  Write-Host ""
}

function Show-Status {
  Write-Title "— Status —"
  Test-OriginWarning
  Write-Host "Remotes:" 
  git remote -v | ForEach-Object { Write-Host "  $_" }
  Write-Host ""
  $st = git status -sb
  if ($st -match '^\s*M' -or (git status --porcelain)) { Write-Warn "Working tree (summary):"; git status -sb }
  else { Write-Ok "Working tree clean (no uncommitted changes)." }
  Write-Host ""
  Write-Host "Latest commit:"
  git log -1 --oneline --decorate
  Write-Host ""
}

function Add-WebsiteWikiRemote {
  if (git remote get-url $WikiRemote 2>$null) {
    $u = git remote get-url $WikiRemote
    Write-Host "Remote '$WikiRemote' already: $u"
    return
  }
  Write-Host "Adding remote $WikiRemote -> $WikiRemoteUrl"
  git remote add $WikiRemote $WikiRemoteUrl
}

function Push-Origin {
  $br = Get-GitBranch
  if ($br -ne "main") {
    if (-not (Test-ReadYes -Default "n" -Prompt "Branch is '$br', not 'main'. Push to origin anyway?")) { return }
  }
  Write-Host "Will run: git push -u origin $br"
  if (-not (Test-ReadYes -Default "n" -Prompt "Confirm push to origin?")) { return }
  $prev = $ErrorActionPreference; $ErrorActionPreference = "Continue"
  try {
    git push -u origin $br
    if ($LASTEXITCODE -ne 0) { Write-Err "git push failed (exit $LASTEXITCODE)."; return }
  } finally { $ErrorActionPreference = $prev }
  Write-Ok "Pushed to origin."
}

function Push-WebsiteWiki {
  Show-FirstWikiNote
  Add-WebsiteWikiRemote
  if (-not (Test-ReadYes -Default "n" -Prompt "Mirror with --force to $WikiRemote? (overwrites that remote branch)")) { return }
  $ErrorActionPreference = "Continue"
  git push $WikiRemote "main:main" --force
  if ($LASTEXITCODE -ne 0) {
    Write-Host "Retrying: main:master" -ForegroundColor Yellow
    git push $WikiRemote "main:master" --force
  }
  if ($LASTEXITCODE -ne 0) { Write-Err "Push to website.wiki failed."; return }
  $ErrorActionPreference = "Stop"
  Write-Ok "Done. See https://github.com/OpenKotOR/website/wiki"
}

function Push-Both {
  Show-Status
  Push-Origin
  Write-Host ""
  Push-WebsiteWiki
}

function Show-HelpText {
  Write-Host @"
origin         - the OpenKotOR/wiki repository (source of truth).
website.wiki  - the GitHub Wiki for OpenKotOR/website (separate git: $WikiRemoteUrl).
                Mirroring uses --force so the wiki matches this repo's main branch.
"@
  Show-FirstWikiNote
  Write-Host "See: scripts\Mirror-Website-Wiki.ps1 and WIKI-LAYOUT.md"
  Write-Host ""
}

if ($Help) { Show-HelpText; exit 0 }

# --- main menu loop ---
do {
  Clear-Host
  Show-Banner
  Write-Dim "------------------------------"
  Write-Host "  1) Show status (branch, remotes, uncommitted, latest commit)"
  Write-Host "  2) Push current branch to  origin  (github.com/OpenKotOR/ wiki )"
  Write-Host "  3) Add website-wiki remote (if missing)"
  Write-Host "  4) Push  main  to  website.wiki  (mirror, uses --force)"
  Write-Host "  5) Push  origin  then  website.wiki  (options 2 and 4 in one flow)"
  Write-Host "  6) Show help (first-wiki, URLs)"
  Write-Host "  0) Exit"
  Write-Dim "------------------------------"
  $choice = Read-Host "Choice [0-6]"

  switch ($choice) {
    "1" { Show-Status }
    "2" { Push-Origin }
    "3" { Add-WebsiteWikiRemote }
    "4" { Push-WebsiteWiki }
    "5" { Push-Both }
    "6" { Show-HelpText }
    "0" { Write-Ok "Bye."; exit 0 }
    default { Write-Warn "Invalid choice." }
  }

  if ($choice -ne "0") {
    Read-Host "Press Enter to return to the menu" | Out-Null
  }
} while ($true)
