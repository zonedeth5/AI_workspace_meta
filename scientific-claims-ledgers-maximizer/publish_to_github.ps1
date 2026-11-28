# Non-destructive GitHub publisher for scientific-claims-ledgers-maximizer (Windows PowerShell)
# Usage: Extract scientific-claims-ledgers-maximizer_full_release_v2.zip, cd into scientific-claims-ledgers-maximizer, and run:
#   .\publish_to_github.ps1 -RepoName "scientific-claims-ledgers-maximizer" -Branch "research-claims"

param(
    [string]$GitHubUser = "zonedeth5",
    [string]$RepoName = "scientific-claims-ledgers-maximizer",
    [string]$Branch = "research-claims"
)

$ErrorActionPreference = "Stop"

Write-Host "1. Verifying SHA256SUMS.txt before publishing..."
Get-Content SHA256SUMS.txt | ForEach-Object {
    $parts = $_ -split '  ', 2
    if (Test-Path $parts[1]) {
        $actual = (Get-FileHash $parts[1] -Algorithm SHA256).Hash.ToLower()
        if ($actual -ne $parts[0].ToLower()) {
            throw "Checksum mismatch on $($parts[1])"
        }
    }
}
Write-Host "   All checksums verified."

Write-Host "2. Initializing local git repository (non-destructive)..."
if (-not (Test-Path ".git")) {
    git init
}
git checkout -B $Branch
git add .
git commit -m "Non-destructive publication: 7 research runs, precheckpoints, PHFRL v1-v6.1, and frozen backups"

Write-Host "3. Creating/pushing to GitHub ($GitHubUser/$RepoName on branch $Branch)..."
if (Get-Command gh -ErrorAction SilentlyContinue) {
    gh repo create "$GitHubUser/$RepoName" --public --source=. --remote=origin --push 2>$null
    if ($LASTEXITCODE -ne 0) {
        git remote set-url origin "https://github.com/$GitHubUser/$RepoName.git" 2>$null
        if ($LASTEXITCODE -ne 0) { git remote add origin "https://github.com/$GitHubUser/$RepoName.git" }
        git push -u origin $Branch
    }
} else {
    Write-Host "GitHub CLI (gh) not found. Create https://github.com/$GitHubUser/$RepoName (public) in your browser, then run:"
    Write-Host "  git remote add origin https://github.com/$GitHubUser/$RepoName.git"
    Write-Host "  git push -u origin $Branch"
}
