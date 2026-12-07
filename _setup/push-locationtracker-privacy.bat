@echo off
setlocal
cd /d "%~dp0.."
set "LOG=%~dp0push-locationtracker.log"
echo [%date% %time%] start > "%LOG%"
git config user.name "SIMPLEapp"
git config user.email "postshare.co.kr@gmail.com"
git config core.autocrlf false
git add docs\locationtracker-privacy.html _setup\push-locationtracker-privacy.bat >> "%LOG%" 2>&1
git commit -m "location tracker privacy policy" >> "%LOG%" 2>&1
git pull --rebase --autostash origin main >> "%LOG%" 2>&1
git push origin main >> "%LOG%" 2>&1
echo PUSH_EXIT=%errorlevel% >> "%LOG%"
echo [%date% %time%] DONE >> "%LOG%"
exit
