@echo off
setlocal EnableExtensions DisableDelayedExpansion
rem Place this launcher beside the game executable and the VIctory-NVIDIA folder.

set "RunMode=--execute"
set "Profile=default"
if not "%~1"=="" goto ReadOptions

echo 1. Default render target reserve
echo 2. 2048 MiB render target reserve
"%SystemRoot%\System32\choice.exe" /C 12 /N /T 5 /D 1 /M "Select a preset (default in 5 seconds): " 2>nul
if errorlevel 255 goto ProfileReady
if not errorlevel 1 exit /b 0
if errorlevel 2 set "Profile=2048"
goto ProfileReady

:ReadOptions
if "%~1"=="" goto ProfileReady
if /i "%~1"=="--check" (
    set "RunMode="
) else if /i "%~1"=="--default" (
    set "Profile=default"
) else if /i "%~1"=="--2048" (
    set "Profile=2048"
) else goto Usage
shift /1
goto ReadOptions

:ProfileReady
set "LogStem=low-vram-launcher"
if "%Profile%"=="2048" (
    set "VICTORY_CARD_ROOM_FOR_TARGETS_MB=2048"
    set "LogStem=low-vram-launcher-2048"
)
set "LogName=%LogStem%.log"
if not defined RunMode set "LogName=%LogStem%-check.log"

for %%I in ("%~dp0.") do set "VICTORY_GAME_DIR=%%~fI"
set "NvidiaRoot=%~dp0VIctory-NVIDIA"
set "GameExe=%~dp0game_scarlett_master.exe"
set "RuntimeExe=%NvidiaRoot%\victory-unified-hooks-render.exe"
set "VICTORY_HOME=%NvidiaRoot%"
set "VICTORY_CACHE_DIR=%NvidiaRoot%\Cache-Unified-Hooks-Render"
set "VICTORY_DATA_DIR=%NvidiaRoot%\Data"
set "VICTORY_STREAMLINE_DIR=%NvidiaRoot%\Streamline"
set "VICTORY_MENU_FILE=%NvidiaRoot%\victory-xbox30-dlss-settings.txt"
set "LaunchLog=%NvidiaRoot%\Logs\%LogName%"
set "VICTORY_LOG=info"

if not exist "%GameExe%" (
    echo Missing game executable "%GameExe%".
    goto Missing
)
if not exist "%RuntimeExe%" (
    echo Missing compatible VIctory runtime "%RuntimeExe%".
    goto Missing
)
for %%L in (sl.interposer.dll sl.common.dll sl.dlss.dll nvngx_dlss.dll) do (
    if not exist "%VICTORY_STREAMLINE_DIR%\%%L" (
        echo Missing NVIDIA Streamline file "%VICTORY_STREAMLINE_DIR%\%%L".
        goto Missing
    )
)

rem Reference runtime is a binding-safe build based on v2026.11.28.01.
if not defined VICTORY_PRELOAD_JOBS set "VICTORY_PRELOAD_JOBS=4"
if not defined VICTORY_TEXSPK_PASS_MS set "VICTORY_TEXSPK_PASS_MS=8"
if not defined VICTORY_PARTIAL_WRITTEN set "VICTORY_PARTIAL_WRITTEN=1"

set "VICTORY_THIN=0"
set "VICTORY_JOIN_PARTS=1"
set "VICTORY_RELAY=2"
set "VICTORY_RELAY_COPY=1"
set "VICTORY_WIDE_BACK=1"
set "VICTORY_CARD_REHASH_RUNS=1"
set "VICTORY_JOIN_COPIES=1"
set "VICTORY_CARD_STEPS=2"
set "VICTORY_CARD_AWAKE=1"
set "VICTORY_CARD_BUFFERS_MIN_KB=64"
set "VICTORY_INDIRECT_WINDOW=1"
set "VICTORY_INDIRECT_BATCH=2"
set "VICTORY_UPLOAD_AHEAD=1"
set "VICTORY_SHOW_AFTER=1"
set "VICTORY_MAP_THREADS=1"
set "VICTORY_WC_NO_BACK=0"
set "VICTORY_WC_NO_BACK_MIN_KB=1024"
set "VICTORY_SOFT_VIEWS=copies"
set "VICTORY_TEXTURE_POOL=1"
set "VICTORY_RIPE_BLOCKS=0"
set "VICTORY_TEXTURE_NO_WAIT=1"
set "VICTORY_TEXTURE_CATCHUP=0"
set "VICTORY_TEXTURE_STAGE_MS=16"
set "VICTORY_LEVELS_ON_DEMAND=0"
set "VICTORY_PRELUDE_UPLOADS=1"
set "VICTORY_SHOW_NEW_LATER=1"
set "VICTORY_POOL_SMALL=0"
set "VICTORY_TABLED_REREAD=1"
set "VICTORY_QUEUE_HOST_TEXTURES=0"
set "VICTORY_HEAP_SYNC_FIRST=1"
set "VICTORY_SYNC_IN_PLACE=1"
set "VICTORY_SPANS_QUICK=1"
set "VICTORY_SYNC_FINE=1"
set "VICTORY_HEAP_SYNC_AT_SUBMIT=1"
set "VICTORY_AMBIENT=0.8"
set "VICTORY_AMBIENT_AIR=1.5"
set "VICTORY_AMBIENT_SPECULAR=1"
set "VICTORY_EARLY_DEPTH=1"
set "VICTORY_LEAVE_OUT=02384a60fda6f2d0,731a39171b568298"

