@echo off
rem Run from this folder, even when started with "Run as administrator" (which starts in C:\Windows\System32)
cd /d "%~dp0"

rem start-admin.bat passes the normal user's Python packages folder, so Convert still finds pandas when elevated
if not "%~1"=="" set "PYTHONPATH=%~1"

rem Compile first. If it fails, show the errors in Notepad and stop, instead of quietly running old .class files.
set "COMPILE_LOG=%TEMP%\automation-compile-errors.txt"
javac -cp  ./dependencies/* Automation.java BotWindow.java ConfigBot.java FX400.java ZoneList.java Zone.java ./DataEntryBot.java FX2000.java Flexnet.java FX4000.java FsaePlan.java FsaeBot.java FsaePanel.java -d . > "%COMPILE_LOG%" 2>&1
if errorlevel 1 (
    start "" notepad "%COMPILE_LOG%"
    exit /b 1
)

rem javaw has no console window; everything printed still shows in the bot window's log box.
rem "start" returns at once, so this window closes and the bot keeps running until its window is closed.
start "" javaw --enable-native-access=ALL-UNNAMED -cp "./dependencies/*;." Automation
