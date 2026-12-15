$env:Path = [Environment]::GetEnvironmentVariable("Path","User") + ";" + [Environment]::GetEnvironmentVariable("Path","Machine")
$ErrorActionPreference = "Continue"

Write-Host "=== PAGES STATUS ==="
gh api repos/zip0d/rivo-landing/pages --jq '{status: .status, url: .html_url, source: .source.branch + .source.path}'

Write-Host ""
Write-Host "=== BRANCHES ==="
gh api repos/zip0d/rivo-landing/branches --jq '.[].name'

Write-Host ""
Write-Host "=== LAST COMMITS ==="
Write-Host "main:"
gh api repos/zip0d/rivo-landing/commits?sha=main --jq '.[0] | .commit.message'
Write-Host "gh-pages:"
gh api repos/zip0d/rivo-landing/commits?sha=gh-pages --jq '.[0] | .commit.message'