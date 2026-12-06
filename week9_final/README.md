# INFT 425 - Week 9 Firebase Chat

**Student:** Yeboah Daniel
**Project:** `week9_final`

This app uses Firebase Authentication and Cloud Firestore for a real-time
text chat. Image sharing is disabled on the Firebase Spark plan because
Firebase Storage requires billing for this project.

## Features
- Email/password signup and login
- Automatic auth gate and logout
- Real-time General chat
- Loading, empty, error, and send-failure states
- Sender names and timestamps
- Left/right message bubbles
- Firestore security rules

## Firebase setup
1. Create a Firebase project for this app.
2. Register Android with application ID `com.example.week9_final`.
3. Download `google-services.json` to `android/app/google-services.json`.
4. The Android Gradle files apply the Google Services plugin to load that file.
5. Enable Email/Password authentication.
6. Create Firestore in production mode.
7. Publish `firestore.rules` before the demo.
8. The Web app options are configured in `lib/firebase_options.dart`.

## Run
```bash
cd week9_final
flutter pub get
flutter run
```

## Test
```bash
flutter analyze
flutter test
```

## Two-device demo
1. Create two accounts.
2. Open General chat on both devices.
3. Send messages in both directions.
4. Confirm real-time sync and reload persistence.
5. Log out one account and verify it returns to Sign in.
