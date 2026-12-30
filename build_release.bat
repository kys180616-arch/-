@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

echo ==================================================
echo   KSafetyBriefing Release APK Build
echo ==================================================

REM 1. Detect JAVA_HOME (prefer JDK 17)
if not defined JAVA_HOME (
    if exist "C:\Users\k1806\.gemini\antigravity\brain\67b6037d-59e5-4676-aeb4-61bcf335cd8a\scratch\tools\jdk17\jdk-17.0.21.1+2\bin\java.exe" (
        set "JAVA_HOME=C:\Users\k1806\.gemini\antigravity\brain\67b6037d-59e5-4676-aeb4-61bcf335cd8a\scratch\tools\jdk17\jdk-17.0.21.1+2"
    ) else if exist "C:\Program Files\Android\Android Studio\jbr\bin\java.exe" (
        set "JAVA_HOME=C:\Program Files\Android\Android Studio\jbr"
    )
)

if not defined JAVA_HOME (
    echo [ERROR] JAVA_HOME not found. Please install JDK 17 or set JAVA_HOME.
    goto :fail
)
set "PATH=%JAVA_HOME%\bin;%PATH%"
echo [INFO] JAVA_HOME=%JAVA_HOME%

REM 2. Detect ANDROID_HOME
if not defined ANDROID_HOME (
    if exist "%LOCALAPPDATA%\Android\Sdk" (
        set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
    )
)

if not defined ANDROID_HOME (
    echo [ERROR] Android SDK not found. Please set ANDROID_HOME.
    goto :fail
)
set "ANDROID_SDK_ROOT=%ANDROID_HOME%"
echo [INFO] ANDROID_HOME=%ANDROID_HOME%

REM 3. Detect Gradle executable
set "GRADLE_CMD="
if exist "%~dp0gradlew.bat" (
    set "GRADLE_CMD=%~dp0gradlew.bat"
) else (
    where gradle >nul 2>&1
    if !errorlevel! equ 0 (
        set "GRADLE_CMD=gradle"
    ) else if exist "C:\Users\k1806\.gemini\antigravity\brain\67b6037d-59e5-4676-aeb4-61bcf335cd8a\scratch\tools\gradle-8.7\bin\gradle.bat" (
        set "GRADLE_CMD=C:\Users\k1806\.gemini\antigravity\brain\67b6037d-59e5-4676-aeb4-61bcf335cd8a\scratch\tools\gradle-8.7\bin\gradle.bat"
    )
)

if not defined GRADLE_CMD (
    echo [ERROR] Gradle not found.
    goto :fail
)
echo [INFO] GRADLE=%GRADLE_CMD%

REM 4. Create release keystore and keystore.properties if missing
if not exist "keystore.properties" (
    if not exist "release.keystore" (
        echo [INFO] Generating release.keystore...
        "%JAVA_HOME%\bin\keytool.exe" -genkeypair -v -keystore release.keystore -alias ksafety -keyalg RSA -keysize 2048 -validity 10000 -storepass ksafety2026 -keypass ksafety2026 -dname "CN=Jungbu Safety, OU=Safety, O=KSafety, L=Seoul, S=Seoul, C=KR"
        if !errorlevel! neq 0 (
            echo [ERROR] Failed to generate keystore.
            goto :fail
        )
    )
    (
        echo storeFile=release.keystore
        echo storePassword=ksafety2026
        echo keyAlias=ksafety
        echo keyPassword=ksafety2026
    ) > keystore.properties
    echo [INFO] Created keystore.properties
)

REM 5. Run Gradle assembleRelease
echo.
echo [INFO] Running assembleRelease...
call "%GRADLE_CMD%" assembleRelease
if errorlevel 1 (
    echo.
    echo [ERROR] Release build failed.
    goto :fail
)

REM 6. Copy output APK to dist folder
set "APK_SRC=app\build\outputs\apk\release\app-release.apk"
if not exist "%APK_SRC%" (
    echo [ERROR] Built APK not found: %APK_SRC%
    goto :fail
)

if not exist "dist" mkdir "dist"
copy /Y "%APK_SRC%" "dist\KSafetyBriefing-release.apk" >nul

echo.
echo ==================================================
echo   Release Build Succeeded!
echo   - Output APK: %~dp0%APK_SRC%
echo   - Dist APK  : %~dp0dist\KSafetyBriefing-release.apk
echo ==================================================
if /I not "%~1"=="--no-pause" pause
exit /b 0

:fail
echo.
echo ==================================================
echo   Build Failed.
echo ==================================================
if /I not "%~1"=="--no-pause" pause
exit /b 1
