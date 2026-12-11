# Sleep & Routine Tracker

A Flutter wellness app for keeping a local profile and daily habit history, with an early UI for sleep tracking and routine insights.

> **Important:** Sleep tracking, sleep estimates, monitoring, and analytics are not implemented yet. The sample sleep values on the dashboard are illustrative UI only, not personal measurements or medical information. Phone inactivity does not prove that someone is asleep.

## Project status

| Area | Status |
|---|---|
| Flutter Android and iOS app setup | Implemented |
| Three-page onboarding | Implemented |
| Four-tab navigation: Today, Sleep, Routines, Insights | Implemented |
| Local profile, editable display name | Implemented |
| Local habits: add, archive, complete for a date, view completion history | Implemented |
| Local SQLite database using Drift | Implemented for profile, habits, daily habit logs, and app settings |
| Monitoring preference switch | Implemented; stores the preference only |
| Sleep session entry, estimation, and history | Planned |
| Android sensor, screen, and usage monitoring | Planned |
| iOS Core Motion and HealthKit integration | Planned |
| Notifications and sleep analytics | Planned |

The Sleep, Insights, and Monitoring screens currently explain what is unavailable. The dashboard's sleep duration, times, score, greeting, and date are still sample presentation content. They are not loaded from a sleep record.

## Screenshots

The following screenshots were supplied in the `img/android/` and `img/ios/` folders. Screens show development builds; dashboard sleep values are illustrative UI only.

### Onboarding in the iOS simulator with VS Code

<img src="img/ios/firstopenappwithvscode.png" alt="iOS simulator onboarding shown beside VS Code" width="720">

### Dashboard in the iOS simulator with VS Code

<img src="img/ios/appwithvscode.png" alt="iOS simulator dashboard shown beside VS Code" width="720">

### Other captures

The remaining screenshots are shown smaller below.

### Android screenshots (`img/android/`)

<table>
  <tr>
    <th>A — BlueStacks Air onboarding</th>
    <th>B — Routines screen</th>
    <th>C — BlueStacks Air monitoring setup</th>
  </tr>
  <tr>
    <td><img src="img/android/A.png" alt="Sleep & Routine Tracker onboarding in BlueStacks Air" width="220"></td>
    <td><img src="img/android/B.png" alt="Routines screen supplied in the Android screenshot folder" width="220"></td>
    <td><img src="img/android/C.png" alt="Sleep monitoring preference and unavailable native monitoring notice in BlueStacks Air" width="220"></td>
  </tr>
</table>

> Image B is stored in `img/android/`, but its visible simulator frame identifies an iPhone 17 running iOS 26.5. It is shown as supplied and is not evidence of an Android device capture.

### iOS screenshots (`img/ios/`)

<table>
  <tr>
    <th>Onboarding</th>
    <th>Sleep</th>
    <th>Routines</th>
  </tr>
  <tr>
    <td><img src="img/ios/iosappopendfirstpage.png" alt="iOS onboarding first page" width="220"></td>
    <td><img src="img/ios/sleeppage.png" alt="iOS Sleep tab" width="220"></td>
    <td><img src="img/ios/routinepage.png" alt="iOS Routines tab" width="220"></td>
  </tr>
  <tr>
    <th>Local profile</th>
    <th>Monitoring setup</th>
    <th></th>
  </tr>
  <tr>
    <td><img src="img/ios/userpage.png" alt="iOS local profile screen" width="220"></td>
    <td><img src="img/ios/enablepage.png" alt="iOS monitoring setup screen" width="220"></td>
    <td></td>
  </tr>
</table>

For future Android captures, add genuine device or emulator screenshots to [`screenshots/android/`](screenshots/android/) and include them in this section. No placeholder image is presented as an Android screenshot.

## Implemented functionality

### Onboarding and navigation

- Three onboarding pages introduce sleep estimates, routines, and the local-first privacy approach.
- The bottom navigation changes between Today, Sleep, Routines, and Insights.
- Sleep and Insights currently show clear not-yet-available information rather than fabricated records.

### Habits and history

- Default example habits are created locally on first launch.
- Add and archive habits from the Routines tab.
- Mark a habit complete or incomplete for the current local calendar date on Today.
- Open a habit's history to see completed dates.
- Habit history and profile data remain on the device in the local database.

### Local profile

- Edit and save a display name on the device.
- No remote account, login, or cloud synchronization is currently provided.

### Monitoring preference

- Open Sleep setup from the dashboard and toggle the monitoring preference.
- The preference is stored locally. Turning it on does **not** start background monitoring, request native permissions, collect sensor data, or estimate sleep.

## Architecture and project layout

The project uses a feature-oriented Flutter structure with shared app infrastructure:

```text
lib/
  app.dart
  main.dart
  core/
    database/
      app_database.dart
      app_database.g.dart
    navigation/
    providers.dart
    theme/
  features/
    dashboard/presentation/
    monitoring/presentation/
    onboarding/presentation/
    profile/presentation/
android/
  app/src/main/kotlin/
ios/
  Runner/
test/
integration_test/
screenshots/
  android/
```

### State and navigation

- **Riverpod** provides app-level state and database access.
- **GoRouter** handles onboarding, dashboard, monitoring setup, and local profile routes.
- The dashboard tabs use a Flutter `IndexedStack`.

### Local database

Drift manages a local SQLite database. The current schema includes:

