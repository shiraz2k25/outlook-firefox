@echo off
set USE_MINTTY=0
call "C:\mozilla-build\start-shell.bat" -no-start -defterm -here -c "cd /c/tb-fork/source && ./mach build" > C:\tb-fork\build.log 2>&1
echo BUILD_EXIT=%ERRORLEVEL% >> C:\tb-fork\build.log
