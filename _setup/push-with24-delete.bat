@echo off
setlocal
cd /d "%~dp0.."
set "LOG=%~dp0push-with24.log"
echo [%date% %time%] start > "%LOG%"
git config user.name "With24"
git config user.email "postshare.co.kr@gmail.com"
git config core.autocrlf false
git add docs\with24-delete.html _setup\push-with24-delete.bat >> "%LOG%" 2>&1
git commit -m "add with24 data deletion page" >> "%LOG%" 2>&1
git pull --rebase --autostash origin main >> "%LOG%" 2>&1
git push origin main >> "%LOG%" 2>&1
echo PUSH_EXIT=%errorlevel% >> "%LOG%"
echo [%date% %time%] DONE >> "%LOG%"
exit