- `Profiles` — local display name.
- `DailyHabits` — habit title, icon identifier, active/archive state, creation time.
- `HabitLogs` — completion state for a habit on a date, unique per habit and date.
- `AppSettings` — local monitoring preference.

Sleep sessions, sensor events, and analytics tables are not part of the current schema.

## Technology stack

| Technology | Use |
|---|---|
| Flutter / Dart | Shared mobile app |
| Material UI / Material 3 | UI components and styling |
| Riverpod | State management |
| GoRouter | Navigation |
| Drift / SQLite | Offline local persistence |
| Kotlin | Android host project scaffold; monitoring integration is not implemented |
| Swift | iOS host project scaffold; HealthKit/Core Motion integration is not implemented |
| Xcode / iOS Simulator | iOS builds and simulator testing |
| Android SDK / Gradle | Android builds |

The package versions are declared in [`pubspec.yaml`](pubspec.yaml); `pubspec.lock` records the resolved versions.

### Verified development environment

The development environment used for this project includes Flutter 3.50.1, Dart 3.14.0, Android SDK Platform 36 / Build Tools 36.0.0, Java 26, Xcode 26.6, and CocoaPods 1.17.0. These are the versions available in the original development workspace; other compatible versions may work.

### App identifiers

- Android application ID: `com.ghaith.sleep_routine_tracker`
- iOS bundle identifier: `com.ghaith.sleepRoutineTracker`
- Current app version: `1.0.0+1`

## Development setup

### Requirements

- macOS
- Flutter SDK and Dart SDK
- Xcode and CocoaPods for iOS development
- Android SDK and Java for Android development
- A physical device or simulator/emulator for device-specific testing

The project has been developed with Flutter 3.50.1 and Dart 3.14.0. Use the versions installed on your machine and check compatibility with `flutter doctor -v`.

### Get started

```bash
cd sleep_routine_tracker
flutter doctor -v
flutter pub get
flutter devices
flutter run -d <device-id>
```

For an iOS simulator, open the Simulator app first:

```bash
open -a Simulator
flutter devices
flutter run -d <ios-simulator-id>
```

### Useful development commands

```bash
dart format .
flutter analyze
flutter test
flutter test integration_test/app_test.dart -d <ios-simulator-id>
```

After changing Drift table definitions, regenerate database code:

```bash
dart run build_runner build
```

Generated Drift code is committed with the source. Do not edit `app_database.g.dart` by hand.

## Builds and installation

### Android APK

Build a release APK:

```bash
flutter build apk --release
```

Output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Install on a connected Android device with:

```bash
flutter install -d <android-device-id>
```

The APK previously built in this workspace was signed with the default Android debug key for testing. It is not a Play Store release. Rebuild after source changes before testing the newest code.

### iOS

Run on an iOS simulator:

```bash
flutter run -d <ios-simulator-id>
```

For a signed device IPA, configure an Apple Developer team and provisioning in Xcode, then build with signing enabled:

```bash
flutter build ipa --release
```

An unsigned local archive can be built with:

```bash
flutter build ios --release --no-codesign
```

The workspace also contains `SleepRoutineTracker-unsigned.ipa`, a locally packaged unsigned build. An unsigned IPA cannot be installed directly on a regular iPhone; device installation requires valid signing and provisioning. Rebuild it after source changes.

## Testing status

The checked-in widget tests cover:

- Initial onboarding content.
- Switching between the four dashboard tabs.

Run:

```bash
flutter analyze
flutter test
```

Integration test source is in `integration_test/app_test.dart` and covers the onboarding-to-dashboard flow. Run it on a supported simulator/device with the command in Development Setup.

Passing UI tests do not validate native background monitoring, sensor data, permissions, battery use, or behavior on real Android/iOS devices. Those features have not been implemented.

## Privacy and platform limitations

- Current profile, habits, habit history, and monitoring preference use local SQLite storage.
- The app currently has no backend, login, or cloud sync.
- It does not collect message content.
- No motion, screen-state, app-usage, HealthKit, or sensor monitoring is currently active.
- The monitoring switch only records the user's local preference.
- Android background execution and Usage Access require platform-specific implementation and explicit user authorization. Device vendors may apply additional background restrictions.
- Ordinary iOS apps cannot continuously observe all screen unlocks or unrestricted app usage. HealthKit/Core Motion data would require separate native implementation and user permission.
- Any future sleep duration or onset must be presented as an estimate unless supplied by an appropriate authorized external sleep-data source.

## Roadmap

### Planned

- Sleep session model, manual sleep entry, confirmation, and editing.
- Sleep history and database-backed sleep metrics.
- Android permission explanations and supported native monitoring.
- iOS HealthKit/Core Motion integrations where supported and authorized.
- Notification preferences and local reminders.
- Analytics based only on real saved records.
- Physical-device testing, privacy review, and release signing.

## Author

**Ghaith Riabi**  
GitHub: [@ghaithrb](https://github.com/ghaithrb)

## License and third-party notices

The original project is **proprietary, all rights reserved**. See [`LICENCE`](LICENCE) and [`COPYRIGHT`](COPYRIGHT). Third-party dependencies and assets remain under their respective licenses; see [`NOTICE`](NOTICE) and the licenses supplied by those projects.

---

Sleep estimates are for wellness and routine awareness only. This application is not a medical device and does not diagnose, treat, or prevent any condition.
