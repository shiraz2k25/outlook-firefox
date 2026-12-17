@echo off
set USE_MINTTY=0
call "C:\mozilla-build\start-shell.bat" -no-start -defterm -here -c "cd /c/tb-fork/source && pwd && echo HOME=$HOME && which python3 && which git && which rustc && ./mach --version"
