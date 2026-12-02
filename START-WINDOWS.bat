@echo off
rem Nara AI Analyst — launcher portable Windows x64.
rem Semua state Java diarahkan ke flashdisk; tidak memakai profil pengguna Windows.
setlocal EnableExtensions
set "APP_HOME=%~dp0"
cd /d "%APP_HOME%"

set "PORTABLE_ROOT=%APP_HOME%.portable"
for %%D in ("%PORTABLE_ROOT%\home" "%PORTABLE_ROOT%\tmp" "%PORTABLE_ROOT%\prefs" "%PORTABLE_ROOT%\logs" "data" "logs" "screenshots" "backup" "out" "config") do (
    if not exist "%%~D" mkdir "%%~D"
)

if not exist "config\nara.properties" (
    if exist "config\nara.properties.example" (
        copy /Y "config\nara.properties.example" "config\nara.properties" >nul
    ) else (
        >"config\nara.properties" echo groq.api.key=
        >>"config\nara.properties" echo mt5.server.port=8081
        >>"config\nara.properties" echo debug.enabled=false
    )
    echo Isi groq.api.key di config\nara.properties sebelum memakai fitur AI.
)

if not exist "out\com" (
    echo Aplikasi belum dikompilasi. Jalankan build terlebih dahulu.
    pause
    exit /b 1
)

set "JAVA_BIN=%APP_HOME%portable-runtime\windows\bin\javaw.exe"
if not exist "%JAVA_BIN%" (
    echo Runtime Java portable Windows tidak ditemukan di portable-runtime\windows.
    echo Paket belum lengkap; salin JRE 17 Windows x64 ke folder tersebut.
    pause
    exit /b 1
)

"%JAVA_BIN%" -Duser.home="%PORTABLE_ROOT%\home" -Djava.io.tmpdir="%PORTABLE_ROOT%\tmp" -Djava.util.prefs.userRoot="%PORTABLE_ROOT%\prefs" -Djava.util.prefs.systemRoot="%PORTABLE_ROOT%\prefs-system" -cp "out;lib/*" com.irul.trading.MainFrame
endlocal
