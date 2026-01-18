# Google Play Store Deployment Guide - Campus Guide App

## 📋 Prerequisites Checklist

Before deploying to Play Store, ensure you have:

- [ ] Google Play Developer Account ($25 one-time fee)
- [ ] Flutter SDK installed and working
- [ ] App tested thoroughly on physical devices
- [ ] All app content and data finalized
- [ ] Privacy policy URL (required by Google)
- [ ] App screenshots and promotional graphics

---

## 🔐 Step 1: Create Signing Key

Android apps must be digitally signed before uploading to Play Store.

### Generate Upload Keystore

Open PowerShell and run:

```powershell
# Navigate to project
cd d:\guide-app

# Create android directory for keys
New-Item -Path "android\app\upload-keystore" -ItemType Directory -Force

# Generate keystore (replace with your details)
keytool -genkey -v -keystore android\app\upload-keystore\campus-guide-upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias campus-guide-upload
```

**When prompted, enter:**
- Password: `[Create a strong password - SAVE THIS!]`
- Re-enter password: `[Same password]`
- First and last name: `Vignan's Institute of Information Technology`
- Organizational unit: `IT Department`
- Organization: `VIIT`
- City: `Visakhapatnam` (or your city)
- State: `Andhra Pradesh` (or your state)
- Country code: `IN`

**IMPORTANT**: Save these credentials securely:
- Keystore password
- Key alias: `campus-guide-upload`
- Key password (same as keystore password)

---

## 🔑 Step 2: Configure Signing in Android

### Create `key.properties` file

Create a new file at `android/key.properties`:

```properties
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=campus-guide-upload
storeFile=upload-keystore/campus-guide-upload-keystore.jks
```

**Replace** `YOUR_KEYSTORE_PASSWORD` and `YOUR_KEY_PASSWORD` with your actual passwords.

⚠️ **IMPORTANT**: Add to `.gitignore` to keep passwords secure!

---

## 📱 Step 3: Update App Configuration

### 1. Update `android/app/build.gradle`

The file needs to be updated to use the signing configuration. I'll create the updated version for you.

### 2. Update App Details in `AndroidManifest.xml`

Already configured with:
- App name: "Campus Guide"
- Permissions: Camera, Internet

### 3. Update `pubspec.yaml` version

Current version: `1.0.0+1`
- First number (1.0.0) = Version name (shown to users)
- Second number (+1) = Version code (internal, must increment)

---

## 🎨 Step 4: Create App Assets

### Required Graphics:

1. **App Icon** (512x512 PNG)
   - High-resolution icon for Play Store
   - No transparency
   - Location: Create at `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png`

2. **Feature Graphic** (1024x500 PNG)
   - Banner image for Play Store listing
   - Required for publication

3. **Screenshots** (at least 2, up to 8)
   - Phone: 1080x1920 or 1080x2340
   - Tablet: 1200x1920 (optional)
   - Take screenshots of:
     - Home screen
     - QR scanner
     - Campus map
     - Search results
     - Navigation screen

### Generate App Icon

You can use online tools:
- https://icon.kitchen/
- https://www.appicon.co/

Or use Flutter package:
```powershell
flutter pub add dev:flutter_launcher_icons

# Add to pubspec.yaml, then run:
flutter pub run flutter_launcher_icons
```

---

## 🏗️ Step 5: Build Release App Bundle

### Build the App Bundle (AAB)

```powershell
cd d:\guide-app

# Clean previous builds
flutter clean

# Get dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Build release bundle
flutter build appbundle --release
```

**Output location**: `build/app/outputs/bundle/release/app-release.aab`

### Verify the Build

Check file size (should be 15-30 MB typically):
```powershell
Get-Item build\app\outputs\bundle\release\app-release.aab | Select-Object Name, Length
```

---

## 🌐 Step 6: Create Privacy Policy

Google Play requires a privacy policy URL. Create a simple HTML page or use a free hosting service.

### Sample Privacy Policy Content:

```
Privacy Policy for Campus Guide

Last updated: [Date]

This app is designed to help students navigate the campus. We collect:
- No personal information
- No location data (QR codes are processed locally)
- No user accounts or login data

All campus data is stored locally on your device.

Contact: [your-email@viit.edu]
```

**Host on**:
- GitHub Pages (free)
- Google Sites (free)
- Your institution's website

---

## 📤 Step 7: Upload to Google Play Console

### 1. Create Google Play Developer Account

- Visit: https://play.google.com/console
- Pay $25 one-time registration fee
- Complete account setup

### 2. Create New App

1. Click **"Create app"**
2. Fill in details:
   - **App name**: Campus Guide - VIIT
   - **Default language**: English (United States)
   - **App or game**: App
   - **Free or paid**: Free
   - **Declarations**: Check all boxes

