# RITIS Mobile App (Flutter)

Client app for RITIS — sign in, home, AI chat, solutions, project tracking, request a quote, report a fault, profile.

## Run it in VS Code
1. Install Flutter: https://docs.flutter.dev/get-started/install  then run `flutter doctor` and fix what it shows.
2. In VS Code install the **Flutter** and **Dart** extensions.
3. Create the platform folders and copy this code in:
   ```
   flutter create ritis_app
   ```
   Then replace the new `lib/` folder and `pubspec.yaml` with the ones from this zip.
4. In the terminal inside the project:
   ```
   flutter pub get
   flutter run
   ```
   Pick an Android emulator or your phone (USB debugging on).

## Structure
- lib/main.dart – app start + routes
- lib/theme/app_theme.dart – brand colors (#60C3AD) and fonts
- lib/data/app_data.dart – solutions & projects demo data
- lib/widgets/common.dart – reusable cards, chips, logo
- lib/screens/ – every screen from the Figma design

## Next steps
- Replace the logo icon with the real RITIS logo (assets/).
- Arabic support: add `easy_localization`.
- Save quotes/faults with Firebase (`firebase_core`, `cloud_firestore`).
- Connect the AI chat to a real AI service.
