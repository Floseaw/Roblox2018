@echo off
setlocal
cd /d "%~dp0"

if exist "source\Client_2016.sln" (
  echo [OK] Source tree already exists: "%CD%\source"
  exit /b 0
)

where git >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Git was not found. Install Git for Windows first.
  exit /b 1
)

echo Cloning upstream source. This repository is very large; download may take a while.
git clone --depth 1 https://github.com/SANS3R66/roblox-2016-source-code source
if errorlevel 1 (
  echo [ERROR] Clone failed. Check internet connection and free disk space.
  exit /b 1
)

if not exist "source\Client_2016.sln" (
  echo [ERROR] Client_2016.sln was not found after clone.
  exit /b 1
)

echo [SUCCESS] Source tree is ready.
echo Next: read BUILD_TUTORIAL.md
exit /b 0
