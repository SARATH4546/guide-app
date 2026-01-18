# Campus Guide - Setup Guide

## 📋 Prerequisites Checklist

Before you begin, make sure you have:

- [ ] Flutter SDK installed (version 3.0 or higher)
- [ ] Android Studio installed (for Android development)
- [ ] A code editor (VS Code recommended)
- [ ] Git installed (optional, for version control)

## 🔧 Step-by-Step Setup

### Step 1: Install Flutter SDK

#### Windows:
1. Download Flutter SDK from https://flutter.dev/docs/get-started/install/windows
2. Extract the zip file to `C:\src\flutter`
3. Add Flutter to PATH:
   - Search for "Environment Variables" in Windows
   - Edit PATH variable
   - Add `C:\src\flutter\bin`
4. Verify installation:
   ```powershell
   flutter doctor
   ```

#### macOS/Linux:
```bash
# Download and extract Flutter
cd ~
git clone https://github.com/flutter/flutter.git -b stable

# Add to PATH (add to ~/.bashrc or ~/.zshrc)
export PATH="$PATH:$HOME/flutter/bin"

# Verify installation
flutter doctor
```

### Step 2: Install Android Studio

1. Download from https://developer.android.com/studio
2. Install Android Studio
3. Open Android Studio
4. Go to **Tools → SDK Manager**
5. Install:
   - Android SDK Platform (API 34)
   - Android SDK Build-Tools
   - Android SDK Command-line Tools
6. Create an Android Virtual Device (AVD):
   - Tools → Device Manager
   - Create Device → Select a phone model
   - Download system image (API 34 recommended)

### Step 3: Configure Flutter

```bash
# Accept Android licenses
flutter doctor --android-licenses

# Verify everything is set up
flutter doctor
```

You should see checkmarks (✓) for:
- Flutter
- Android toolchain
- Android Studio

### Step 4: Set Up the Project

```bash
# Navigate to project directory
cd d:\guide-app

# Install dependencies
flutter pub get

# Generate Hive adapters
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 5: Run the App

#### Option A: Using Android Emulator

```bash
# List available devices
flutter devices

# Run on emulator
flutter run
```

#### Option B: Using Physical Device

1. Enable Developer Options on your Android phone:
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times
2. Enable USB Debugging:
   - Settings → Developer Options → USB Debugging
3. Connect phone via USB
4. Run:
   ```bash
   flutter run
   ```

### Step 6: Verify Installation

The app should launch and you should see:
- Home screen with quick actions
- Ability to navigate to different screens
- Sample campus data loaded

## 🎨 Customizing for Your Campus

### 1. Update Campus Data

Edit `assets/data/campus_data.json`:

```json
{
  "campus": {
    "name": "Your University Name",
    "code": "YOUR_CODE"
  },
  "buildings": [
    // Add your buildings here
  ]
}
```

### 2. Generate QR Codes

Use the QR code generator script (see `docs/QR_CODE_GUIDE.md`)

### 3. Update App Name and Icon

**App Name:**
- Android: `android/app/src/main/AndroidManifest.xml`
- iOS: `ios/Runner/Info.plist`

**App Icon:**
```bash
# Install flutter_launcher_icons
flutter pub add dev:flutter_launcher_icons

# Configure in pubspec.yaml
# Run generator
flutter pub run flutter_launcher_icons
```

## 🐛 Common Issues

### Issue: "Flutter not recognized"
**Solution:** Add Flutter to your system PATH

### Issue: "Android licenses not accepted"
**Solution:** Run `flutter doctor --android-licenses`

### Issue: "No devices found"
**Solution:** 
- Start Android emulator from Android Studio
- Or connect physical device with USB debugging enabled

### Issue: "Build failed"
**Solution:**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: "Camera not working in emulator"
**Solution:** Camera features require a physical device. Use a real Android phone for testing QR scanner.

## 📱 Testing on Physical Device

### Android:
1. Enable USB Debugging
2. Connect via USB
3. Run `flutter run`

### iOS (macOS only):
1. Connect iPhone
2. Trust computer on iPhone
3. Run `flutter run`

## 🚀 Building Release Version

### Android APK:
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Play Store):
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

## 📊 Performance Tips

1. **Enable Release Mode** for testing performance
2. **Profile Mode** for debugging performance:
   ```bash
   flutter run --profile
   ```
3. **Use Physical Device** for accurate performance testing

## 🔐 Security Checklist

- [ ] Update application ID in `android/app/build.gradle`
- [ ] Configure signing keys for release builds
- [ ] Review permissions in AndroidManifest.xml
- [ ] Test QR code security (validate format)

## 📚 Next Steps

1. ✅ Complete setup
2. 📝 Customize campus data
3. 🖨️ Generate and print QR codes
4. 🧪 Test with real QR codes
5. 🎨 Customize theme and branding
6. 🚀 Deploy to devices

## 💡 Tips for Success

- **Start Small:** Test with 2-3 buildings first
- **Iterate:** Get feedback from users and improve
- **Document:** Keep track of QR code placements
- **Backup:** Keep backup of campus data JSON
- **Version Control:** Use Git to track changes

## 🆘 Getting Help

If you encounter issues:
1. Check `flutter doctor` output
2. Review error messages carefully
3. Search Flutter documentation
4. Check GitHub issues
5. Ask in Flutter community forums

---

**Ready to build? Let's go! 🚀**
