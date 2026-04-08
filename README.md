# Activity24 Cordova Mobile Application

A complete mobile application built with Apache Cordova featuring user authentication, profile management, and CRUD operations with image support using IndexedDB.

## Features

- ✅ User Registration (without email)
- ✅ User Login/Logout
- ✅ User Profile Management with Picture Upload
- ✅ CRUD Operations for Items with Image Support
- ✅ IndexedDB Local Database
- ✅ Supports Android APK Generation
- ✅ Responsive Mobile UI
- ✅ Native Mobile Feel with Animations

## Project Structure

```
Activity24/
├── www/                          # Web app files
│   ├── index.html               # Main HTML file
│   ├── css/
│   │   └── style.css            # Application styles
│   ├── js/
│   │   ├── app.js               # Main app logic
│   │   ├── auth.js              # Authentication module
│   │   └── db.js                # IndexedDB database layer
│   └── assets/                  # Static assets
├── res/
│   ├── icon/                    # App icons
│   │   └── android/             # Android icons (various DPI)
│   └── screen/                  # Splash screens
│       └── android/             # Android splash screens
├── config.xml                   # Cordova configuration
├── package.json                 # Node.js dependencies
├── create-icons.js             # Icon generation script
├── setup.bat                    # Windows setup script
└── README.md                    # This file
```

## Prerequisites

### Required Software
- **Node.js** (v12 or higher) - Download from https://nodejs.org/
- **Android SDK** (for building APK)
- **Java Development Kit (JDK)** (required by Android SDK)
- **Git** (optional, for version control)

### Installation Steps

1. **Install Node.js and npm**
   - Download and install from https://nodejs.org/
   - Verify installation: `node --version` and `npm --version`

2. **Install Android SDK**
   - Download "Android Studio" from https://developer.android.com/studio
   - Or download "Command-line tools" from https://developer.android.com/studio#downloads
   - Set `ANDROID_HOME` environment variable to your Android SDK directory
   - Set `ANDROID_SDK_ROOT=%ANDROID_HOME%`
   - Install at least one Android platform (SDK API level 30 or higher recommended)

3. **Install Java Development Kit (JDK)**
   - Download JDK 11 or higher from https://www.oracle.com/java/technologies/downloads/
   - Set `JAVA_HOME` environment variable

## Setup Instructions

### On Windows

1. **Navigate to project directory**
   ```bash
   cd c:\MAMP\htdocs\Activity24
   ```

2. **Run setup script**
   ```bash
   setup.bat
   ```
   This will:
   - Install Cordova CLI globally (if not already installed)
   - Install npm dependencies
   - Add Android platform

3. **If setup script fails, run manually:**
   ```bash
   npm install
   cordova platform add android
   ```

### On macOS/Linux

1. **Navigate to project directory**
   ```bash
   cd /path/to/Activity24
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Add Android platform**
   ```bash
   cordova platform add android
   ```

## Generating Icons and Splash Screens

### Method 1: Using Node Canvas (Recommended)

1. **Install canvas library**
   ```bash
   npm install canvas
   ```

2. **Generate icons and splash screens**
   ```bash
   node create-icons.js
   ```

This creates placeholder icons with "A24" text. For custom icons:

### Method 2: Using Your Profile Picture

1. **Prepare your image**
   - Save your profile picture as `profile.png` in the project root
   - Image should be at least 192x192 pixels
   - Supported formats: PNG, JPG

2. **Generate icons from your image**
   - **On Windows**: Use ImageMagick or online tools
   - **On macOS/Linux with ImageMagick**:
     ```bash
     # Install ImageMagick if not already installed
     # macOS: brew install imagemagick
     # Linux: sudo apt-get install imagemagick
     
     # Generate Android icons
     convert profile.png -resize 36x36 res/icon/android/drawable-ldpi-icon.png
     convert profile.png -resize 48x48 res/icon/android/drawable-mdpi-icon.png
     convert profile.png -resize 72x72 res/icon/android/drawable-hdpi-icon.png
     convert profile.png -resize 96x96 res/icon/android/drawable-xhdpi-icon.png
     convert profile.png -resize 144x144 res/icon/android/drawable-xxhdpi-icon.png
     convert profile.png -resize 192x192 res/icon/android/drawable-xxxhdpi-icon.png
     ```

3. **Online Tools (No software installation needed)**
   - Use https://image-converter.com to resize your image
   - Or use https://www.assetgen.com to generate multiple sizes from one image

## Building the APK

### Debug APK (Testing)

```bash
cordova build android
```

The APK will be created at: `platforms/android/app/build/outputs/apk/debug/app-debug.apk`

### Release APK (Production)

```bash
cordova build android --release
```

This creates an unsigned APK. To sign it, you need a keystore file.

**To create a keystore and sign the APK:**

```bash
# Create keystore (one time only)
keytool -genkey -v -keystore activity24.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias activity24

