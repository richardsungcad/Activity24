@echo off
REM Quick Build Script for Activity24 Android APK

setlocal enabledelayedexpansion

echo.
echo ========================================
echo Activity24 - Build APK
echo ========================================
echo.

REM Check if required environment variables are set
if not defined JAVA_HOME (
    echo [ERROR] JAVA_HOME is not set!
    echo Please set JAVA_HOME to your JDK installation directory
    exit /b 1
)

if not defined ANDROID_HOME (
    echo [ERROR] ANDROID_HOME is not set!
    echo Please set ANDROID_HOME to your Android SDK directory
    exit /b 1
)

echo [OK] Java Home: %JAVA_HOME%
echo [OK] Android Home: %ANDROID_HOME%
echo.

REM Ask user what type of build they want
echo Choose build type:
echo 1) Debug APK (for testing)
echo 2) Release APK (for Google Play Store)
set /p choice="Enter your choice (1 or 2): "

if "%choice%"=="1" (
    echo.
    echo Building Debug APK...
    call cordova build android
    if errorlevel 1 (
        echo [ERROR] Build failed!
        exit /b 1
    )
    echo.
    echo [SUCCESS] Debug APK created at:
    echo   platforms\android\app\build\outputs\apk\debug\app-debug.apk
) else if "%choice%"=="2" (
    echo.
    echo Building Release APK...
    echo This requires a keystore file for signing.
    echo.
    set /p keystore="Enter keystore file path (or press Enter for 'activity24.keystore'): "
    if "!keystore!"=="" set keystore=activity24.keystore
    
    if not exist "!keystore!" (
        echo [WARNING] Keystore file not found. Creating new keystore...
        set /p alias="Enter alias name (default: activity24): "
        if "!alias!"=="" set alias=activity24
        
        echo Generating keystore with alias: !alias!
        keytool -genkey -v -keystore !keystore! -keyalg RSA -keysize 2048 -validity 10000 -alias !alias!
    )
    
    set /p storepass="Enter keystore password: "
    set /p alias="Enter key alias: "
    set /p keypass="Enter key password: "
    
    call cordova build android --release -- --keystore=!keystore! --storePassword=!storepass! --alias=!alias! --password=!keypass!
    if errorlevel 1 (
        echo [ERROR] Build failed!
        exit /b 1
    )
    echo.
    echo [SUCCESS] Release APK created at:
    echo   platforms\android\app\build\outputs\apk\release\app-release.apk
) else (
    echo [ERROR] Invalid choice!
    exit /b 1
)

echo.
echo ========================================
echo Build Complete!
echo ========================================
echo.
