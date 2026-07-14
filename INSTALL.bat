@echo off
setlocal enabledelayedexpansion

set "HERE=%~dp0"
if "%HERE:~-1%"=="\" set "HERE=%HERE:~0,-1%"

echo ============================================
echo   Installing apktool
echo   Folder: %HERE%
echo ============================================
echo.

where java >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Java not found in PATH.
    echo Install JDK 17 first, then run this file again:
    echo https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.17+10/OpenJDK17U-jdk_x64_windows_hotspot_17.0.17_10.msi
    pause
    exit /b 1
)
echo [OK] Java found.

if not exist "%HERE%\apktool_3.0.2.jar" (
    echo [ERROR] apktool_3.0.2.jar not found in this folder.
    echo Make sure INSTALL.bat is in the same folder as apktool_3.0.2.jar
    pause
    exit /b 1
)
echo [OK] apktool_3.0.2.jar found.

echo @echo off> "%HERE%\apktool.bat"
echo java -jar "%%~dp0apktool_3.0.2.jar" %%*>> "%HERE%\apktool.bat"
echo [OK] Created apktool.bat

for /f "usebackq tokens=2,*" %%A in (`reg query "HKCU\Environment" /v Path 2^>nul`) do set "USERPATH=%%B"

echo !USERPATH! | find /I "%HERE%" >nul
if errorlevel 1 (
    if defined USERPATH (
        setx PATH "!USERPATH!;%HERE%" >nul
    ) else (
        setx PATH "%HERE%" >nul
    )
    echo [OK] Added folder to PATH.
) else (
    echo [OK] Folder already in PATH.
)

echo.
echo ============================================
echo   DONE!
echo ============================================
echo Close this window AND all open terminals / VS Code.
echo Then open a new terminal and type:  apktool
echo You should see apktool help text (not an error).
echo.
pause
