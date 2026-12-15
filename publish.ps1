$env:Path = [Environment]::GetEnvironmentVariable("Path","User") + ";" + [Environment]::GetEnvironmentVariable("Path","Machine")
$ErrorActionPreference = "Continue"
Set-Location C:\Users\MURAT\rivo

gh repo create zip0d/rivo-landing --public --description "Rivo - интернет-магазин одежды (учебная вёрстка по макету Figma)" 2>&1 | Out-String | Write-Host

git init -b main 2>&1 | Out-Null
git add -A
git commit -m "Rivo: статический сайт (HTML/CSS) по макету Figma" 2>&1 | Out-String | Write-Host
git branch -M main
git remote remove origin 2>$null | Out-Null
git remote add origin "https://x-access-token:$(gh auth token)@github.com/zip0d/rivo-landing.git"
git push -u origin main 2>&1 | Out-String | Write-Host