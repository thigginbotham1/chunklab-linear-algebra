@echo off
setlocal
rem Try to update a local Git clone; still open the offline course if it fails.
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Update_Linear_ChunkLab.ps1" >nul 2>&1
start "" "%~dp0index.html"
