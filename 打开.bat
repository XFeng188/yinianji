@echo off
chcp 65001 >nul
title 一年级乐园 - 打开
cd /d "%~dp0"

rem 优先用 Edge / Chrome 这类新内核浏览器打开，避免 IE 内核点不动
set "PF86=%ProgramFiles(x86)%"
set "PF=%ProgramFiles%"

set "BROWSER="
if exist "%PF86%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%PF86%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%PF%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%PF%\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "%PF%\Google\Chrome\Application\chrome.exe" set "BROWSER=%PF%\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "%PF86%\Google\Chrome\Application\chrome.exe" set "BROWSER=%PF86%\Google\Chrome\Application\chrome.exe"

if defined BROWSER (
  echo 用浏览器打开：%BROWSER%
  start "" "%BROWSER%" "%~dp0index.html"
) else (
  echo 没找到 Edge/Chrome，用系统默认方式打开……
  start "" "%~dp0index.html"
)

exit /b 0
