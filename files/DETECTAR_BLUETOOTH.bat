@echo off
cd /d "%~dp0"
title Detectar Bluetooth - VIT P2402
echo ============================================================
echo   DETECTANDO ADAPTADOR BLUETOOTH (VIT P2402)
echo ============================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-PnpDevice | Where-Object { $_.Class -eq 'Bluetooth' -or $_.FriendlyName -match 'Bluetooth' -or $_.InstanceId -match 'VID_0CF3|VID_0BDA|VID_8087|VID_13D3|VID_0489|VID_04CA|VID_0A5C' } | Select-Object Status,Class,FriendlyName,InstanceId | Format-List" > "%USERPROFILE%\Desktop\RESULTADO_BLUETOOTH.txt" 2>&1
powershell -NoProfile -Command "Get-Content '%USERPROFILE%\Desktop\RESULTADO_BLUETOOTH.txt'"
echo.
echo ============================================================
echo Se guardo el resultado en el Escritorio:
echo    RESULTADO_BLUETOOTH.txt
echo Envia ese archivo (o una foto de esta pantalla) para saber
echo cual es el driver exacto que necesita esta laptop.
echo ============================================================
pause
