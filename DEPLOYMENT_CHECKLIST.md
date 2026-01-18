# Play Store Deployment - Quick Checklist

## Before You Start
- [ ] Flutter SDK installed
- [ ] App tested on physical device
- [ ] Campus data finalized
- [ ] Google Play Developer account ($25)

## Step 1: Generate Signing Key
```powershell
cd d:\guide-app
keytool -genkey -v -keystore android\app\upload-keystore\campus-guide-upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias campus-guide-upload
```
**Save the password!**

## Step 2: Configure Signing
1. Copy `android/key.properties.template` to `android/key.properties`
2. Edit `android/key.properties` with your passwords
3. File already configured: `android/app/build.gradle` ✅

## Step 3: Build Release
```powershell
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter build appbundle --release
```

**Output:** `build/app/outputs/bundle/release/app-release.aab`

## Step 4: Create Play Store Assets

### Required:
- [ ] App Icon (512x512 PNG)
- [ ] Feature Graphic (1024x500 PNG)
- [ ] Screenshots (min 2, phone screenshots)
- [ ] Privacy Policy URL

### Screenshots to Take:
1. Home screen with quick actions
2. QR scanner in action
3. Campus map view
4. Search results
5. Navigation screen

## Step 5: Upload to Play Console

1. Go to: https://play.google.com/console
2. Create new app
3. Fill store listing:
   - **Name:** Campus Guide - VIIT
   - **Short desc:** Navigate Vignan's campus with QR codes and maps
   - **Category:** Education
4. Upload AAB file
5. Complete all required sections
6. Submit for review

## Step 6: Wait for Approval
- Review time: 1-3 days
- Check email for updates

---

## Quick Commands

```powershell
# Build release bundle
flutter build appbundle --release

# Build APK for testing
flutter build apk --release

# Check bundle
Get-Item build\app\outputs\bundle\release\app-release.aab
```

## Files Created for Deployment
✅ `docs/PLAY_STORE_DEPLOYMENT.md` - Full guide
✅ `android/app/build.gradle` - Signing config
✅ `android/app/proguard-rules.pro` - Code optimization
✅ `android/key.properties.template` - Keystore template
✅ `PRIVACY_POLICY.md` - Privacy policy
✅ `.gitignore` - Security

---

**See full guide:** `docs/PLAY_STORE_DEPLOYMENT.md`
