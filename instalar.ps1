Write-Host "Descargando e instalando Stream Tube..." -ForegroundColor Cyan

$u = "https://api" + ".github" + ".com/repos/Avaneesh-Inamdar/Stream-Tube-Desktop/releases/latest"
$exe = (Invoke-RestMethod -Uri $u).assets | Where-Object { $_.name -like "*setup.exe" } | Select-Object -First 1
Invoke-WebRequest -Uri $exe.browser_download_url -OutFile "$env:TEMP\StreamTube-setup.exe"
Start-Process -FilePath "$env:TEMP\StreamTube-setup.exe" -ArgumentList "/VERYSILENT" -Wait

Write-Host "Instalacion finalizada." -ForegroundColor Green
