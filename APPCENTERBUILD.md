# 🚀 Get Your APK Using Microsoft App Center

## Why App Center?
✅ **Free** (includes up to 240 build minutes/month)  
✅ **Remote building** (no Java/Gradle conflicts on your computer)  
✅ **Automatic** (builds trigger on code push)  
✅ **Fast** (APK ready in 5-10 minutes)  

---

## **STEP 1: Create GitHub Account (if needed) - 2 minutes**

Go to: **https://github.com**
- Click "Sign Up"
- Enter email, password, username
- Verify email
- ✅ You now have a GitHub account

---

## **STEP 2: Create Repository for Activity24 - 3 minutes**

1. Log in to **https://github.com**
2. Click **"+"** (top right) → **"New repository"**
3. Fill in:
   - **Repository name:** `Activity24`
   - **Description:** "Mobile app with authentication and CRUD"
   - **Public** (for App Center to access)
4. Click **"Create repository"**
5. You see setup instructions - **copy the HTTPS URL** (looks like `https://github.com/YOUR-USERNAME/Activity24.git`)

---

## **STEP 3: Upload Code to GitHub - 5 minutes**

### **Option A: Using VS Code (Easiest)**

1. Open **VS Code**
2. Open folder: `C:\MAMP\htdocs\Activity24`
3. Click **Source Control** (left sidebar, git icon)
4. Click **"Initialize Repository"**
5. In message box type: `Initial commit: Activity24 mobile app`
6. Click **Publish Branch**
7. Select **GitHub** → Authorize → Login
8. Choose your new Activity24 repository
9. ✅ Code uploaded!

### **Option B: Command Line**

```powershell
cd C:\MAMP\htdocs\Activity24

git config user.name "Your Name"
git config user.email "your.email@example.com"

git add .
git commit -m "Initial commit: Activity24 mobile app"

# Copy the HTTPS URL from GitHub (from STEP 2)
git remote add origin https://github.com/YOUR-USERNAME/Activity24.git
git branch -M main
git push -u origin main
```

---

## **STEP 4: Set Up Microsoft App Center - 3 minutes**

1. Go to: **https://appcenter.ms**
2. Click **"Get Started"** or **"Sign Up"**
3. **Sign in with GitHub** (easiest)
4. Authorize App Center to access your repositories
5. ✅ You're in App Center

---

## **STEP 5: Create New Build App - 2 minutes**

1. In App Center, click **"Add new"** → **"Add new app"**
2. Configuration:
   - **App name:** `Activity24`
   - **Release type:** `Debug` (for testing)
   - **OS:** `Android`
   - **Platform:** `Cordova`
3. Click **"Create"**

---

## **STEP 6: Connect GitHub Repository - 2 minutes**

1. In your new Activity24 app, click **"Build"** (left sidebar)
2. Click **"Connect repository"**
3. Select **GitHub** 
4. Find and select **"Activity24"** repository
5. Click **"Create"**

---

## **STEP 7: Set Up Android Build - 2 minutes**

1. Select **main** branch
2. Click the **branch settings icon** (gear/cog)
3. Configure:
   - **Branch:** `main`
   - **OS:** `Android`
   - **Cordova CLI version:** Leave as default (latest recommended)
   - **Build scripts:** Leave empty (uses package.json)
4. Save

---

## **STEP 8: Start the Build - 1 minute**

1. Click **"Build"** button
2. Status shows: `Queued` → `Building` → `Success`
3. Wait 5-10 minutes

---

## **STEP 9: Download APK - 30 seconds**

1. When build completes (green checkmark ✅)
2. Click the build
3. Click **"Download"** → **"Download APK"**
4. File: `app-debug.apk`

---

## **STEP 10: Install on Phone**

### **Easy Method: Email**
1. Email the APK to yourself
2. Open on phone
3. Tap → "Install"
4. Allow installation from unknown sources if prompted

### **USB Method:**
1. Connect phone with USB
2. Copy APK to phone
3. Use file manager → tap APK → Install

### **ADB Method:**
```powershell
adb install C:\path\to\app-debug.apk
```

---

## **🎉 You're Done!**

Your Activity24 app is now on your phone with:
- ✅ User authentication
- ✅ CRUD operations
- ✅ Image capture
- ✅ Offline database
- ✅ Full functionality

---

## **💡 Troubleshooting**

| Issue | Solution |
|-------|----------|
| Build fails | Check GitHub push was successful |
| APK won't install | Enable "Unknown Sources" in Settings > Security |
| App crashes | First time, may need to initialize database |

---

## **📝 Your App Source Code**

Location: **C:\MAMP\htdocs\Activity24**

All features:
- `www/index.html` — 7 screens
- `www/js/app.js` — All logic
- `www/js/auth.js` — Authentication
- `www/js/db.js` — Database
- `www/css/style.css` — Mobile UI

---

## **❓ Need Help?**

- App Center Docs: https://docs.microsoft.com/appcenter
- Cordova Docs: https://cordova.apache.org
- GitHub Help: https://docs.github.com

**Estimated total time: 25-35 minutes**
