Write-Host "Setting up portable PowerShell + Windows Terminal..." -ForegroundColor Cyan

$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

# --- PowerShell Profile ---
$SourceProfile = Join-Path $RepoRoot "profile.ps1"
$TargetProfile = $PROFILE
$TargetFolder = Split-Path $TargetProfile

if (!(Test-Path $TargetFolder)) {
    New-Item -ItemType Directory -Path $TargetFolder -Force | Out-Null
}

Copy-Item $SourceProfile $TargetProfile -Force
Write-Host "PowerShell profile installed." -ForegroundColor Green

# --- Windows Terminal Settings ---
$SourceWT = Join-Path $RepoRoot "wt/settings.json"
$WTFolder = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState"

if (!(Test-Path $WTFolder)) {
    Write-Host "Windows Terminal not installed or path missing." -ForegroundColor Yellow
} else {
    Copy-Item $SourceWT "$WTFolder/settings.json" -Force
    Write-Host "Windows Terminal settings installed." -ForegroundColor Green
}

Write-Host "Portable setup complete! Restart PowerShell + Windows Terminal." -ForegroundColor Magenta
