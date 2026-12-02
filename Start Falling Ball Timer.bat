@echo off
setlocal enabledelayedexpansion
set "APP=%~dp0ball_timer_dashboard.html"
set "URL=file:///!APP:\=/!"
set "URL=!URL: =%%20!"
set "B="
for %%P in (
 "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
 "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
 "%LocalAppData%\Google\Chrome\Application\chrome.exe"
 "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
 "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
) do if not defined B if exist %%P set "B=%%~P"
if not defined B (
 echo Chrome or Edge was not found. Open ball_timer_dashboard.html in Chrome or Edge.
 pause
 exit /b 1
)
start "" "!B!" --app="!URL!" --start-maximized
