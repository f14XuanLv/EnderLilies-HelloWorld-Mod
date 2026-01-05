@echo off
setlocal

call "%~dp0config.bat"

rem Fixed to this project folder; no auto-discovery.
set UPROJ=%~dp0..\EnderLilies.uproject

if not exist "%UPROJ%" (
  echo Cannot find EnderLilies.uproject at "%UPROJ%".
  exit /b 1
)

set UE4CMD="%UE4PATH%\\Engine\\Binaries\\Win64\\UE4Editor-Cmd.exe"
if not exist %UE4CMD% (
  echo Cannot find UE4Editor-Cmd.exe at %UE4CMD%
  exit /b 1
)

echo Running create_mod_label.py against %UPROJ%
%UE4CMD% "%UPROJ%" -run=pythonscript -script="%~dp0create_mod_label.py" -unattended -nopause -nosplash -stdout -UTF8Output

endlocal
