$ErrorActionPreference = "Continue"
for ($i = 0; $i -lt 12; $i++) {
  Start-Sleep -Seconds 10
  try {
    $resp = Invoke-WebRequest -Uri "https://zip0d.github.io/rivo-landing/" -UseBasicParsing -TimeoutSec 15
    Write-Host "STATUS: $($resp.StatusCode)"
    Write-Host "LENGTH: $($resp.Content.Length)"
    if ($resp.Content -match 'lang="ru"') { Write-Host "RU LANG: OK" }
    if ($resp.Content -match 'css/style.css') { Write-Host "CSS LINK: OK" }
    if ($resp.Content -match '<!-- include:') { Write-Host "INCLUDES LEFT: BAD" } else { Write-Host "INCLUDES LEFT: NONE" }
    $css = Invoke-WebRequest -Uri "https://zip0d.github.io/rivo-landing/css/style.css" -UseBasicParsing -TimeoutSec 15
    Write-Host "CSS STATUS: $($css.StatusCode) LENGTH: $($css.Content.Length)"
    break
  } catch {
    Write-Host "Attempt $($i+1): $($_.Exception.Message)"
  }
}