@echo off
setlocal
set "PG_VERSION=%~1"
if "%PG_VERSION%"=="" set "PG_VERSION=18"
set "PGROOT=C:\Program Files\PostgreSQL\%PG_VERSION%"
del /q "%PGROOT%\lib\vector*.dll" 2>nul
del /q "%PGROOT%\share\extension\vector*" 2>nul
echo [OK] pgvector uninstalled.
endlocal
