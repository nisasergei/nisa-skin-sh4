@echo off
cd /d "%~dp0"
set DATA=..\data
if not exist "backup\henry01.bin" (
  echo ERROR: no backup found - skin was not installed with this folder.
  pause
  exit /b 1
)
copy /y "backup\henry01.bin" "%DATA%\" >nul
copy /y "backup\henhk.bin" "%DATA%\" >nul
echo.
echo Original Henry RESTORED.
echo.
pause
