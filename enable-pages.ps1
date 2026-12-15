$env:Path = [Environment]::GetEnvironmentVariable("Path","User") + ";" + [Environment]::GetEnvironmentVariable("Path","Machine")
$ErrorActionPreference = "Continue"
Set-Location C:\Users\MURAT\rivo

# Check current Pages status
$pages = gh api repos/zip0d/rivo-landing/pages 2>&1 | Out-String
Write-Host "PAGES STATUS: $pages"

# Enable Pages from gh-pages branch if not enabled
if ($pages -notmatch '"build_type"') {
  $enable = gh api -X POST repos/zip0d/rivo-landing/pages -f "source[branch]=gh-pages" -f "source[path]=/" 2>&1 | Out-String
  Write-Host "ENABLE RESULT: $enable"
}

Start-Sleep -Seconds 5
$status = gh api repos/zip0d/rivo-landing/pages 2>&1 | Out-String
Write-Host "FINAL: $status"