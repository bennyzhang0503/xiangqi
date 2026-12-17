@echo off
chcp 65001 >nul
set "DIR=%~dp0"
powershell -NoProfile -WindowStyle Hidden -Command "$html = Join-Path '%DIR%' 'index.html'; $uri = [System.Uri]::new($html).AbsoluteUri; $browsers = @(\"${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe\", \"${env:ProgramFiles}\Microsoft\Edge\Application\msedge.exe\", \"${env:ProgramFiles}\Google\Chrome\Application\chrome.exe\", \"${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe\"); $exe = $browsers | Where-Object { Test-Path $_ } | Select-Object -First 1; if ($exe) { Start-Process $exe -ArgumentList \"--app=$uri\", '--window-size=1200,880' } else { Start-Process $html }"
