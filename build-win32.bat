@echo off
setlocal
cd /d "%~dp0"
if not defined HL2SDKCSS set "HL2SDKCSS=%~dp0hl2sdk-css"
if not exist "mms\sourcehook\sourcehook.h" (
  mkdir mms 2>nul
  mklink /J "mms\sourcehook" "%~dp0sourcehook_source"
)
call "%VCVARS%" x86
if errorlevel 1 exit /b 1
if not exist build mkdir build
cl /nologo /LD /O2 /MT /W3 /EHsc /std:c++14 ^
  /DWIN32 /DNDEBUG /D_WINDOWS /D_USRDLL /D_CRT_SECURE_NO_WARNINGS ^
  /I "%~dp0hl2sdk" ^
  /I "%HL2SDKCSS%\public" ^
  /I "%HL2SDKCSS%\public\tier0" ^
  /I "%HL2SDKCSS%\public\tier1" ^
  /I "%~dp0mms" ^
  /Fo"build\\" /Fe"build\tickrate_enabler.dll" ^
  serverplugin_empty.cpp ^
  sourcehook_objects\sourcehook.obj ^
  sourcehook_objects\sourcehook_hookmangen.obj ^
  sourcehook_objects\sourcehook_impl_chookidman.obj ^
  sourcehook_objects\sourcehook_impl_chookmaninfo.obj ^
  sourcehook_objects\sourcehook_impl_cproto.obj ^
  sourcehook_objects\sourcehook_impl_cvfnptr.obj ^
  /link /LIBPATH:"%HL2SDKCSS%\lib\public\x86" tier0.lib tier1.lib
if errorlevel 1 exit /b 1
copy /y tickrate_enabler.vdf build\ >nul
exit /b %ERRORLEVEL%