# Build and sign
cordova build android --release -- --keystore=activity24.keystore --storePassword=your_password --alias=activity24 --password=your_password
```

The signed APK will be at: `platforms/android/app/build/outputs/apk/release/app-release.apk`

## Running on Device or Emulator

### Prerequisites
- Android device connected via USB with USB Debugging enabled, OR
- Android Virtual Device (AVD) emulator running

### Run on Connected Device

```bash
cordova run android
```

### Run on Emulator

1. **Start the emulator from Android Studio or command line**
   ```bash
   emulator -avd avd_name
   ```

2. **Run the app**
   ```bash
   cordova run android
   ```

## Application Features

### Authentication
- **Register**: Create account with username, password, full name, phone, address
- **Login**: Authenticate with username and password
- **Logout**: Securely log out from app

### User Profile
- View and edit profile information
- Upload and change profile picture
- Update phone number and address
- All data stored in IndexedDB

### Item Management (CRUD)
- **Create**: Add new items with name, description, category, and image
- **Read**: View all items in grid, view item details
- **Update**: Edit existing items
- **Delete**: Remove items
- Image storage supported for each item

### Database
- IndexedDB local database (no server required)
- All data stored on device
- Persistent storage even after app closes
- Privacy: No data sent to external servers

## Database Schema

### Users Table
```json
{
  "id": "user_123456",
  "username": "john_doe",
  "password": "hashed_password",
  "fullName": "John Doe",
  "phone": "+1234567890",
  "address": "123 Main St",
  "profileImage": "base64_encoded_image",
  "createdAt": "2024-01-01T10:00:00Z",
  "updatedAt": "2024-01-01T10:00:00Z"
}
```

### Items Table
```json
{
  "id": 1,
  "username": "john_doe",
  "name": "My Item",
  "description": "Item description",
  "category": "Category",
  "image": "base64_encoded_image",
  "status": "active|inactive|completed",
  "createdAt": "2024-01-01T10:00:00Z",
  "updatedAt": "2024-01-01T10:00:00Z"
}
```

## Troubleshooting

### APK Won't Build
1. Ensure Java and Android SDK are properly installed
2. Check that ANDROID_HOME and JAVA_HOME are set correctly
3. Run `cordova platform rm android && cordova platform add android`
4. Clear build cache: `cordova clean android`

### App Won't Run on Device
1. Enable USB Debugging on your Android device
2. Check device is recognized: `adb devices`
3. Ensure device has sufficient storage
4. Increase build timeout: `cordova run android --timeout=60000`

### Database Issues
1. Clear app data: Settings > Apps > Activity24 > Storage > Clear Data
2. Check browser console for errors
3. Verify IndexedDB is enabled in device browser

### Icon/Splash Screen Not Updating
1. Clear build cache: `cordova clean android`
2. Rebuild: `cordova build android`

## Development Guide

### Adding New Screens
1. Add HTML in `www/index.html` with class `screen`
2. Use `switchScreen('screenName')` to navigate
3. Add styling in `www/css/style.css`

### Working with Database
```javascript
// Add item
await db.addItem(item);

// Get user items
const items = await db.getUserItems(username);

// Update item
await db.updateItem(itemId, itemData);

// Delete item
await db.deleteItem(itemId);
```

### Authentication
```javascript
// Register
await auth.register(fullName, username, password, confirmPassword, phone, address, profileImage);

// Login
await auth.login(username, password);

// Logout
auth.logout();

// Get current user
const user = auth.getCurrentUser();
```

## Security Notes

- Passwords are hashed before storage (simple hashing - use real library in production)
- No data is sent to external servers
- LocalStorage used for session management
- Base64 encoding for image storage
- Input validation and HTML escaping to prevent XSS

For production apps, consider:
- Stronger password hashing (bcrypt, PBKDF2)
- Backend server for additional security
- HTTPS for any network communication
- Regular security audits

## Supported Platforms

Currently supports:
- ✅ Android

Can be extended to support:
- iOS (with macOS and Xcode)
- Windows Phone

## Dependencies

- **Cordova Plugins**:
  - `cordova-plugin-camera` - Camera access
  - `cordova-plugin-file` - File operations
  - `cordova-plugin-whitelist` - URL whitelist
  - `cordova-plugin-statusbar` - Status bar customization
  - `cordova-plugin-splashscreen` - Splash screen

- **Browser APIs**:
  - IndexedDB - Local database
  - Canvas API - Image rendering
  - FileReader API - File reading

## License

This application is provided as-is for educational purposes.

## Support

For issues or questions:
1. Check the troubleshooting section
2. Review Cordova documentation: https://cordova.apache.org
3. Check Android documentation: https://developer.android.com

## Future Enhancements

- Cloud sync capabilities
- Categories/tags for items
- Search and filter functionality
- Offline sync with backend
- Push notifications
- Multi-user sharing

---

**Last Updated**: 2024
**Cordova Version**: 11.x
**Minimum Android**: API Level 24 (Android 7.0)
**Target Android**: API Level 30+ (Android 11+)
