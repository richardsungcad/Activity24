# 🚀 GETTING STARTED - Complete Commands

## One-Time Setup (15-30 minutes)

### 1️⃣ Install Required Software

#### Download & Install
- **Node.js** (includes npm): https://nodejs.org/ → Download LTS version
- **Java JDK**: https://www.oracle.com/java/technologies/downloads/ → Download latest JDK
- **Android Studio**: https://developer.android.com/studio → Required for Android SDK

#### Verify Installation
```bash
node --version          # Should show v14.0.0 or higher
npm --version           # Should show v6.0.0 or higher  
java -version           # Should show Java version
```

### 2️⃣ Set Environment Variables (Windows)

Open Command Prompt as Administrator:
```bash
# Set Java location
setx JAVA_HOME "C:\Program Files\Java\jdk-11.0.x"

# Set Android SDK location
setx ANDROID_HOME "C:\Users\YourName\AppData\Local\Android\Sdk"
setx ANDROID_SDK_ROOT %ANDROID_HOME%

# Close and reopen Command Prompt for changes to take effect
```

**Finding Your Paths:**
- Java: Usually at `C:\Program Files\Java\jdk-11.x.x`
- Android SDK: 
  - Via Android Studio: `C:\Users\YourName\AppData\Local\Android\Sdk`
  - Via Command-line tools: Where you extracted them

### 3️⃣ Project Setup

```bash
# Navigate to project
cd c:\MAMP\htdocs\Activity24

# Install all dependencies
npm install

# Add Android platform
cordova platform add android
```

**Expected time**: 5-10 minutes

---

## Building the APK (5 minutes)

### 4️⃣ Generate Icons

```bash
# Quick option - generates default "A24" icon
node create-icons.js

# Or use your profile picture (see QUICKSTART.md)
```

### 5️⃣ Build Debug APK

```bash
# Build for testing (creates unsigned APK)
cordova build android
```

**Location**: `platforms/android/app/build/outputs/apk/debug/app-debug.apk`

---

## Running on Device (2 minutes)

### 6️⃣ Connect Device & Install

```bash
# Connect Android device via USB
# Enable: Settings > Developer Options > USB Debugging

# Command to run and install on device
cordova run android

# Or manual: copy APK file to device and tap to install
```

**App is now installed!** 🎉

---

## Building Release APK for Distribution

### 7️⃣ Create Signing Key (One-time)

```bash
# Generate keystore file for signing (do this once)
keytool -genkey -v -keystore activity24.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias activity24

# Answer the prompts (business info, passwords)
# This creates "activity24.keystore" file
```

### 8️⃣ Build Release APK

**Windows - Easy Method:**
```bash
build-apk.bat
# Follow the prompts
```

**Manual Method:**
```bash
# Replace passwords with your actual passwords
cordova build android --release -- --keystore=activity24.keystore --storePassword=yourpassword --alias=activity24 --password=yourpassword
```

**Location**: `platforms/android/app/build/outputs/apk/release/app-release.apk`

---

## Complete Step-by-Step Example

### Minimal Example (Start to Finish)

```bash
# 1. Navigate to project
cd c:\MAMP\htdocs\Activity24

# 2. Setup (first time only)
npm install
cordova platform add android

# 3. Generate icons (first time or when updating)
node create-icons.js

# 4. Build
cordova build android

# 5. Install on device (make sure USB Debugging is enabled)
cordova run android
```

**Total time**: ~20-30 minutes (first time), then just 5-10 minutes for rebuilds

---

## Common Commands Reference

```bash
# Development
npm install                              # Install dependencies
cordova platform add android             # Add Android support
cordova platform remove android          # Remove Android support
cordova plugins list                     # List installed plugins

# Building
cordova build android                    # Debug build
cordova build android --release          # Release build (unsigned)
cordova clean android                    # Clean build artifacts

# Running
cordova run android                      # Build and run on device
cordova run android -- --verbose         # Build with detailed output

# Debugging
adb devices                              # List connected devices
adb logcat                               # View device logs
cordova run android -- --verbose         # Verbose build/run

# Device Management
adb shell pm list packages               # List installed packages
adb uninstall com.activity24.app         # Uninstall app
adb shell pm clear com.activity24.app    # Clear app data
```

