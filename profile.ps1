# ============ Portable Paths ============
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$ThemePath = Join-Path $RepoRoot "posh_themes/custom.omp.json"

# ============ Custom Prompt ============
function prompt {
    $currentPath = (Get-Location).Path.Replace($HOME, "---")
    Write-Host "$currentPath" -ForegroundColor Green -NoNewline
    Write-Host " >>> " -ForegroundColor Gray -NoNewline
    return " "
}

# ============ Fastfetch ============
fastfetch

function c {
    Clear-Host
    fastfetch
}

# ============ Oh My Posh Loader ============
oh-my-posh init pwsh --config "$ThemePath" | Invoke-Expression
