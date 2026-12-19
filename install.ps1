# Install the israeli-tax-refund-filing skill for Claude Code on Windows (PowerShell).
#
# Usage: .\install.ps1 [-Project]
#   -Project    install into .\.claude\skills instead of $HOME\.claude\skills
#
# What it changes on your machine:
#   - copies israeli-tax-refund-filing\ into the skills folder; an existing copy is moved to
#     $HOME\.claude\skill-backups\ first.
param(
  [switch]$Project
)
$ErrorActionPreference = "Stop"

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$dest = if ($Project) { Join-Path (Get-Location) ".claude\skills" } else { Join-Path $HOME ".claude\skills" }
New-Item -ItemType Directory -Force -Path $dest | Out-Null

$target = Join-Path $dest "israeli-tax-refund-filing"
if (Test-Path $target) {
  $backupDir = Join-Path $HOME ".claude\skill-backups"
  New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
  $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
  $backup = Join-Path $backupDir "israeli-tax-refund-filing-$stamp"
  Move-Item -Path $target -Destination $backup
  Write-Host "existing copy moved to: $backup"
}

Copy-Item -Recurse -Force (Join-Path $here "israeli-tax-refund-filing") $target
Write-Host "installed: $target"
Write-Host "done. Restart Claude Code so the skill loads."
