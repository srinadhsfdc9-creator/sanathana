# Sanatana Darshan — Discover Sacred Places, Learn Slokas 🛕📖

Sanatana Darshan is a feature-rich, high-performance cross-platform mobile application built with Flutter. It serves as a digital guide for discovering sacred temples and places of pilgrimage, reading/listening to Slokas and Mantras, viewing Panchangam details, and tracking spiritual journeys.

---

## 🌟 Key Features

* **🗺️ Sacred Temple Maps:** Integrated with **Google Maps** and device location APIs to list and view nearby temples, details, directions, and historical significance.
* **📖 Slokas & Mantras Library:** Read scriptures, slokas, and mantras with offline support. Audio playback, translation, and meaning are provided.
* **🔍 High-Speed Algolia Search:** Search through thousands of temples, slokas, and scriptures instantly with Algolia indexing.
* **🔐 Firebase Authentication & Cloud Firestore:** Secure user authentication (Firebase Auth), synchronized favorites, progress tracking, and remote content delivery.
* **📴 Offline Caching:** Offline-first caching powered by **Hive DB** ensures scriptures and saved data are always available.
* **🔔 Smart Notifications & Panchang:** Daily local notifications for panchang changes, festivals, and spiritual tasks (built with `flutter_local_notifications`).
* **🎨 Modern Visual Design:** Sleek UI utilizing custom typography (Noto Serif Devanagari), micro-animations via `flutter_animate`, Lottie animation states, and custom cards that can be screenshotted and shared directly.

---

## 📂 Project Structure

* **`lib/`**: The core Dart source files of the Flutter application.
  * State management handled using **Riverpod** generators.
  * Declarative navigation configured via **GoRouter**.
* **`android/` & `ios/`**: Native runner projects with specific configuration for permissions (location, notifications, photo library, microphone) and API keys (Google Maps).
* **`assets/`**: Local configuration files, localization files (`l10n`), custom icons, fonts, and assets.
* **`firebase_data/`**: JSON seed data containing challenges, quotes, mantras, sahasranamams, stotrams, scriptures, and puranas.
* **Data Ingestion Scripts:**
  * `inject_mantras.dart` / `inject_more_mantras.dart`: Seed script files to upload mantras to Firebase.
  * `inject_stotrams.dart` / `inject_stotrams.py` / `inject_stotrams.js`: Cross-language scripts to ingest stotrams.
  * `seed_more_tanglish_episodes.js`: Inserts Tanglish localized episode scripts.
* `SETUP.md`: Comprehensive guide for developer environment setup, Firebase credentials setup, Google Maps API Keys, and Algolia indexes setup.
* `pubspec.yaml`: App dependencies, assets, and font configurations.

---

## ⚙️ Environment Setup & Running

For a detailed setup guide, please refer to [SETUP.md](file:///c:/Users/user/OneDrive/Desktop/interview/sanathana/SETUP.md).

### Quick Start:

1. **Install Flutter SDK:** Make sure you have the Flutter SDK (>=3.3.0) installed and added to your PATH.
2. **Retrieve Dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run Code Generation:** Build-runner for Riverpod annotations and model generators:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
4. **Configure Firebase:** (Optional) If setting up your own database backend:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
5. **Run the Application:**
   ```bash
   flutter run
   ```
