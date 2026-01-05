@echo off
setlocal

call "%~dp0config.bat"

set UPROJ=%~dp0..\EnderLilies.uproject
set STAGE_DIR=%~dp0..\Saved\StagedBuilds

if not exist "%UPROJ%" (
  echo Cannot find EnderLilies.uproject at "%UPROJ%".
  exit /b 1
)

echo Building targets...
call "%~dp0build_targets.bat"
if errorlevel 1 exit /b %errorlevel%

echo Running create_mod_label...
call "%~dp0run_create_mod_label.bat"

echo Running BuildCookRun via RunUAT...
call "%UE4PATH%\\Engine\\Build\\BatchFiles\\RunUAT.bat" BuildCookRun^
 -SkipCookingEditorContent -installed -nop4 -project="%UPROJ%"^
 -stagingdirectory="%STAGE_DIR%"^
 -prereqs -nodebuginfo -manifests -targetplatform=Win64 -clientconfig=Development -utf8output -iostore^
 -cook -stage -pak -package -build -ddc=InstalledDerivedDataBackendGraph

echo Copying cooked pak to HelloWorld_Mod...
call "%~dp0copy.bat"

endlocal
