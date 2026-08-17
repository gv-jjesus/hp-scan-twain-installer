$url = "https://github.com/gv-jjesus/hp-scan-twain-installer/releases/download/v1.0.0/HP.Scan.Twain.v1.0.683.msi"
$destino = "$env:TEMP\HP_Scan_Twain_v1_0_683.msi"

Write-Host "Baixando HP Scan TWAIN..."
Invoke-WebRequest -Uri $url -OutFile $destino -UseBasicParsing

Write-Host "Instalando silenciosamente..."
Start-Process msiexec.exe -ArgumentList "/i `"$destino`" /qn /norestart" -Wait

Write-Host "Instalação concluída."
Remove-Item $destino -Force
