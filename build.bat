@echo off
setlocal
cd /d "%~dp0"

if not exist "source\Client_2016.sln" (
  echo [ERROR] Source is missing. Run setup-source.bat first.
  exit /b 1
)

if "%CONTRIB_PATH%"=="" (
  echo [WARNING] CONTRIB_PATH is not set.
  echo Set it to the full path of source\Contribs before building.
)

set "MSBUILD="
for /f "usebackq tokens=*" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -find MSBuild\**\Bin\MSBuild.exe 2^>nul`) do (
  set "MSBUILD=%%i"
  goto :found
)

:found
if "%MSBUILD%"=="" (
  where msbuild >nul 2>nul
  if errorlevel 1 (
    echo [ERROR] MSBuild not found. Install Visual Studio 2022 with C++ workload.
    exit /b 1
  )
  set "MSBUILD=msbuild"
)

echo Using: %MSBUILD%
echo Building Client_2016.sln [Release|Win32]
"%MSBUILD%" "source\Client_2016.sln" /m /p:Configuration=Release /p:Platform=Win32 /verbosity:minimal
set "RESULT=%ERRORLEVEL%"

if not "%RESULT%"=="0" (
  echo [FAILED] MSBuild exited with code %RESULT%.
  echo Check missing legacy toolsets and libraries. See BUILD_TUTORIAL.md.
  exit /b %RESULT%
)

echo [SUCCESS] MSBuild completed. Searching for RobloxPlayerBeta.exe...
where /r "source" RobloxPlayerBeta.exe
if errorlevel 1 (
  echo [WARNING] Build returned success but RobloxPlayerBeta.exe was not located.
  exit /b 2
)
echo Done.
exit /b 0
