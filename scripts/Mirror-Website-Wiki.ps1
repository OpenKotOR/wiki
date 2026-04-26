# Pushes the current `main` branch to OpenKotOR/website.wiki (the GitHub wiki for website).
# PREREQ: A maintainer has opened https://github.com/OpenKotOR/website/wiki and created at least
#         one page once (or "Create the first page" / Save). Otherwise `git push` to *.wiki* returns
#         "Repository not found" — the wiki’s git object store is not created until the first page exists.
# Usage: from a clone of OpenKotOR/wiki, run: .\scripts\Mirror-Website-Wiki.ps1

$ErrorActionPreference = "Stop"
# This repository root (e.g. OpenKotOR/wiki clone) — the folder that contains 'wiki/' docs and 'scripts/'.
Set-Location (Split-Path $PSScriptRoot)
if (-not (Test-Path ".git")) { throw "Run this script from the OpenKotOR/wiki repository (it contains scripts/ at repo root)" }

$remote = "website-wiki"
$wikiUrl = "https://github.com/OpenKotOR/website.wiki"

git remote get-url $remote 2>$null
if ($LASTEXITCODE -ne 0) {
  git remote add $remote ($wikiUrl + ".git")
}

# GitHub wikis often use `main` (new) or `master` (old). Try main first.
git push $remote "main:main" --force
if ($LASTEXITCODE -ne 0) {
  Write-Host "Trying main -> master"
  git push $remote "main:master" --force
}
Write-Host "Done. See https://github.com/OpenKotOR/website/wiki"
