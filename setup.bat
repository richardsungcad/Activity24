@echo off
REM Setup script for Activity24 Cordova App on Windows

echo.
echo ========================================
echo Activity24 - Setup Script
echo ========================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    exit /b 1
)

echo [OK] Node.js found

REM Check if Cordova is installed globally
cordova --version >nul 2>&1
if errorlevel 1 (
    echo [INFO] Installing Cordova CLI globally...
    npm install -g cordova
) else (
    echo [OK] Cordova CLI found
)

REM Check if Android SDK is available
if not defined ANDROID_HOME (
    echo [WARNING] ANDROID_HOME environment variable not set
    echo Please set ANDROID_HOME to your Android SDK directory
    echo Then set ANDROID_SDK_ROOT=%%ANDROID_HOME%%
) else (
    echo [OK] ANDROID_HOME is set: %ANDROID_HOME%
)

echo.
echo [INFO] Installing npm dependencies...
call npm install

echo.
echo [INFO] Adding Android platform...
call cordova platform add android

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Install Android SDK and set ANDROID_HOME
echo 2. Create your profile picture as 'profile.png' in the root directory
echo 3. Run: node create-icons.js (or use the icon generation tool of your choice)
echo 4. To build APK: cordova build android --release
echo 5. To run on device: cordova run android
echo.
echo For more information, see README.md
echo.
