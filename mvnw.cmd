@REM Maven Wrapper for Windows
@echo off
setlocal enabledelayedexpansion
set MAVEN_PROJECTBASEDIR=%~dp0
set MAVEN_WRAPPER_PROPERTIES=%MAVEN_PROJECTBASEDIR%.mvn\wrapper\maven-wrapper.properties
for /f "tokens=2 delims==" %%a in ('findstr "distributionUrl" "%MAVEN_WRAPPER_PROPERTIES%"') do set DISTRIBUTION_URL=%%a
set MAVEN_USER_HOME=%USERPROFILE%\.m2
for %%F in ("%DISTRIBUTION_URL%") do set DISTRIBUTION_BASENAME=%%~nxF
set DISTRIBUTION_ID=%DISTRIBUTION_BASENAME:.zip=%
set DISTRIBUTION_DIR=%MAVEN_USER_HOME%\wrapper\dists\%DISTRIBUTION_ID%
set MVN_EXECUTABLE=%DISTRIBUTION_DIR%\bin\mvn.cmd
if not exist "%MVN_EXECUTABLE%" (
  echo Downloading Maven %DISTRIBUTION_ID%...
  if not exist "%DISTRIBUTION_DIR%" mkdir "%DISTRIBUTION_DIR%"
  powershell -Command "Invoke-WebRequest -Uri '%DISTRIBUTION_URL%' -OutFile '%DISTRIBUTION_DIR%\%DISTRIBUTION_BASENAME%'"
  powershell -Command "Expand-Archive -Path '%DISTRIBUTION_DIR%\%DISTRIBUTION_BASENAME%' -DestinationPath '%DISTRIBUTION_DIR%'"
  echo Maven downloaded.
)
"%MVN_EXECUTABLE%" %*
