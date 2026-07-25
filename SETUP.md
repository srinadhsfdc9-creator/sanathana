# Sanatana Darshan — Setup Guide

## 1. Flutter Environment
Install Flutter SDK: https://docs.flutter.dev/get-started/install

## 2. Firebase Setup
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase (run in project root)
flutterfire configure
```
This generates `lib/firebase_options.dart`. Then uncomment the import and `Firebase.initializeApp` line in `main.dart`.

## 3. Google Maps API Key

### Android — android/app/src/main/AndroidManifest.xml
Add inside `<application>`:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
```

### iOS — ios/Runner/AppDelegate.swift
```swift
import GoogleMaps
// In didFinishLaunchingWithOptions:
GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")
```

## 4. Install Dependencies
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## 5. Download Fonts
Download NotoSerifDevanagari from Google Fonts and place in:
- `assets/fonts/NotoSerifDevanagari-Regular.ttf`
- `assets/fonts/NotoSerifDevanagari-Bold.ttf`

## 6. Seed Firebase Data
In any debug screen or test, call:
```dart
await SeedData.seedAll();
```

## 7. Algolia Setup (Search)
1. Create an Algolia account at algolia.com
2. Create two indices: `temples` and `slokas`
3. Add your App ID and Search-Only API key to `lib/data/services/algolia_service.dart`

## 8. Android Permissions — android/app/src/main/AndroidManifest.xml
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
<uses-permission android:name="android.permission.USE_EXACT_ALARM"/>
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
```

## 9. iOS Permissions — ios/Runner/Info.plist
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>To show nearby temples</string>
<key>NSMicrophoneUsageDescription</key>
<string>For voice search</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>To save share cards to gallery</string>
```

## 10. Run
```bash
flutter run
```

## Firestore Security Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /temples/{id} { allow read: if true; allow write: if false; }
    match /slokas/{id} { allow read: if true; allow write: if false; }
    match /festivals/{id} { allow read: if true; allow write: if false; }
    match /rivers/{id} { allow read: if true; allow write: if false; }
    match /panchang/{id} { allow read: if true; allow write: if false; }
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```
