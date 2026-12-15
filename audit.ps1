$blocks = Get-ChildItem 'C:\Users\MURAT\rivo\blocks' -Filter *.html
$used = New-Object System.Collections.Generic.HashSet[string]
foreach ($f in $blocks) {
  $content = Get-Content $f.FullName -Raw
  $matches2 = [regex]::Matches($content, 'class="([^"]+)"')
  foreach ($m in $matches2) {
    foreach ($c in ($m.Groups[1].Value -split '\s+')) {
      if ($c) { [void]$used.Add($c) }
    }
  }
}

$css = Get-Content 'C:\Users\MURAT\rivo\css\style.css' -Raw
$defined = New-Object System.Collections.Generic.HashSet[string]
foreach ($m in [regex]::Matches($css, '\.([a-zA-Z_][\w-]*)')) {
  [void]$defined.Add($m.Groups[1].Value)
}

$missing = $used | Where-Object { -not $defined.Contains($_) } | Sort-Object
Write-Host "USED: $($used.Count)  DEFINED: $($defined.Count)"
Write-Host "MISSING:"
$missing | ForEach-Object { Write-Host "  $_" }