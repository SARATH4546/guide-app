# Quick Start Guide - Running the Campus Guide App

## ✅ Fixes Applied
- ✅ Created missing asset directories
- ✅ Fixed Android V1 embedding error
- ✅ Fixed import errors for Location and BuildingType classes
- ✅ Removed font file references (Google Fonts will download automatically)

## 🚀 How to Run the App

### Option 1: Add Flutter to PATH (Recommended)

1. **Find Flutter Installation:**
   - Check if Flutter is in: `C:\src\flutter\bin`
   - Or search for it: `Get-ChildItem C:\ -Filter flutter.bat -Recurse -ErrorAction SilentlyContinue`

2. **Add to PATH for Current Session:**
   ```powershell
   $env:Path += ";C:\src\flutter\bin"
   flutter --version
   ```

3. **Run the App:**
   ```powershell
   cd d:\guide-app
   flutter run -d chrome
   ```

### Option 2: Use Full Path to Flutter

If Flutter is installed at `C:\src\flutter`:

```powershell
cd d:\guide-app
C:\src\flutter\bin\flutter run -d chrome
```

### Option 3: Permanent PATH Fix

1. Press `Win + X` → System
2. Advanced system settings → Environment Variables
3. Edit "Path" under User variables
4. Add: `C:\src\flutter\bin`
5. Click OK, restart PowerShell
6. Run: `flutter run -d chrome`

---

## 📱 What You'll See

When the app launches successfully:

### Home Screen
- **Campus Guide** header with gradient
- **Quick Actions:**
  - Scan QR (camera required - won't work in browser)
  - Search (find buildings and rooms)
  - Campus Map (interactive map)
- **Browse by Category:**
  - Departments
  - Labs
  - Library
  - Cafeteria
  - Hostels
  - Sports

### Features to Test
1. **Search** - Type "CS" or "Library" to find buildings
2. **Campus Map** - View all buildings, zoom in/out
3. **Building Details** - Click any building to see floors and rooms
4. **Settings** - Toggle dark/light theme
5. **Navigation** - Get directions between locations

---

## 🐛 Troubleshooting

### "Flutter not recognized"
- Flutter is not in your PATH
- Use Option 1 or 2 above to add it

### "Build failed"
- Run: `flutter clean`
- Then: `flutter pub get`
- Then: `flutter run -d chrome`

### "No devices found"
- Make sure Chrome is installed
- Run: `flutter devices` to see available devices

### App won't load
- Check terminal for errors
- Try: `flutter run -d windows` instead

---

## 🎯 Next Steps After Testing

1. **Test on Android Device:**
   ```powershell
   flutter run  # With device connected
   ```

2. **Build Release APK:**
   ```powershell
   flutter build apk --release
   ```

3. **Build for Play Store:**
   ```powershell
   flutter build appbundle --release
   ```

---

## 📝 Important Notes

- **QR Scanner** won't work in browser - needs physical device with camera
- **Sample Data** includes 6 buildings from VIIT
- **Offline Mode** - All data stored locally, no internet needed
- **Dark Mode** - Available in Settings

---

**Your app is ready to run! Just need to add Flutter to PATH.** 🚀
