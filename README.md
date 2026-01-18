# Campus Guide Mobile App

A production-ready, offline-first campus navigation mobile app built with Flutter that helps students and visitors easily find departments, classrooms, labs, and facilities using QR codes and interactive maps.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## 🌟 Features

### Core Features
- **📱 QR Code Navigation** - Scan QR codes at building entrances and room doors for instant location detection
- **🗺️ Interactive Campus Map** - Explore buildings and facilities with zoom, pan, and tap interactions
- **🔍 Smart Search** - Find buildings, rooms, and facilities with auto-suggestions and search history
- **🧭 Turn-by-Turn Navigation** - Get step-by-step directions with visual indicators and distance estimates
- **💾 Offline-First** - All campus data stored locally for use without internet connection
- **🌓 Dark/Light Mode** - Beautiful themes that adapt to user preference or system settings

### User Experience
- Material 3 design with smooth animations
- Large touch targets for easy navigation
- Clear iconography and visual feedback
- Accessible color schemes with high contrast
- Fast app launch (<2 seconds)
- Battery optimized

## 📋 Prerequisites

Before running this app, ensure you have:

1. **Flutter SDK** (3.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Verify installation: `flutter doctor`

2. **Android Studio** (for Android development)
   - Download from: https://developer.android.com/studio
   - Install Android SDK and emulator

3. **Xcode** (for iOS development, macOS only)
   - Download from Mac App Store
   - Install iOS simulator

## 🚀 Installation & Setup

### 1. Clone or Navigate to Project
```bash
cd d:\guide-app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Generate Code (for Hive adapters)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Run the App

**On Android Emulator:**
```bash
flutter run
```

**On Physical Device:**
```bash
# Enable USB debugging on your Android device
flutter run
```

**On iOS Simulator (macOS only):**
```bash
flutter run -d ios
```

## 📁 Project Structure

```
guide-app/
├── lib/
│   ├── main.dart                      # App entry point
│   ├── core/
│   │   ├── theme/                     # Theme configuration
│   │   ├── routes/                    # Navigation routes
│   │   └── constants/                 # App constants
│   ├── data/
│   │   ├── models/                    # Data models (Building, Room, etc.)
│   │   ├── local/                     # Local database (Hive)
│   │   └── repositories/              # Data access layer
│   ├── features/
│   │   ├── home/                      # Home screen
│   │   ├── map/                       # Campus map
│   │   ├── qr_scanner/                # QR code scanner
│   │   ├── search/                    # Search functionality
│   │   ├── navigation/                # Turn-by-turn navigation
│   │   ├── building_details/          # Building information
│   │   └── settings/                  # App settings
│   └── widgets/                       # Reusable UI components
├── assets/
│   ├── data/                          # Campus data JSON
│   ├── maps/                          # Campus map images
│   └── icons/                         # Custom icons
├── android/                           # Android configuration
├── ios/                               # iOS configuration
└── pubspec.yaml                       # Dependencies
```

## 🗄️ Database Schema

The app uses **Hive** (NoSQL) for local storage:

### Buildings Box
- Stores all campus buildings with floors and rooms
- Indexed by building ID
- Includes QR code mappings

### Settings Box
- User preferences (theme, language)
- App configuration

### Search History Box
- Recent searches (last 20)
- Auto-suggestions

## 🔧 Configuration

### Adding Campus Data

Edit `assets/data/campus_data.json`:

```json
{
  "campus": {
    "name": "Your University Name",
    "code": "UNIV_CODE"
  },
  "buildings": [
    {
      "id": "bld_001",
      "name": "Building Name",
      "description": "Building description",
      "type": "academic",
      "position": {"x": 200, "y": 200},
      "qrCode": "CAMPUS:bld_001",
      "floors": [...]
    }
  ]
}
```

### QR Code Format

QR codes follow this format:
- Building: `CAMPUS:BUILDING_ID`
- Room: `CAMPUS:BUILDING_ID:ROOM:ROOM_ID`

Example: `CAMPUS:bld_001:ROOM:room_001_101`

## 📱 QR Code Generation

To generate QR codes for printing:

1. Use any QR code generator (e.g., qr-code-generator.com)
2. Input the QR code string (format above)
3. Download as PNG/SVG
4. Print on weather-resistant material
5. Recommended sizes:
   - Building entrances: 15x15cm
   - Room doors: 10x10cm
   - Corridor intersections: 12x12cm

## 🧪 Testing

### Run Unit Tests
```bash
flutter test
```

### Run Integration Tests
```bash
flutter test integration_test/
```

### Test Coverage
```bash
flutter test --coverage
```

## 📦 Building for Production

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

### iOS (macOS only)
```bash
flutter build ios --release
```

## 🎨 Customization

### Changing Theme Colors

Edit `lib/core/theme/theme_manager.dart`:

```dart
static const Color primaryLight = Color(0xFF6366F1); // Your color
static const Color primaryDark = Color(0xFF818CF8);  // Your color
```

### Adding New Building Types

1. Add to `BuildingType` enum in `lib/data/models/building.dart`
2. Update icon mapping in search and map screens
3. Add to campus data JSON

## 🔐 Permissions

### Android
- **CAMERA** - For QR code scanning
- **INTERNET** - For optional data sync (works offline without it)
- **ACCESS_NETWORK_STATE** - Check network availability

### iOS
- **NSCameraUsageDescription** - "We need camera access to scan QR codes for navigation"

## 🐛 Troubleshooting

### Flutter not recognized
```bash
# Add Flutter to PATH
export PATH="$PATH:`pwd`/flutter/bin"
```

### Build errors
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Camera not working
- Check permissions in device settings
- Ensure physical device (not emulator) for camera testing

## 📚 Dependencies

Key packages used:
- `hive` & `hive_flutter` - Local database
- `mobile_scanner` - QR code scanning
- `go_router` - Navigation
- `provider` - State management
- `google_fonts` - Typography
- `qr_flutter` - QR code generation

See `pubspec.yaml` for complete list.

## 🗺️ Roadmap

### Version 2.0
- [ ] Voice navigation
- [ ] Multi-language support
- [ ] Accessibility improvements
- [ ] Campus tour mode

### Version 3.0
- [ ] AR navigation
- [ ] Indoor positioning (WiFi/Bluetooth)
- [ ] Event integration
- [ ] Social features

## 📄 License

This project is licensed under the MIT License.

## 👥 Support

For issues and questions:
- Create an issue in the repository
- Contact: support@campusguide.app

## 🙏 Acknowledgments

Built with Flutter and Material Design 3
Icons from Material Icons
Fonts from Google Fonts

---

**Made with ❤️ for students and campus visitors**
