@echo off
REM Stop the RCA backend PM2 process. Uses the same PM2_HOME / PM2_CMD rules as start-backend.bat.
setlocal EnableExtensions

if "%PM2_HOME%"=="" set "PM2_HOME=C:\ProgramData\pm2"
if exist "%ProgramFiles%\nodejs\node.exe" set "PATH=%ProgramFiles%\nodejs;%PATH%"
if "%PM2_CMD%"=="" for /f "delims=" %%P in ('where pm2.cmd 2^>nul') do if not defined PM2_CMD set "PM2_CMD=%%P"
if "%PM2_CMD%"=="" if exist "%APPDATA%\npm\pm2.cmd" set "PM2_CMD=%APPDATA%\npm\pm2.cmd"
if "%PM2_CMD%"=="" if exist "%ProgramData%\npm\pm2.cmd" set "PM2_CMD=%ProgramData%\npm\pm2.cmd"
if "%PM2_CMD%"=="" (
    echo ERROR: pm2 not found. Set PM2_CMD.
    exit /b 1
)
if "%RCA_PM2_NAME%"=="" set "RCA_PM2_NAME=rca-backend"

call "%PM2_CMD%" stop "%RCA_PM2_NAME%"
call "%PM2_CMD%" save --force
exit /b 0
