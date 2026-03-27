@echo off
REM Simple verification script for Windows cmd.exe
echo Checking backend API root...
curl -s -I http://localhost:8080/api/ || (echo Backend not reachable & exit /b 1)
echo Checking frontend index...
curl -s -I http://localhost/ || (echo Frontend not reachable & exit /b 1)
echo All checks passed.
pause