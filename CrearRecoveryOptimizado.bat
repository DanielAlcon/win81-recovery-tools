@echo off
echo === Creando carpeta para la imagen ===
mkdir C:\RecoveryImage

echo === Creando partición Recovery ===
diskpart /s "%~dp0diskpart_script.txt"

echo === Capturando imagen optimizada con DISM ===
dism /Capture-Image /ImageFile:R:\install.wim /CaptureDir:C:\ /Name:"Windows8.1Custom" ^
/ExcludeDir:C:\Windows\Temp ^
/ExcludeDir:C:\Users\Public\Downloads ^
/ExcludeDir:C:\Users\%USERNAME%\Downloads ^
/ExcludeDir:C:\Windows\SoftwareDistribution\Download

echo === Configurando WinRE ===
reagentc /enable
reagentc /setosimage /path R:\ /index 1
reagentc /info

echo === Proceso completado ===
pause
