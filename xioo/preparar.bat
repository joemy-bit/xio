@echo off
cd /d "%~dp0"
powershell -NoProfile -Command "$m = @(Get-ChildItem -LiteralPath 'media' -File | Where-Object { $_.Extension -match '^\.(jpe?g|png|webp|gif|mp4|webm)$' } | Sort-Object Name | ForEach-Object { $t = 'img'; if ($_.Extension -match 'mp4|webm') { $t = 'video' }; '{t:''' + $t + ''',src:''media/' + [uri]::EscapeDataString($_.Name) + '''}' }); Set-Content -Encoding UTF8 lista.js ('window.LISTA=[' + ($m -join ',') + '];'); Write-Host ('Archivos en la lista: ' + $m.Count)"
pause
