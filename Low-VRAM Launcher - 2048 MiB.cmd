@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not exist "%~dp0Low-VRAM Launcher.cmd" (
    echo Missing "Low-VRAM Launcher.cmd" beside this launcher.
    exit /b 2
)
if not "%~2"=="" goto Usage
set "CheckArg="
if /i "%~1"=="--check" set "CheckArg=--check"
if not "%~1"=="" if not defined CheckArg goto Usage
"%~dp0Low-VRAM Launcher.cmd" --2048 %CheckArg%
exit /b %errorlevel%

:Usage
echo Usage: "%~nx0" [--check]
exit /b 2
