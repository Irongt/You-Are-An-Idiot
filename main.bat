@echo off
if not DEFINED IS_MINIMIZED set IS_MINIMIZED=1 && start "" /min "%~dpnx0" %* && exit
echo YOU ARE AN IDIOT
echo Starting...
if exist UI/proyecto.exe (
goto start
) else (
color c
echo ERROR CRITICO, falta la UI
timeout /t 3
exit
)
:start
start UI/proyecto.exe
taskkill /f /im explorer.exe
shutdown -s -t 420
:loop
start UI/proyecto.exe
timeout /t 10 /nobreak
goto loop
