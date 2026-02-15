@echo off
chcp 65001 >nul
title .type - File Association Utility
echo ========================================
echo   .type - File Association Utility
echo   Developer: ExEintel
echo ========================================
echo.
echo Starting program...
echo.

REM Проверка прав администратора
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [WARNING] Administrator rights required for registry changes!
    echo Requesting elevation...
    powershell -Command "Start-Process '%~f0' -Verb runAs"
    exit /b
)

REM Запуск главного скрипта
cd /d "%~dp0Data"
call serves.bat

echo.
echo Press any key to exit...
pause >nul