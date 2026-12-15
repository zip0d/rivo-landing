$d = Get-Content 'C:\Users\MURAT\rivo\dist\index.html' -Raw
Write-Host ("includes left: " + ([regex]::Matches($d, '<!-- include:')).Count)
Write-Host ("sections: " + ([regex]::Matches($d, '<section')).Count)
Write-Host ("footer: " + ([regex]::Matches($d, '<footer')).Count)
Write-Host ("header: " + ([regex]::Matches($d, '<header')).Count)
Write-Host ("body close: " + ([regex]::Matches($d, '</body>')).Count)
Write-Host ("html close: " + ([regex]::Matches($d, '</html>')).Count)
Write-Host ("doctype ok: " + $d.StartsWith('<!DOCTYPE html>'))
Write-Host ("lang ru: " + ($d -match 'lang="ru"'))
Write-Host ("css link: " + ($d -match 'css/style\.css'))
$c = Get-Content 'C:\Users\MURAT\rivo\css\style.css' -Raw
Write-Host ("css braces balanced: " + (([regex]::Matches($c,'\{')).Count -eq ([regex]::Matches($c,'\}')).Count))
Write-Host ("css size KB: " + [math]::Round((Get-Item 'C:\Users\MURAT\rivo\css\style.css').Length/1KB,1))