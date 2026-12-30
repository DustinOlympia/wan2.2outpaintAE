@echo off
setlocal
title AE Extended Downloader
cd /d "%~dp0"

set "URL=https://huggingface.co/Dustinolympia/AE-Extended/resolve/main/AE-Extended-v1.1.zip?download=true"
set "ZIP=AE-Extended-v1.1.zip"
set "OUT=AE-Extended-v1.1"

if exist "%ZIP%" goto extract

echo Downloading AE Extended, 16.9 GB. You need plenty of free disk space.
echo If it stops, run this file again and it will resume.
echo.
curl.exe -L --fail --retry 5 -C - -o "%ZIP%.part" "%URL%"
if errorlevel 1 goto failed
ren "%ZIP%.part" "%ZIP%"

:extract
echo.
echo Extracting, this takes a while...
if not exist "%OUT%" mkdir "%OUT%"
tar.exe -xf "%ZIP%" -C "%OUT%"
if errorlevel 1 goto failed

echo.
echo Done. Right-click Install.bat and choose "Run as administrator".
explorer "%OUT%"
pause
exit /b 0

:failed
echo.
echo Something went wrong. Check your internet and disk space, then run this again.
pause
exit /b 1
