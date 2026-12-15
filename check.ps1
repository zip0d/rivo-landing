$blocks = Get-ChildItem C:\Users\MURAT\rivo\blocks\*.html
$css = Get-Content C:\Users\MURAT\rivo\css\style.css -Raw -Encoding UTF8

$classes = @{}
foreach ($b in $blocks) {
  $content = Get-Content $b.FullName -Raw -Encoding UTF8
  foreach ($m in [regex]::Matches($content, 'class="([^"]+)"')) {
    foreach ($c in ($m.Groups[1].Value -split '\s+')) {
      if ($c -and -not $classes.ContainsKey($c)) { $classes[$c] = $b.Name }
    }
  }
}

$missing = @()
foreach ($c in $classes.Keys) {
  if ($css -notmatch "\.$c[\s,\.:>\[\{]") { $missing += "$c  (from $($classes[$c]))" }
}

Write-Host "Total classes used: $($classes.Count)"
if ($missing.Count -eq 0) { Write-Host "OK: all classes have styles" }
else { Write-Host "MISSING STYLES:"; $missing | Sort-Object | ForEach-Object { Write-Host "  $_" } }