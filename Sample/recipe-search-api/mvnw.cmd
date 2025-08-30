@REM ----------------------------------------------------------------------------
@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    https://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the
@REM specific language governing permissions and limitations
@REM under the License.
@REM ----------------------------------------------------------------------------

@ECHO OFF

SETLOCAL

ECHO.
ECHO --- Maven Wrapper Diagnostics ---
ECHO Script location: %~dp0
ECHO Checking for JDK in: %~dp0jdk-17

@REM Check for a local portable JDK in the project root
IF EXIST "%~dp0jdk-17" (
  ECHO SUCCESS: Found local portable JDK directory.
  SET "JAVA_HOME=%~dp0jdk-17"
  ECHO JAVA_HOME has been set to: %JAVA_HOME%
) ELSE (
  ECHO WARNING: Did not find local portable JDK directory. Will fall back to system Java.
)
ECHO ---------------------------
ECHO.

SET "MAVEN_HOME="
SET "MAVEN_PROJECT_HOME=%~dp0"
IF "%MAVEN_PROJECT_HOME:~-1%"=="\" SET "MAVEN_PROJECT_HOME=%MAVEN_PROJECT_HOME:~0,-1%"

SET "MVNW_REPOURL=https://repo.maven.apache.org/maven2"
SET "MVNW_VERBOSE=false"

FOR %%A IN (%*) DO (
    IF "%%A"=="-v" SET "MVNW_VERBOSE=true"
    IF "%%A"=="-verbose" SET "MVNW_VERBOSE=true"
    IF /I "%%A"=="-Dmaven.repo.local=" (
        ECHO The use of "maven.repo.local" is discouraged.
        ECHO You should instead use a location specific to your account.
    )
)

SET "MVNW_HOME=%MAVEN_PROJECT_HOME%\.mvn\wrapper"
SET "MVNW_PROPERTIES_PATH=%MVNW_HOME%\maven-wrapper.properties"
SET "MVNW_JAR_PATH=%MVNW_HOME%\maven-wrapper.jar"

IF EXIST "%MVNW_PROPERTIES_PATH%" (
    FOR /F "tokens=1,2 delims==" %%A IN ('TYPE "%MVNW_PROPERTIES_PATH%"') DO (
        IF /I "%%A"=="distributionUrl" SET "MVNW_DIST_URL=%%B"
        IF /I "%%A"=="wrapperUrl" SET "MVNW_WRAPPER_URL=%%B"
    )
)

IF "%MVNW_DIST_URL%"=="" (
  ECHO.
  ECHO -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
  ECHO.
  ECHO [ERROR] The 'distributionUrl' property has not been found in %MVNW_PROPERTIES_PATH%
  ECHO.
  ECHO -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
  ECHO.
  GOTO :EOF
)

IF NOT EXIST "%MVNW_JAR_PATH%" (
    ECHO Downloading %MVNW_WRAPPER_URL%
    CALL :download_file "%MVNW_WRAPPER_URL%" "%MVNW_JAR_PATH%"
    IF NOT "%ERRORLEVEL%"=="0" (
        ECHO.
        ECHO -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
        ECHO.
        ECHO [ERROR] Could not download %MVNW_WRAPPER_URL%
        ECHO.
        ECHO -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
        ECHO.
        GOTO :EOF
    )
)

SET "MAVEN_CMD_LINE_ARGS=%*"
SET "JAVA_EXE=%JAVA_HOME%\bin\java.exe"

IF NOT DEFINED JAVA_HOME (
  SET "JAVA_EXE=java"
)

IF "%MVNW_VERBOSE%"=="true" (
    ECHO MAVEN_CMD_LINE_ARGS: %MAVEN_CMD_LINE_ARGS%
)

"%JAVA_EXE%" %MAVEN_OPTS% -jar "%MVNW_JAR_PATH%" %MAVEN_CMD_LINE_ARGS%
GOTO :EOF

:download_file
ECHO Attempting download with curl.exe...
curl.exe -fL -o "%2" "%1"
IF ERRORLEVEL 1 (
  ECHO curl.exe download failed. Falling back to PowerShell...
  powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object System.Net.WebClient).DownloadFile('%1', '%2')}"
)
EXIT /B %ERRORLEVEL%