set "VICTORY_DLSS=1"
set "VICTORY_DLSS_MODE=performance"
set "VICTORY_FRAMEGEN="
set "VICTORY_FRAMEGEN_X="
set "VICTORY_FSR_FRAMEGEN="
set "VICTORY_FSR_PATH="
set "VICTORY_WAVE_WIDE="
set "VICTORY_TEARING=0"
set "VICTORY_BVH_BUILDER=0"
set "VICTORY_TEXTURE_ROOM_PERCENT=94"
set "VICTORY_TEXTURE_ROOM_ADD_MB="
set "VICTORY_TEXTURE_MIP_DROP=1"
set "VICTORY_TEXTURE_MIP_DROP_MIN_SIZE="
set "VICTORY_PIPELINE_WAIT_MS=24"
set "VICTORY_FRAME_INTERVAL_US=33333"
set "VICTORY_MENU_CONSOLE=series-s"
set "VICTORY_MENU_DLSS=performance"
set "VICTORY_MENU_FRAMEGEN=0"
set "VICTORY_MENU_FPS=30"
set "VICTORY_MENU_S_RES=540"
set "VICTORY_MENU_SERIES_S_APPLY=1"
set "VICTORY_MENU_PLAY=%~f0"
set "VICTORY_MENU_ARGS=--%Profile%"

set "VICTORY_SLOT_EVICT=1"
set "VICTORY_ALLOCATOR_TRIM=1"
set "VICTORY_BUDGET_PACK=1"
set "VICTORY_WINDOW_MAX=1600x900"
set "VICTORY_ASYNC_SUBMIT=1"
set "VICTORY_HELD_LEVELS=1"
set "VICTORY_MAX_PRELUDES=32"
set "VICTORY_CARD_BUFFERS_MB=1024"
set "VICTORY_CARD_WINDOWS_MB=512"
set "VICTORY_STAGING_PACK=1"
if not defined VICTORY_DESCRIPTOR_BATCH set "VICTORY_DESCRIPTOR_BATCH=1"
if not defined VICTORY_TEXTURE_SHARED_ROOM_PERCENT set "VICTORY_TEXTURE_SHARED_ROOM_PERCENT=96"
set "VICTORY_COPY_BESIDE=1"
set "VICTORY_STORE_BESIDE=1"

if not exist "%NvidiaRoot%\Logs\." mkdir "%NvidiaRoot%\Logs"
if not exist "%NvidiaRoot%\Logs\." goto LogsError
pushd "%NvidiaRoot%" || goto Missing
echo Starting Low-VRAM Launcher. Log file "%LaunchLog%"
(
    echo Render target reserve profile: %Profile%
    if defined VICTORY_CARD_ROOM_FOR_TARGETS_MB (set VICTORY_CARD_ROOM_FOR_TARGETS_MB) else echo VICTORY_CARD_ROOM_FOR_TARGETS_MB=3072 [runtime default]
    echo Load budgets VICTORY_PRELOAD_JOBS=%VICTORY_PRELOAD_JOBS% VICTORY_TEXSPK_PASS_MS=%VICTORY_TEXSPK_PASS_MS% VICTORY_PARTIAL_WRITTEN=%VICTORY_PARTIAL_WRITTEN%
    echo Low-VRAM preset VICTORY_TEXTURE_MIP_DROP=%VICTORY_TEXTURE_MIP_DROP% VICTORY_HELD_LEVELS=%VICTORY_HELD_LEVELS% VICTORY_LEVELS_ON_DEMAND=%VICTORY_LEVELS_ON_DEMAND% VICTORY_SLOT_EVICT=%VICTORY_SLOT_EVICT% VICTORY_MAX_PRELUDES=%VICTORY_MAX_PRELUDES% VICTORY_CARD_BUFFERS_MB=%VICTORY_CARD_BUFFERS_MB% VICTORY_CARD_WINDOWS_MB=%VICTORY_CARD_WINDOWS_MB% VICTORY_TEXTURE_ROOM_PERCENT=%VICTORY_TEXTURE_ROOM_PERCENT% VICTORY_STAGING_PACK=%VICTORY_STAGING_PACK% VICTORY_DESCRIPTOR_BATCH=%VICTORY_DESCRIPTOR_BATCH% VICTORY_TEXTURE_SHARED_ROOM_PERCENT=%VICTORY_TEXTURE_SHARED_ROOM_PERCENT% VICTORY_COPY_BESIDE=%VICTORY_COPY_BESIDE% VICTORY_STORE_BESIDE=%VICTORY_STORE_BESIDE% VICTORY_MENU_FPS=%VICTORY_MENU_FPS%
    "%RuntimeExe%" run "%GameExe%" --console series-s %RunMode%
) >"%LaunchLog%" 2>&1
set "LaunchResult=%ERRORLEVEL%"
popd
if "%LaunchResult%"=="0" exit /b 0
echo VIctory exited with code %LaunchResult%. See "%LaunchLog%".
if defined RunMode pause
exit /b %LaunchResult%

:Missing
if defined RunMode pause
exit /b 2

:LogsError
echo Cannot create the log directory "%NvidiaRoot%\Logs".
if defined RunMode pause
exit /b 3

:Usage
echo Usage: "%~nx0" [--default or --2048] [--check]
exit /b 2
