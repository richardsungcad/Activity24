# INSTALLATION & CONFIGURATION GUIDE

## Complete Step-by-Step Setup

### Phase 1: Environment Setup

#### 1.1 Install Node.js and npm

1. Download latest LTS version from https://nodejs.org/
2. Run installer
3. Verify installation:
   ```bash
   node --version     # Should show v14.0.0 or higher
   npm --version      # Should show v6.0.0 or higher
   ```

#### 1.2 Install Java Development Kit (JDK)

1. Download JDK 11 or higher:
   - From Oracle: https://www.oracle.com/java/technologies/downloads/
   - Or OpenJDK: https://adoptopenjdk.net/

2. Install JDK

3. Set JAVA_HOME environment variable:

**Windows:**
```bash
# Open Command Prompt as Administrator
setx JAVA_HOME "C:\Program Files\Java\jdk-11.0.x"  # Replace x with your version
# Close and reopen Command Prompt
```

**macOS/Linux:**
```bash
# Add to ~/.bash_profile or ~/.zshrc
export JAVA_HOME=$(/usr/libexec/java_home)
```

#### 1.3 Install Android SDK

**Option A: Android Studio (Recommended)**
1. Download Android Studio: https://developer.android.com/studio
2. Run installer
3. Open Android Studio and run SDK Manager:
   - Settings > SDK Manager
   - Install Android SDK Platforms (API 30+)
   - Install Android SDK Build-Tools
   - Install Android Emulator (optional)

**Option B: Command-line Tools Only**
1. Download: https://developer.android.com/studio#downloads
2. Extract to desired location
3. Create directories:
   ```bash
   mkdir ~/Android/Sdk/platforms
   mkdir ~/Android/Sdk/build-tools
   mkdir ~/Android/Sdk/platform-tools
   ```

**Set ANDROID_HOME:**

Windows:
```bash
setx ANDROID_HOME "C:\Users\YourName\AppData\Local\Android\Sdk"
setx ANDROID_SDK_ROOT %ANDROID_HOME%
# Close and reopen Command Prompt
```

macOS/Linux:
```bash
# Add to ~/.bash_profile or ~/.zshrc
export ANDROID_HOME=~/Android/Sdk
export ANDROID_SDK_ROOT=$ANDROID_HOME
```

#### 1.4 Verify Environment Setup

```bash
java -version          # Should show Java version
javac -version         # Should show javac version
echo %JAVA_HOME%       # Windows - should show Java path
echo $JAVA_HOME        # macOS/Linux - should show Java path

# For Android
echo %ANDROID_HOME%    # Windows - should show Android SDK path
echo $ANDROID_HOME     # macOS/Linux - should show Android SDK path
```

---

### Phase 2: Project Setup

#### 2.1 Clone/Download Project

Navigate to your project directory:
```bash
cd c:\MAMP\htdocs\Activity24  # Windows
cd /path/to/Activity24        # macOS/Linux
```

#### 2.2 Install Dependencies

```bash
npm install
```

This installs:
- cordova-android
- cordova CLI plugins
- All project dependencies

#### 2.3 Add Android Platform

```bash
cordova platform add android
```

This creates the `platforms/android/` directory with Android project structure.

#### 2.4 Verify Setup

```bash
npm list
cordova platforms      # Should show: android
cordova plugins list   # Should show installed plugins
```

---

### Phase 3: Generate Icons

#### 3.1 Option A: Using Default Icons (Quick)

```bash
node create-icons.js
```

This creates placeholder "A24" icons automatically.

#### 3.2 Option B: Using Your Profile Picture

**Step 1: Prepare Image**
- Save as `profile.png` in project root
- Minimum size: 192x192 pixels
- Format: PNG, JPG, or BMP

**Step 2: Generate Multiple Sizes**

Using online tool (easiest):
1. Visit https://www.assetgen.com
2. Upload your image
3. Select Android
4. Download generated files
5. Extract to `res/icon/android/`

Or using ImageMagick (if installed):
```bash
convert profile.png -resize 36x36 res/icon/android/drawable-ldpi-icon.png
convert profile.png -resize 48x48 res/icon/android/drawable-mdpi-icon.png
convert profile.png -resize 72x72 res/icon/android/drawable-hdpi-icon.png
convert profile.png -resize 96x96 res/icon/android/drawable-xhdpi-icon.png
convert profile.png -resize 144x144 res/icon/android/drawable-xxhdpi-icon.png
convert profile.png -resize 192x192 res/icon/android/drawable-xxxhdpi-icon.png
```

---

### Phase 4: First Build

#### 4.1 Build Debug APK

```bash
cordova build android
```

Expected output:
```
Android Studio project created with cordova-android...
Running command: gradle
...
BUILD SUCCESSFUL
```

APK location: `platforms/android/app/build/outputs/apk/debug/app-debug.apk`

#### 4.2 Troubleshoot Build Errors

**"Could not find gradle"**
- Cordova will download Gradle automatically on first build
- Ensure internet connection is stable

**"ANDROID SDK not configured"**
- Verify ANDROID_HOME is set correctly
- Restart command prompt/terminal after setting environment variables

