@echo off
title 111 Installer for Windows
echo Plaginni o'rnatish boshlandi...

for /L %%i in (8,1,15) do reg add "HKEY_CURRENT_USER\Software\Adobe\CSXS.%%i" /v PlayerDebugMode /t REG_SZ /d 1 /f >nul 2>&1

set "TARGET=%APPDATA%\Adobe\CEP\extensions\com.111.sync"
if exist "%TARGET%" rmdir /s /q "%TARGET%"
xcopy "%~dp0" "%TARGET%\" /E /I /Y >nul

echo.
echo ====================================================
echo O'rnatish muvaffaqiyatli yakunlandi!
echo Premiere Pro'ni qayta oching va quyidagiga kiring:
echo Window -> Extensions -> 111
echo ====================================================
pause
