@echo off
chcp 65001 >nul
echo.
echo ==========================================
echo   OPM Project Memory - One-Click Installer
echo ==========================================
echo.
echo   Provided by: 成都触及科技有限公司
echo   Vibe Coding 编程帮助与培训
echo   QQ: 3626492487
echo.
echo ------------------------------------------
echo.
echo Checking if Qoder is running...
echo.

REM Check if Qoder is running
tasklist /fi "imagename eq Qoder.exe" 2>nul | find /i "Qoder.exe" >nul
if %errorlevel% equ 0 (
    echo [!] Qoder is currently running.
    echo.
    echo     请先关闭 Qoder，然后再继续安装。
    echo     Please close Qoder before continuing.
    echo.
    echo     Press any key to continue after closing Qoder,
    echo     or close this window to cancel.
    echo.
    pause
    echo.
    echo Checking again...
    tasklist /fi "imagename eq Qoder.exe" 2>nul | find /i "Qoder.exe" >nul
    if %errorlevel% equ 0 (
        echo [!] Qoder is still running. Cannot continue.
        echo     Qoder 仍在运行，无法继续安装。
        echo.
        echo Please close Qoder and run install.bat again.
        echo 请关闭 Qoder 后重新运行 install.bat。
        echo.
        pause
        exit /b 1
    )
)

echo [OK] Qoder is not running. Proceeding with installation...
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0setup.ps1"

echo.
echo ==========================================
echo   Installation Complete!
echo   安装完成！
echo ==========================================
echo.
echo   请重新打开 Qoder 以启用 OPM。
echo   Please reopen Qoder to activate OPM.
echo.
echo Press any key to close...
pause >nul