### 3. Complete App Dashboard

#### Store Listing
- **App name**: Campus Guide - VIIT
- **Short description** (80 chars):
  ```
  Navigate Vignan's campus easily with QR codes and interactive maps
  ```
- **Full description** (4000 chars):
  ```
  Campus Guide is your ultimate navigation companion for Vignan's Institute of Information Technology. 
  
  KEY FEATURES:
  • QR Code Navigation - Scan codes at buildings and rooms for instant location
  • Interactive Campus Map - Explore all facilities with zoom and tap
  • Smart Search - Find any classroom, lab, or facility quickly
  • Turn-by-Turn Directions - Get step-by-step navigation
  • Offline Support - Works without internet connection
  • Dark Mode - Easy on the eyes
  
  Perfect for new students, visitors, and anyone exploring the campus!
  
  No registration required. All data stored locally for privacy.
  ```

- **App icon**: Upload 512x512 PNG
- **Feature graphic**: Upload 1024x500 PNG
- **Screenshots**: Upload at least 2 phone screenshots

#### App Category
- **Category**: Education
- **Tags**: Navigation, Campus, Education, Maps

#### Contact Details
- **Email**: [your-support-email]
- **Website**: [your-website] (optional)
- **Privacy policy**: [your-privacy-policy-url]

#### Store Settings
- **App access**: All functionality available without restrictions
- **Ads**: No ads
- **Content rating**: Everyone
- **Target audience**: Ages 13+
- **News app**: No

### 4. Upload App Bundle

1. Go to **"Release" → "Production"**
2. Click **"Create new release"**
3. Upload `app-release.aab`
4. **Release name**: `1.0.0`
5. **Release notes**:
   ```
   Initial release of Campus Guide for VIIT
   
   Features:
   - QR code-based navigation
   - Interactive campus map
   - Smart search functionality
   - Turn-by-turn directions
   - Offline support
   - Dark/Light themes
   ```

### 5. Review and Publish

1. Complete all required sections (marked with red exclamation marks)
2. Click **"Review release"**
3. Click **"Start rollout to Production"**

**Review time**: Usually 1-3 days

---

## 🔄 Step 8: Future Updates

When you need to update the app:

### 1. Update Version in `pubspec.yaml`
```yaml
version: 1.0.1+2  # Increment both numbers
```

### 2. Build New Bundle
```powershell
flutter build appbundle --release
```

### 3. Upload to Play Console
- Go to Production → Create new release
- Upload new AAB
- Add release notes
- Roll out

---

## ✅ Pre-Launch Checklist

Before submitting:

- [ ] App tested on multiple devices
- [ ] All features working correctly
- [ ] QR codes tested and working
- [ ] Campus data is accurate and complete
- [ ] No crashes or critical bugs
- [ ] Privacy policy created and hosted
- [ ] Screenshots taken and edited
- [ ] App icon created (512x512)
- [ ] Feature graphic created (1024x500)
- [ ] Signing key created and secured
- [ ] App bundle built successfully
- [ ] Google Play Developer account created
- [ ] All Play Console sections completed

---

## 🎯 Quick Command Reference

```powershell
# Build release bundle
flutter build appbundle --release

# Build APK for testing
flutter build apk --release

# Check bundle size
Get-Item build\app\outputs\bundle\release\app-release.aab

# Install APK on connected device
flutter install
```

---

## 🐛 Common Issues

### Issue: "Keystore not found"
**Solution**: Ensure `key.properties` path is correct and keystore file exists

### Issue: "Signing failed"
**Solution**: Verify passwords in `key.properties` are correct

### Issue: "Version code must be incremented"
**Solution**: Increase the number after `+` in `pubspec.yaml` version

### Issue: "App bundle too large"
**Solution**: 
```powershell
flutter build appbundle --release --target-platform android-arm64
```

---

## 📊 Post-Launch

After app is live:

1. **Monitor Reviews**: Respond to user feedback
2. **Check Crashes**: Use Play Console crash reports
3. **Update Regularly**: Fix bugs and add features
4. **Promote**: Share with students via campus channels

---

## 💰 Costs

- **Google Play Developer Account**: $25 (one-time)
- **App Hosting**: Free (all data local)
- **Updates**: Free (unlimited)

---

## 📞 Support Resources

- **Play Console Help**: https://support.google.com/googleplay/android-developer
- **Flutter Deployment**: https://docs.flutter.dev/deployment/android
- **App Signing**: https://developer.android.com/studio/publish/app-signing

---

**You're ready to deploy! 🚀**

Follow these steps carefully, and your Campus Guide app will be live on Google Play Store within a week!
