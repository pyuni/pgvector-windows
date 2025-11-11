@echo off
setlocal
set "PG_VERSION=%~1"
if "%PG_VERSION%"=="" set "PG_VERSION=18"
set "PGSRV=postgresql-x64-%PG_VERSION%"
net stop "%PGSRV%" >nul
net start "%PGSRV%" >nul
echo [OK] PostgreSQL restarted.
endlocal
