@echo off
REM Start ActivityWatch watchers (window + afk). Copies bundled config on first run.
set SCRIPT_DIR=%~dp0
set CONFIG_SOURCE=%SCRIPT_DIR%aw-client.toml
set CONFIG_DIR=%APPDATA%\activitywatch\aw-client
set CONFIG_FILE=%CONFIG_DIR%\aw-client.toml

if not exist "%CONFIG_DIR%" mkdir "%CONFIG_DIR%"
if exist "%CONFIG_SOURCE%" copy /Y "%CONFIG_SOURCE%" "%CONFIG_FILE%" >nul

cd /d "%SCRIPT_DIR%"
start "" "aw-watcher-window\aw-watcher-window.exe"
start "" "aw-watcher-afk\aw-watcher-afk.exe"
echo ActivityWatch watchers started. You can close this window.