---

## Troubleshooting Quick Fixes

### Issue: Command not found
```bash
# Make sure you're in the right directory
cd c:\MAMP\htdocs\Activity24

# Verify npm can find cordova
npm list -g cordova
```

### Issue: Build fails
```bash
# Clear and rebuild
cordova clean android
cordova build android -- --verbose

# Check logs for specific error
```

### Issue: Device not recognized
```bash
# List devices (device must be connected)
adb devices

# Check if driver is installed properly
# Windows: Device Manager to update USB driver
```

### Issue: APK won't install
```bash
# Device must allow unknown sources
# Settings > Security > Unknown Sources (Enable)

# Or different app name conflict
adb uninstall com.activity24.app
cordova run android
```

---

## Folder Structure After Build

```
Activity24/
├── platforms/android/              # Generated Android project
│   └── app/build/outputs/apk/      # APK files
│       ├── debug/
│       │   └── app-debug.apk       # ← Use this for testing
│       └── release/
│           └── app-release.apk     # ← Use this for distribution
│
├── www/                            # Your web app files
├── config.xml                      # Cordova config
└── package.json                    # Dependencies
```

---

## Testing Checklist

After installation, test these features:

- [ ] **Registration** - Create a new account
- [ ] **Login** - Test login with created account
- [ ] **Profile** - Update profile information
- [ ] **Profile Picture** - Upload and view profile picture
- [ ] **Add Item** - Create a new item with image
- [ ] **List Items** - View items in grid
- [ ] **Edit Item** - Modify existing item
- [ ] **Delete Item** - Remove an item
- [ ] **Logout** - Logout and login again
- [ ] **Persistence** - Restart app, verify data is still there

---

## Distribution Options

### For Testing
- Share `app-debug.apk` directly via:
  - Email
  - WeTransfer
  - Google Drive
  - Bluetooth

### For Google Play Store
1. Create Google Play developer account
2. Sign release APK with your keystore
3. Upload to Google Play Console
4. Configure pricing, permissions, etc.
5. Publish

### For Corporate/Enterprise
- Use release APK: `app-release.apk`
- Can be deployed via:
  - MDM (Mobile Device Management)
  - Email distribution
  - Internal app store

---

## Performance Tips

✅ **First build**: 10-15 minutes (downloading dependencies)  
✅ **Subsequent builds**: 3-5 minutes  
✅ **Incremental changes**: Edit `www/` files and rebuild  
✅ **Use Release mode** for performance testing  
✅ **Clear cache** if experiencing strange issues  

---

## File Sizes

| Type | Size |
|------|------|
| Debug APK | ~15-20 MB |
| Release APK | ~8-12 MB |
| After installation | ~30-40 MB on device |

---

## Environment Verification

Run this to verify everything is set up:

```bash
# Check all requirements
echo Checking Node.js...
node --version

echo Checking npm...
npm --version

echo Checking Java...
java -version
javac -version

echo Checking Android SDK...
echo %ANDROID_HOME%

echo Checking Cordova...
cordova --version

echo All checks complete!
```

---

## Next: Development

Once app is running:
1. Make changes to files in `www/`
2. Rebuild: `cordova build android`
3. Test: `cordova run android`
4. Repeat

Edit these files:
- `www/index.html` - Add/modify screens
- `www/js/app.js` - App logic
- `www/css/style.css` - Styling

---

## More Information

- **Setup Details** → See `SETUP.md`
- **Features** → See `README.md`
- **Quick Reference** → See `QUICKSTART.md`
- **Build Summary** → See `BUILD-SUMMARY.md`

---

## You're Ready! 🎉

You now have everything you need to:
✅ Build the Android APK  
✅ Install on real devices  
✅ Test all features  
✅ Distribute to users  

**Start with**: `npm install && cordova platform add android && npm run build`

Good luck! 🚀
