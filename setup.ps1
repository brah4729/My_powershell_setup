# ========== SETTINGS ==========
$OMPThemeSource = "$PSScriptRoot\mytheme.omp.json"
$ProfilePath = $PROFILE
$ProfileFolder = Split-Path $ProfilePath

# ========== INSTALL MODULES ==========
Write-Host "Installing required modules..." -ForegroundColor Cyan

# Install PSReadLine
try {
    Install-Module PSReadLine -Scope CurrentUser -Force -ErrorAction Stop
    Write-Host "PSReadLine installed!"
}
catch { Write-Host "PSReadLine already installed!" }

# Install Oh My Posh
try {
    winget install JanDeDobbeleer.OhMyPosh -s winget
}
catch { Write-Host "Oh My Posh already installed!" }

# ========== COPY THEME ==========
Write-Host "Preparing theme..." -ForegroundColor Cyan
if (!(Test-Path $ProfileFolder)) {
    New-Item -ItemType Directory -Path $ProfileFolder -Force | Out-Null
}

$ThemeTarget = "$ProfileFolder\mytheme.omp.json"
Copy-Item $OMPThemeSource $ThemeTarget -Force

Write-Host "Theme copied to: $ThemeTarget" -ForegroundColor Green

# ========== UPDATE PROFILE ==========
Write-Host "Updating PowerShell profile..." -ForegroundColor Cyan

$OMPLine = "oh-my-posh init pwsh --config `"$ThemeTarget`" | Invoke-Expression"

# Create profile if missing
if (!(Test-Path $ProfilePath)) {
    New-Item -ItemType File -Path $ProfilePath -Force | Out-Null
}

# Check if already exists
$ProfileContent = Get-Content $ProfilePath -Raw
if ($ProfileContent -notmatch "oh-my-posh init pwsh") {
    Add-Content -Path $ProfilePath -Value "`n$OMPLine"
    Write-Host "Oh-My-Posh init added to profile." -ForegroundColor Green
}
else {
    Write-Host "Oh-My-Posh init already exists in profile." -ForegroundColor Yellow
}

Write-Host "`nDONE! Restart PowerShell to apply." -ForegroundColor Magenta
