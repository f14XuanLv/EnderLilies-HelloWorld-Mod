@echo off
setlocal

set SRC=%~dp0..\Saved\StagedBuilds\WindowsNoEditor\EnderLilies\Content\Paks
set DST=%~dp0..\HelloWorld_Mod
set BASE=pakchunk1-WindowsNoEditor

if not exist "%SRC%" (
  echo Source Paks folder not found: %SRC%
  exit /b 1
)

if not exist "%DST%" (
  mkdir "%DST%"
)

for %%E in (pak ucas utoc) do (
  if exist "%SRC%\%BASE%.%%E" (
    copy /Y "%SRC%\%BASE%.%%E" "%DST%\HelloWorld_Mod_0_P.%%E" >nul
    echo Copied %BASE%.%%E to HelloWorld_Mod_0_P.%%E
  ) else (
    echo Missing file: %SRC%\%BASE%.%%E
  )
)

endlocal
