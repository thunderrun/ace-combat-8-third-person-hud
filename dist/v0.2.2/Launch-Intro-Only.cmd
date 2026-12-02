@echo off
"%~dp0AC8NoIntroHUD.exe" --no-hud %*
set "result=%errorlevel%"
if not "%result%"=="0" pause
exit /b %result%
