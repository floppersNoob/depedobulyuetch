@echo off
:: Run migrations using Laragon's PHP (so SQLite driver is loaded from correct php.ini)
set "LARAGON_PHP=D:\DPWH_SYSTEM\laragon\bin\php\php-8.3.20-Win32-vs16-x64\php.exe"
cd /d "%~dp0"
if not exist "%LARAGON_PHP%" (
    echo Laragon PHP not found at %LARAGON_PHP%
    echo Run: php artisan migrate
    pause
    exit /b 1
)
"%LARAGON_PHP%" artisan migrate %*
pause
