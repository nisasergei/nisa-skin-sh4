@echo off
cd /d "%~dp0"
set DATA=..\data
if not exist "%DATA%\henry01.bin" (
  echo ERROR: folder "data" not found.
  echo Put the NisaSkin folder INSIDE the Silent Hill 4 folder, next to "data".
  pause
  exit /b 1
)
if not exist "backup" mkdir backup
if not exist "backup\henry01.bin" copy /y "%DATA%\henry01.bin" "backup\" >nul
if not exist "backup\henhk.bin" copy /y "%DATA%\henhk.bin" "backup\" >nul
copy /y "files\henry01.bin" "%DATA%\" >nul
copy /y "files\henhk.bin" "%DATA%\" >nul
echo.
echo Nisa skin INSTALLED. Original files saved to NisaSkin\backup
echo.
pause
