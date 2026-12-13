@echo off
rem Receives the MK3 Amiga UDP debug log. Close the window or press Ctrl+C to stop.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Receive-MK3Log.ps1" %*
pause
