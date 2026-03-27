@echo off
REM Make frontend/backend build more robust: use quoted paths, diagnostics, and script-dir for inject script
SETLOCAL ENABLEDELAYEDEXPANSION

:: Define paths (adjust if your frontend or backend locations differ)
SET FRONTEND_DIR=skill-11-react-api-integration
SET BACKEND_DIR=.

echo Script directory: %~dp0
echo Current working directory: %CD%

:: Compute absolute frontend path explicitly to avoid pushd issues
SET FRONTEND_ABS=%CD%\%FRONTEND_DIR%
echo Resolved frontend path: "%FRONTEND_ABS%"

:: 1) Build frontend if package.json exists - use npm --prefix to avoid cwd issues
if exist "%FRONTEND_ABS%\package.json" (
  echo Building React frontend in %FRONTEND_ABS%...
  echo Running npm install --prefix "%FRONTEND_ABS%" ...
  npm --prefix "%FRONTEND_ABS%" install || (echo npm install failed & exit /b 1)
  echo Running npm run build --prefix "%FRONTEND_ABS%" ...
  npm --prefix "%FRONTEND_ABS%" run build || (echo npm run build failed & exit /b 1)
) else (
  echo package.json not found in "%FRONTEND_ABS%" - skipping frontend build
)

:: 2) Inject runtime envs into the build (optional)
echo Injecting runtime env into frontend build...
:: Use the script dir (%~dp0) to locate inject-env.js reliably regardless of current directory
node "%~dp0inject-env.js" "%FRONTEND_ABS%\build" "API_URL" "http://localhost:8080/api" || echo inject-env failed

:: 3) Package backend
echo Packaging backend (Maven)...
pushd %BACKEND_DIR%
if exist mvnw.cmd (
  mvnw.cmd clean package -DskipTests
) else (
  mvn -B clean package -DskipTests
)
popd

echo Build completed.
ENDLOCAL
pause