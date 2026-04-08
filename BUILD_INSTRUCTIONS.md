# Build.Phonegap.com Upload Guide for Activity24

## Step-by-Step Instructions

### 1. Create Your PhoneGap Build Account (FREE)
- Go to: **https://build.phonegap.com**
- Click **"Sign Up"** (top right)
- Create account with:
  - Email
  - Password
  - Accept terms
- Verify email (check your inbox)

### 2. Download Your Project Package
- **File location:** `C:\MAMP\htdocs\Activity24-upload.zip`
- This contains all your application files ready to build

### 3. Upload to PhoneGap Build
- Log in to build.phonegap.com
- Click **"New App"** button
- Select **"Upload a .zip file"**
- Choose: `Activity24-upload.zip`
- Click **"Create"**

### 4. Build for Android
- After upload, your app appears in the dashboard
- Under "Android" section, you'll see a button
- Click **"Build"** (Android icon)
- Wait for build to complete (usually 2-5 minutes)
- Status will change from **"pending"** → **"ready"**

### 5. Download Your APK
- Once ready, right-click the green checkmark under Android
- Select **"Download"**
- File will be: `Activity24.apk` (~8-12 MB)
- Save to your device or computer

### 6. Install on Your Android Phone

#### Option A: Via Android File Manager
1. Copy APK to phone (USB or cloud)
2. Open file manager on phone
3. Navigate to APK file
4. Tap to install
5. Allow "Unknown Sources" if prompted

#### Option B: Via ADB (Command Line)
```powershell
adb install C:\path\to\Activity24.apk
```

#### Option C: Via Email
1. Email APK to yourself
2. Open email on phone
3. Download and tap APK
4. Follow install prompts

### 7. Test Your App
- Tap app icon to launch
- Test accounts:
  - User: `testuser`
  - Password: `test123`
- Or create new account
- Test all features: items CRUD, image upload, profile management

### 8. Troubleshooting

**If build fails in PhoneGap:**
- Check config.xml syntax
- Ensure no spaces in App ID
- Verify www/ folder structure

**If installation fails on phone:**
- Enable "Unknown Sources" in Settings > Security
- Check Android version compatibility (minimum: Android 5.0)
- Try enabling USB debugging

**If app crashes:**
- Check browser console (connected to computer via adb)
- Log shows database initialization

---

## Your App Features (Ready to Test!)
✅ User login/registration  
✅ Profile management  
✅ Create/Edit/Delete items  
✅ Image capture & upload  
✅ Local database (IndexedDB)  
✅ Responsive mobile UI  

---

**Need help?** PhoneGap Build support: https://docs.phonegap.com/phonegap-build/