**"Build takes too long"**
- First build takes 5-10 minutes (downloading dependencies)
- Subsequent builds are faster

---

### Phase 5: Deploy to Device/Emulator

#### 5.1 Using Android Device

**Preparation:**
1. Connect device via USB
2. Enable Developer Mode (tap Build Number 7 times in About Phone)
3. Enable USB Debugging (Settings > Developer Options > USB Debugging)
4. Allow USB permissions when prompted on device

**Deploy:**
```bash
# List connected devices
adb devices

# Run app
cordova run android
```

#### 5.2 Using Android Emulator

**Create Virtual Device:**
1. Open Android Studio
2. Tools > AVD Manager
3. Create New Device
4. Select device size and Android version (9.0 or higher)

**Start Emulator:**
```bash
emulator -avd device_name
```

**Deploy to Emulator:**
```bash
cordova run android
```

---

### Phase 6: Build Release APK

#### 6.1 Create Keystore

One-time setup for signing:

```bash
keytool -genkey -v -keystore activity24.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias activity24

# Answer the prompts:
# What is your first and last name? [Unknown]: Your Name
# What is the name of your organizational unit? [Unknown]: Your Company
# What is the name of your organization? [Unknown]: Your org name
# What is the name of your City or Locality? [Unknown]: Your City
# What is the name of your State or Province? [Unknown]: Your State
# What is the two-letter country code for this unit? [Unknown]: US
```

#### 6.2 Build Release APK

```bash
cordova build android --release -- --keystore=activity24.keystore --storePassword=mypassword --alias=activity24 --password=mypassword
```

Replace passwords with your actual passwords used when creating keystore.

Expected output: `platforms/android/app/build/outputs/apk/release/app-release.apk`

---

### Phase 7: Install APK on Device

#### 7.1 Using USB (Recommended)

```bash
# Automatic installation
cordova run android

# Or manual
adb install platforms/android/app/build/outputs/apk/debug/app-debug.apk
```

#### 7.2 Manual Installation

1. Transfer APK file to Android device (via Bluetooth, USB, Cloud, etc.)
2. Open File Manager on device
3. Tap the APK file
4. Tap "Install"
5. Grant permissions if prompted
6. Wait for installation to complete

#### 7.3 Share APK with Others

The debug APK can be shared directly:
- `platforms/android/app/build/outputs/apk/debug/app-debug.apk`

For distribution (Google Play Store):
- Use the release APK signed with your keystore
- See Google Play Store publishing docs

---

## Troubleshooting Guide

### Common Issues and Solutions

**Issue: "cordova" command not found**
```bash
Solution: npm install -g cordova
```

**Issue: Build fails with "Unable to find gradle"**
```bash
Solution: 
1. Clear gradle cache: rm -rf ~/.gradle
2. Run build again with verbose output: cordova build android -- --verbose
```

**Issue: Device not recognized**
```bash
Solution for Windows:
1. Download Google USB Driver
2. Update device driver in Device Manager
3. Or install Android Studio which includes drivers

Solution for Mac:
1. Install Android File Transfer
2. Enable USB Debugging on device

Solution for Linux:
1. Add udev rules: sudo curl https://raw.githubusercontent.com/M0Rf30/android-udev-rules/master/51-android.rules | sudo tee /etc/udev/rules.d/51-android.rules
2. sudo systemctl restart udev
3. Reconnect device
```

**Issue: App crashes after installation**
```bash
Solution:
1. Check device logs: adb logcat
2. Clear app data: Settings > Apps > Activity24 > Storage > Clear Data
3. Uninstall and reinstall: adb uninstall com.activity24.app
4. Clean build: cordova clean android && cordova build android
```

**Issue: "No space left on device"**
```bash
Solution:
1. Clear device cache: adb shell pm trim-caches 1G
2. Clear app cache: adb shell pm clear com.activity24.app
3. Free up storage on device: Delete unused apps/files
```

**Issue: Build is extremely slow**
```bash
Solution:
1. First builds are slow (downloading dependencies)
2. Enable Gradle daemon: echo org.gradle.daemon=true >> ~/.gradle/gradle.properties
3. Increase memory: export GRADLE_OPTS='-Xmx2048m -XX:MaxPermSize=512m'
4. Use SSD for build cache
```

---

## Next Steps After Installation

1. **Run the app**: `cordova run android`
2. **Register a test account** in the app
3. **Test all features**: Login, profile, items CRUD
4. **Customize** app name, colors, and branding
5. **Build release APK** for distribution

---

## Quick Reference Commands

```bash
# Development
npm install                           # Install dependencies
cordova platform add android          # Add Android platform
cordova build android                 # Build debug APK
cordova run android                   # Build and run on device

# Production
cordova build android --release       # Build release APK
cordova clean android                 # Clean build cache

# Debugging
adb devices                           # List connected devices
adb logcat                            # View device logs
adb shell                             # Connect to device shell
cordova run android -- --verbose      # Verbose build output

# Icons
node create-icons.js                  # Generate icons
```

---

**Status**: Setup Complete ✅
**Next**: Run `cordova run android` to launch the app
