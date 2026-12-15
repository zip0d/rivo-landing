$ProgressPreference = 'SilentlyContinue'
$r = Invoke-WebRequest -Uri 'https://zip0d.github.io/rivo-landing/' -UseBasicParsing
$c = $r.Content
Write-Host ('title: ' + [regex]::Match($c,'<title>([^<]+)</title>').Groups[1].Value)
Write-Host ('h1 count: ' + ([regex]::Matches($c,'<h1')).Count)
Write-Host ('img count: ' + ([regex]::Matches($c,'<img')).Count)
Write-Host ('section count: ' + ([regex]::Matches($c,'<section')).Count)
Write-Host ('button count: ' + ([regex]::Matches($c,'<button')).Count)
Write-Host ('details count: ' + ([regex]::Matches($c,'<details')).Count)
Write-Host ('header block: ' + ($c -match 'header-inner'))
Write-Host ('footer block: ' + ($c -match 'footer-inner'))
Write-Host ('review block: ' + ($c -match 'review-grid'))
Write-Host ('cat block: ' + ($c -match 'cat-grid'))