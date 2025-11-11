@echo off
setlocal enableextensions enabledelayedexpansion
set "VS_VCVARS=C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
if not exist "%VS_VCVARS%" (
  echo [ERROR] Visual Studio 2022 C++ build tools not found:
  echo        %VS_VCVARS%
  echo Install "Desktop development with C++" from Visual Studio Installer.
  exit /b 1
)
call "%VS_VCVARS%" || (echo [ERROR] Failed to init VS env & exit /b 1)
set "PG_BASE=C:\Program Files\PostgreSQL"
if not exist "%PG_BASE%" (
  echo [ERROR] %PG_BASE% not found. Is PostgreSQL installed?
  exit /b 1
)
set /a COUNT=0
for /f "delims=" %%V in ('dir /b /ad "%PG_BASE%" ^| findstr /r "^[0-9][0-9]*$"') do (
  set /a COUNT+=1
  set "PGVER[!COUNT!]=%%V"
)
if %COUNT% EQU 0 (
  echo [ERROR] No version folders found under %PG_BASE%.
  exit /b 1
)
echo.
echo Detected PostgreSQL versions under %PG_BASE%:
set "DEFAULT_INDEX="
for /l %%I in (1,1,%COUNT%) do (
  set "V=!PGVER[%%I]!"
  echo   %%I^) !V!
  if "!V!"=="18" set "DEFAULT_INDEX=%%I"
)
if not defined DEFAULT_INDEX set "DEFAULT_INDEX=1"
echo.
set /p IDX=Select index (default=%DEFAULT_INDEX%): 
if "%IDX%"=="" set "IDX=%DEFAULT_INDEX%"
for /f "delims=" %%Z in ('set PGVER[%IDX%]') do set "SEL_LINE=%%Z"
for /f "tokens=2 delims==" %%Z in ("%SEL_LINE%") do set "PG_VERSION=%%Z"
set "PGROOT=%PG_BASE%\%PG_VERSION%"
echo [INFO] Using PGROOT=%PGROOT%
if not exist "%PGROOT%\include\server\postgres.h" (
  echo [ERROR] Missing header: %PGROOT%\include\server\postgres.h
  exit /b 1
)
if not exist "%PGROOT%\lib\libpq.lib" (
  echo [ERROR] Missing lib: %PGROOT%\lib\libpq.lib
  exit /b 1
)
cd /d "%TEMP%"
if exist pgvector rmdir /s /q pgvector
git clone https://github.com/pgvector/pgvector.git
cd pgvector
nmake /f Makefile.win
if errorlevel 1 exit /b 1
nmake /f Makefile.win install
set "PGSRV=postgresql-x64-%PG_VERSION%"
sc query "%PGSRV%" >nul 2>&1
if %errorlevel%==0 (
  net stop "%PGSRV%" >nul
  net start "%PGSRV%" >nul
)
echo [DONE] Run CREATE EXTENSION vector; in pgAdmin.
endlocal
