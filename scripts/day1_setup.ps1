param(
    [string]$MainBranch = "main",
    [string]$DevBranch = "dev"
)

$ErrorActionPreference = "Stop"

Write-Host "==> Checking Git..."
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    $candidateGit = @(
        "C:\Program Files\Git\cmd\git.exe",
        "C:\Program Files\Git\bin\git.exe",
        "C:\Program Files (x86)\Git\cmd\git.exe"
    ) | Where-Object { Test-Path $_ } | Select-Object -First 1

    if ($candidateGit) {
        Set-Alias -Name git -Value $candidateGit -Scope Script
        Write-Host "Git found at: $candidateGit"
    }
    else {
        throw "Git is not available in PATH. Please install Git first."
    }
}

Write-Host "==> Initializing repository (if needed)..."
if (-not (Test-Path ".git")) {
    git init | Out-Host
}

Write-Host "==> Checking Git LFS..."
git lfs version | Out-Host
git lfs install | Out-Host

Write-Host "==> Enforcing LFS tracking..."
git lfs track "*.uasset" "*.umap" "*.fbx" "*.blend" "*.wav" "*.png" "*.tga" "*.psd" | Out-Host

Write-Host "==> Ensuring local branches..."
try {
    git symbolic-ref HEAD ("refs/heads/{0}" -f $MainBranch) | Out-Null
    Write-Host "Current HEAD branch set to '$MainBranch'."
    Write-Host "No commits yet? Create '$DevBranch' after first baseline commit."
}
catch {
    Write-Host "Branch setup skipped: $($_.Exception.Message)"
}

Write-Host "==> Setup completed."
Write-Host "Next:"
Write-Host "1) Open Chrysalis.uproject with UE 5.4"
Write-Host "2) Create startup map: /Game/CHRYSALIS/Levels/LVL_GB_Startup"
Write-Host "3) Commit baseline files"
Write-Host "4) Create dev branch: git branch $DevBranch"
