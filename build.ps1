# build.ps1 — собирает index.html из блоков в dist/index.html
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$src  = Join-Path $root "index.html"
$dist = Join-Path $root "dist"

if (-not (Test-Path $dist)) { New-Item -ItemType Directory -Path $dist | Out-Null }
$copyCss = Join-Path $dist "css"
if (-not (Test-Path $copyCss)) { New-Item -ItemType Directory -Path $copyCss | Out-Null }
Copy-Item (Join-Path $root "css\style.css") (Join-Path $copyCss "style.css") -Force

$html = Get-Content $src -Raw -Encoding UTF8

$pattern = '<!-- include: ([^ ]+) -->'
$html = [regex]::Replace($html, $pattern, {
  param($m)
  $blockPath = Join-Path $root $m.Groups[1].Value
  return (Get-Content $blockPath -Raw -Encoding UTF8).TrimEnd()
})

$outFile = Join-Path $dist "index.html"
[System.IO.File]::WriteAllText($outFile, $html, [System.Text.UTF8Encoding]::new($false))
Write-Host "Собрано: $outFile ($([math]::Round((Get-Item $outFile).Length / 1KB, 1)) KB)"