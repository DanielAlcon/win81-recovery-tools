@echo off
echo === Capturando imagen limpia y optimizada desde WinPE ===
dism /Capture-Image /ImageFile:D:\install.wim /CaptureDir:C:\ /Name:"Windows8.1Custom" ^
/ExcludeDir:C:\Windows\Temp ^
/ExcludeDir:C:\Users\Public\Downloads ^
/ExcludeDir:C:\Users\Default ^
/ExcludeDir:C:\Windows\SoftwareDistribution\Download

echo === Imagen capturada en D:\install.wim ===
echo Copia esta imagen a la partición Recovery cuando vuelvas a Windows.
pause
