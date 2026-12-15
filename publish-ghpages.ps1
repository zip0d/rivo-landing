$env:Path = [Environment]::GetEnvironmentVariable("Path","User") + ";" + [Environment]::GetEnvironmentVariable("Path","Machine")
$ErrorActionPreference = "Continue"
Set-Location C:\Users\MURAT\rivo

git checkout -b gh-pages 2>&1 | Out-Null
git rm -r --cached . -q 2>&1 | Out-Null
Copy-Item dist\index.html index.html -Force
Copy-Item dist\css\style.css css\style.css -Force
git add -f index.html css\style.css
git commit -m "Deploy: static build for GitHub Pages" 2>&1 | Out-String | Write-Host
git push -f origin gh-pages 2>&1 | Out-String | Write-Host
git checkout main 2>&1 | Out-Null
Write-Host "DONE"