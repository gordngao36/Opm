@echo off
chcp 65001 >nul
echo.
echo ==========================================
echo   OPM Project Memory - Uninstaller
echo ==========================================
echo.
echo   Provided by: 成都触及科技有限公司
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
    echo     请先关闭 Qoder，然后再继续卸载。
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
        echo     Qoder 仍在运行，无法继续卸载。
        echo.
        echo Please close Qoder and run uninstall.bat again.
        echo 请关闭 Qoder 后重新运行 uninstall.bat。
        echo.
        pause
        exit /b 1
    )
)

echo [OK] Qoder is not running. Proceeding...
echo.
echo This will remove OPM from Qoder.
echo.
echo Options:
echo   1. Remove OPM config only (keep project memory)
echo   2. Remove OPM config + all project memory
echo   3. Cancel
echo.
set /p choice="Select option (1/2/3): "

if "%choice%"=="1" goto remove_config
if "%choice%"=="2" goto remove_all
goto cancel

:remove_config
echo.
echo Removing OPM MCP config...
powershell -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1" -RemoveMemory:$false
goto done

:remove_all
echo.
echo Removing OPM MCP config and all project memory...
powershell -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1" -RemoveMemory:$true
goto done

:cancel
echo.
echo Cancelled. No changes made.
goto end

:done
echo.
echo ==========================================
echo   OPM has been removed from Qoder.
echo   卸载完成！
echo ==========================================
echo.
echo   请重新打开 Qoder 以完成卸载。
echo   Please reopen Qoder to complete.

:end
echo.
echo Press any key to close...
pause >nul
