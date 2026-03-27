@echo off
REM Package Spring Boot backend using mvnw (Windows)
SETLOCAL
if exist mvnw.cmd (
  echo Using mvnw.cmd to package backend...
  mvnw.cmd clean package -DskipTests
) else (
  echo mvnw.cmd not found - falling back to mvn if available...
  mvn -B clean package -DskipTests
)
echo Backend packaged. JAR will be in target\
ENDLOCAL
pause