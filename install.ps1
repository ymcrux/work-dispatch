# work-dispatch local installer (ASCII only for PowerShell 5.1)
# Copies the skill to %USERPROFILE%\.claude\skills\work-dispatch
# and the worker agents to %USERPROFILE%\.claude\agents.
# Existing files are backed up to %USERPROFILE%\.claude\backup-work-dispatch-<timestamp>.
# Usage: powershell -ExecutionPolicy Bypass -File install.ps1 [-AgentsOnly]
param([switch]$AgentsOnly)

$ErrorActionPreference = 'Stop'
$src    = Split-Path -Parent $MyInvocation.MyCommand.Path
$claude = Join-Path $env:USERPROFILE '.claude'
$skill  = Join-Path $claude 'skills\work-dispatch'
$agents = Join-Path $claude 'agents'
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$bak    = Join-Path $claude ("backup-work-dispatch-" + $stamp)

New-Item -ItemType Directory -Force $agents | Out-Null
if (-not $AgentsOnly) { New-Item -ItemType Directory -Force $skill | Out-Null }

function Backup-IfExists($path) {
    if (Test-Path $path) {
        New-Item -ItemType Directory -Force $bak | Out-Null
        Copy-Item $path $bak -Force
    }
}

if (-not $AgentsOnly) {
    foreach ($f in @('SKILL.md', 'env-notes.md')) {
        $dst = Join-Path $skill $f
        Backup-IfExists $dst
        Copy-Item (Join-Path $src $f) $dst -Force
        Write-Output ("skill  : " + $dst)
    }
}

Get-ChildItem (Join-Path $src 'agents') -Filter '*-worker.md' | ForEach-Object {
    $dst = Join-Path $agents $_.Name
    Backup-IfExists $dst
    Copy-Item $_.FullName $dst -Force
    Write-Output ("agent  : " + $dst)
}

if (Test-Path $bak) { Write-Output ("backup : " + $bak) }
Write-Output "Done. Start a NEW Claude Code session to load the changes."
