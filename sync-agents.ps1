param(
    [string]$TargetDir = (Get-Location).Path
)

$ErrorActionPreference = "Stop"

$sourceRoot = (Resolve-Path $PSScriptRoot).Path
$targetRoot = (Resolve-Path $TargetDir).Path

if ($sourceRoot -eq $targetRoot) {
    Write-Host "Target directory is the source repository; nothing to copy."
    exit 0
}

$sourceAgents = Join-Path $sourceRoot ".agents"
$targetAgents = Join-Path $targetRoot ".agents"

if (-not (Test-Path $sourceAgents)) {
    throw "Source .agents directory not found at $sourceAgents"
}

if (Test-Path $targetAgents) {
    Remove-Item -Path $targetAgents -Recurse -Force
}

Copy-Item -Path $sourceAgents -Destination $targetAgents -Recurse -Force

$gitignorePath = Join-Path $targetRoot ".gitignore"
$ignoreEntry = ".agents/"

if (Test-Path $gitignorePath) {
    $lines = Get-Content -Path $gitignorePath
    if ($lines -notcontains ".agents" -and $lines -notcontains $ignoreEntry) {
        Add-Content -Path $gitignorePath -Value "`n$ignoreEntry"
    }
} else {
    Set-Content -Path $gitignorePath -Value $ignoreEntry
}

Write-Host "Synced .agents to $targetAgents and ensured $ignoreEntry is in .gitignore."
Write-Host "Start a new chat in $targetRoot so Antigravity loads the updated skills."
