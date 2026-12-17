@echo off
set USE_MINTTY=0
call "C:\mozilla-build\start-shell.bat" -no-start -defterm -here -c "cd /c/tb-fork/source && ./mach bootstrap --application-choice='Firefox for Desktop'" > C:\tb-fork\bootstrap.log 2>&1
echo BOOTSTRAP_EXIT=%ERRORLEVEL% >> C:\tb-fork\bootstrap.log
