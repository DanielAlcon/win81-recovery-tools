@REM Luego, cuando vuelvas a Windows, usa este script para configurar WinRE:

@echo off
echo === Copiando imagen a la partición Recovery ===
xcopy D:\install.wim R:\ /H /K

echo === Configurando WinRE ===
reagentc /enable
reagentc /setosimage /path R:\ /index 1
reagentc /info

echo === Proceso completado ===
