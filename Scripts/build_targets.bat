@echo off
setlocal

rem Build only the targets for this project (no cooking/packaging here).
rem Requires UE4PATH to be set in config.bat.

call "%~dp0config.bat"

set "PROJDIR=%~dp0.."
for %%I in ("%PROJDIR%") do set "PROJDIR=%%~fI"
set "MOD=EnderLilies"

rem Editor target
call "%UE4PATH%\Engine\Build\BatchFiles\Build.bat" %MOD%Editor Win64 Development -project="%PROJDIR%\%MOD%.uproject" -progress -NoHotReload
if errorlevel 1 exit /b %errorlevel%

rem Game target
call "%UE4PATH%\Engine\Build\BatchFiles\Build.bat" %MOD% Win64 Development -project="%PROJDIR%\%MOD%.uproject" -progress -NoHotReload
if errorlevel 1 exit /b %errorlevel%

endlocal
