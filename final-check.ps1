$ProgressPreference = 'SilentlyContinue'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$r = Invoke-WebRequest -Uri 'https://zip0d.github.io/rivo-landing/' -UseBasicParsing
$c = [System.Text.Encoding]::UTF8.GetString($r.RawContentStream.ToArray())
Write-Host ('TITLE: ' + [regex]::Match($c,'<title>([^<]+)</title>').Groups[1].Value)
Write-Host ('HAS hero: ' + ($c -match 'hero-content'))
Write-Host ('HAS marquee: ' + ($c -match 'marquee-track'))
Write-Host ('HAS catalog: ' + ($c -match 'cat-grid'))
Write-Host ('HAS feedback: ' + ($c -match 'review-grid'))
Write-Host ('HAS footer: ' + ($c -match 'footer-inner'))
Write-Host ('HAS details/FAQ: ' + ($c -match '<details'))
Write-Host ('LANG: ' + [regex]::Match($c,'lang="(\w+)"').Groups[1].Value)