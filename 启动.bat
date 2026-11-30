@echo off
chcp 65001 >nul
title 一年级乐园 - 本机服务器
cd /d "%~dp0"

echo ============================================
echo   一年级乐园 · 本机启动
echo ============================================
echo.

where py >nul 2>nul && set PY=py -3
if not defined PY (where python >nul 2>nul && set PY=python)
if not defined PY goto nopython

echo 电脑打开:   http://localhost:8080/
echo 平板/手机:  用同一 WiFi，打开下面显示的 http://192.168.x.x:8080/
echo 关闭本窗口即可停止。
echo.
start "" http://localhost:8080/
%PY% serve.py
goto end

:nopython
echo 没找到 Python，改为直接打开本地文件（功能完整，只是不能"安装到桌面"）。
start "" "%~dp0index.html"

:end
echo.
pause
