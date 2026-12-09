param([string]$Message = "Evo: update")

Set-Location $PSScriptRoot

git add -A
if ($LASTEXITCODE -ne 0) { throw "git add failed" }

git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host "Nothing new to commit."
} else {
    git commit -m $Message
    if ($LASTEXITCODE -ne 0) { throw "git commit failed" }
}

$branch = git rev-parse --abbrev-ref HEAD
git push -u origin $branch
if ($LASTEXITCODE -ne 0) { throw "git push failed" }

Write-Host ""
Write-Host "Pushed to branch: $branch"
git log --oneline -1
