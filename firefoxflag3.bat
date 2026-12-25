@echo off
setlocal

:: Locate Firefox executable (64-bit or 32-bit)
set "FF_EXE=C:\Program Files\Mozilla Firefox\firefox.exe"
if not exist "%FF_EXE%" set "FF_EXE=C:\Program Files (x86)\Mozilla Firefox\firefox.exe"

if not exist "%FF_EXE%" (
    echo Firefox executable not found.
    exit /b 1
)

:: Enforce browser.startup.page = 3 (Restore Previous Session) in all profiles
for /d %%P in ("%APPDATA%\Mozilla\Firefox\Profiles\*") do (
    if exist "%%~fP\prefs.js" (
        findstr /c:"browser.startup.page\", 3" "%%~fP\user.js" >nul 2>&1 || (
            echo user_pref("browser.startup.page", 3);>> "%%~fP\user.js"
        )
    )
)

:: Launch Firefox and pass through any extra flags (e.g., -safe-mode or -P "Profile")
start "" "%FF_EXE%" %*
endlocal
