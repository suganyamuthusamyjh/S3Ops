@echo off
REM ============================================================================
REM  Start / restart the RCA FastAPI backend under PM2.
REM  Designed for Windows Task Scheduler (trigger: "At startup").
REM
REM  Usage:   start-backend.bat [dev|prod]        (default: prod)
REM
REM  Optional environment overrides (set them in the task or system env):
REM    PM2_HOME     PM2 state folder. Must be the SAME for the task and for any
REM                 console where you run "pm2 list" (default: C:\ProgramData\pm2)
REM    PM2_CMD      Full path to pm2.cmd if it is not on PATH for the task user
REM    RCA_PYTHON   Python interpreter (default: backend\.venv\Scripts\python.exe)
REM ============================================================================
setlocal EnableExtensions

set "APP_ENV=%~1"
if "%APP_ENV%"=="" set "APP_ENV=prod"
if /I not "%APP_ENV%"=="dev" if /I not "%APP_ENV%"=="prod" (
    echo Invalid environment "%APP_ENV%". Use dev or prod.
    exit /b 2
)

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..\backend") do set "BACKEND_DIR=%%~fI"
set "LOG_DIR=%SCRIPT_DIR%logs"
set "LOG_FILE=%LOG_DIR%\start-backend.log"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
if not exist "%BACKEND_DIR%\logs" mkdir "%BACKEND_DIR%\logs"

if "%PM2_HOME%"=="" set "PM2_HOME=C:\ProgramData\pm2"
if not exist "%PM2_HOME%" mkdir "%PM2_HOME%"

REM Task Scheduler accounts (e.g. SYSTEM) often lack the user's PATH.
if exist "%ProgramFiles%\nodejs\node.exe" set "PATH=%ProgramFiles%\nodejs;%PATH%"

if "%PM2_CMD%"=="" for /f "delims=" %%P in ('where pm2.cmd 2^>nul') do if not defined PM2_CMD set "PM2_CMD=%%P"
if "%PM2_CMD%"=="" if exist "%APPDATA%\npm\pm2.cmd" set "PM2_CMD=%APPDATA%\npm\pm2.cmd"
if "%PM2_CMD%"=="" if exist "%ProgramData%\npm\pm2.cmd" set "PM2_CMD=%ProgramData%\npm\pm2.cmd"

call :log "===== Starting RCA backend (APP_ENV=%APP_ENV%) ====="
call :log "BACKEND_DIR=%BACKEND_DIR%"
call :log "PM2_HOME=%PM2_HOME%"

if "%PM2_CMD%"=="" (
    call :log "ERROR: pm2 not found. Install with 'npm install -g pm2' or set PM2_CMD."
    exit /b 1
)
call :log "PM2_CMD=%PM2_CMD%"

if "%RCA_PYTHON%"=="" set "RCA_PYTHON=%BACKEND_DIR%\.venv\Scripts\python.exe"
if not exist "%RCA_PYTHON%" (
    call :log "ERROR: Python not found at %RCA_PYTHON%. Create the venv or set RCA_PYTHON."
    exit /b 1
)
call :log "RCA_PYTHON=%RCA_PYTHON%"

if not exist "%BACKEND_DIR%\.env.%APP_ENV%" if not exist "%BACKEND_DIR%\.env" (
    call :log "WARNING: neither backend\.env nor backend\.env.%APP_ENV% exists; using defaults."
)

pushd "%BACKEND_DIR%" || (
    call :log "ERROR: cannot cd to %BACKEND_DIR%"
    exit /b 1
)

call "%PM2_CMD%" startOrRestart ecosystem.config.js --env %APP_ENV% --update-env >> "%LOG_FILE%" 2>&1
set "RC=%ERRORLEVEL%"
if not "%RC%"=="0" (
    call :log "ERROR: pm2 startOrRestart failed with exit code %RC%"
    popd
    exit /b %RC%
)

call "%PM2_CMD%" save --force >> "%LOG_FILE%" 2>&1
call "%PM2_CMD%" list >> "%LOG_FILE%" 2>&1
popd

call :log "Backend started via PM2."
exit /b 0

:log
echo [%DATE% %TIME%] %~1
echo [%DATE% %TIME%] %~1>> "%LOG_FILE%"
exit /b 0
