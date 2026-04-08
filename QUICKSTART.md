# QUICK START GUIDE - Activity24 Mobile App

## 🚀 Getting Started in 5 Minutes

### Step 1: Initial Setup (First Time Only)

#### Windows Users:
```bash
cd c:\MAMP\htdocs\Activity24
setup.bat
```

#### macOS/Linux Users:
```bash
cd /path/to/Activity24
npm install
cordova platform add android
```

### Step 2: Create Application Icons

#### Option A: Using Default Icons (Fast)
```bash
node create-icons.js
```

#### Option B: Using Your Profile Picture
1. Save your image as `profile.png` in the project root
2. Use online tool: https://www.assetgen.com
3. Or use ImageMagick if installed

### Step 3: Build APK

**For Testing:**
```bash
cordova build android
```
APK location: `platforms/android/app/build/outputs/apk/debug/app-debug.apk`

**For Production:**
```bash
build-apk.bat
```

### Step 4: Install on Device

```bash
cordova run android
```

Or manually:
1. Transfer APK file to Android device
2. Enable "Install from Unknown Sources" in settings
3. Open file manager and tap the APK file
4. Click "Install"

---

## 📱 App Features

### Registration Screen
- Username, password, full name
- Phone number and address (optional)
- Profile picture upload
- Validation for password matching

### Login Screen
- Username and password
- Session management
- Remember me functionality

### Dashboard
- Quick access to profile and items
- Add new item button
- Professional UI with animations

### User Profile
- Edit user information
- Change profile picture
- Update phone and address
- Save all changes

### Items Management
- View all items in grid layout
- Add new item with image and description
- Edit existing items
- Delete items
- View detailed item information
- Filter by status (active/inactive/completed)

---

## 🛠️ Troubleshooting

### Build Errors

**Error: JAVA_HOME not set**
```bash
# Windows
set JAVA_HOME=C:\Program Files\Java\jdk-11
set PATH=%JAVA_HOME%\bin;%PATH%

# macOS/Linux
export JAVA_HOME=$(/usr/libexec/java_home)
```

**Error: ANDROID_HOME not set**
```bash
# Windows
set ANDROID_HOME=C:\Users\YourName\AppData\Local\Android\Sdk

# macOS/Linux
export ANDROID_HOME=~/Android/Sdk
```

**cordova not found**
```bash
npm install -g cordova
```

### Device Issues

**Device not recognized**
```bash
# List devices
adb devices

# Install USB drivers if needed
# Download from: https://developer.android.com/studio
```

**App crashes on startup**
1. Check browser console: `cordova run android -- --verbose`
2. Clear data: Settings > Apps > Activity24 > Storage > Clear Data
3. Clean build: `cordova clean android && cordova build android`

---

## 📋 Environment Setup Checklist

- [ ] Node.js installed (`node --version` shows v12+)
- [ ] npm installed (`npm --version` shows v6+)
- [ ] Java JDK 8+ installed
- [ ] Android SDK installed
- [ ] JAVA_HOME environment variable set
- [ ] ANDROID_HOME environment variable set
- [ ] ANDROID_SDK_ROOT environment variable set
- [ ] USB Debugging enabled on test device (if using device)
- [ ] `npm install` completed
- [ ] `cordova platform add android` completed

---

## 💾 Database Operations

The app uses IndexedDB for local storage. All data is stored on the device.

### Demo Accounts (for testing)

After first launch:
1. Click "Register here"
2. Create a test account
3. Use it to login

### View Stored Data (Developer Mode)

1. Open Chrome DevTools (F12)
2. Go to: Application > IndexedDB > Activity24DB
3. Browse tables: "users" and "items"

---

## 🔒 Security Features

- Password hashing before storage
- Session management with localStorage
- Input validation and HTML escaping
- No sensitive data sent to external servers
- Local IndexedDB storage

---

## 📦 File Size

- Debug APK: ~15-20 MB
- Release APK: ~8-12 MB

---

## 📞 Common Commands

```bash
# Install dependencies
npm install

# Add Android platform
cordova platform add android

# Build debug APK
cordova build android

# Build release APK
cordova build android --release

# Run on device/emulator
cordova run android

# Run with verbose output (for debugging)
cordova run android -- --verbose

# Clean build (clear cache)
cordova clean android

# View available platforms
cordova platforms

# List installed plugins
cordova plugins list

# Remove platform
cordova platform remove android
```

---

## 🎨 Customization

### Change App Name
Edit `config.xml`:
```xml
<name>Your App Name</name>
```

### Change App ID
Edit `config.xml`:
```xml
<widget id="com.yourcompany.yourapp">
```

### Change Colors
Edit `www/css/style.css`:
```css
:root {
    --primary-color: #007AFF;      /* Blue */
    --secondary-color: #5AC8FA;    /* Light Blue */
    --danger-color: #FF3B30;       /* Red */
}
```

### Add Permissions
Edit `config.xml`:
```xml
<permission name="android.permission.YOUR_PERMISSION" />
```

---

## 📚 Resources

- Cordova Docs: https://cordova.apache.org/docs/en/latest/
- Android Developer: https://developer.android.com/
- IndexedDB Guide: https://developer.mozilla.org/en-US/docs/Web/API/IndexedDB_API

---

## ⚡ Performance Tips

1. Images are compressed as Base64
2. Local IndexedDB is cached
3. Minimal network requests
4. Fast UI with CSS animations

---

**Need Help?** See README.md for detailed documentation.
