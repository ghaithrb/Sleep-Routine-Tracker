# Flutter Development Guide

```{=html}
<p align="center">
```
`<img src="https://storage.googleapis.com/cms-storage-bucket/4fd3c2c7a9c7f5e6f8a3.svg" width="100" alt="Flutter logo">`{=html}
```{=html}
</p>
```
```{=html}
<p align="center">
```
`<strong>`{=html}Practical Flutter & Dart
Reference`</strong>`{=html}`<br>`{=html} Setup • Development • Testing •
Debugging • Build
```{=html}
</p>
```
```{=html}
<p align="center">
```
`<img src="https://img.shields.io/badge/Framework-Flutter-02569B?logo=flutter" alt="Flutter">`{=html}
`<img src="https://img.shields.io/badge/Language-Dart-0175C2?logo=dart" alt="Dart">`{=html}
`<img src="https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-success" alt="Platforms">`{=html}
```{=html}
</p>
```
A practical reference for installing Flutter, creating applications,
managing dependencies, running tests, debugging, and building releases.

------------------------------------------------------------------------

## Table of Contents

-   [1. What is Flutter?](#1-what-is-flutter)
-   [2. How Flutter Works](#2-how-flutter-works)
-   [3. Installation and Setup](#3-installation-and-setup)
-   [4. Create a Project](#4-create-a-project)
-   [5. Project Structure](#5-project-structure)
-   [6. Essential Flutter Commands](#6-essential-flutter-commands)
-   [7. Dart Commands](#7-dart-commands)
-   [8. Dependencies and Packages](#8-dependencies-and-packages)
-   [9. Testing](#9-testing)
-   [10. Code Quality](#10-code-quality)
-   [11. Debugging and Devices](#11-debugging-and-devices)
-   [12. Build and Release](#12-build-and-release)
-   [13. Performance and DevTools](#13-performance-and-devtools)
-   [14. Useful Resources](#14-useful-resources)

## 1. What is Flutter?

[Flutter](https://flutter.dev/) is an open-source UI framework developed
by Google. It is used to build applications for multiple platforms from
a shared codebase.

### Supported platforms

-   Android
-   iOS
-   Web
-   Windows
-   macOS
-   Linux

### Main technologies

  Technology    Purpose
  ------------- ----------------------------------------------
  Flutter SDK   Framework, tools, and command-line interface
  Dart          Programming language used by Flutter
  Material      Google's design system and widgets
  Cupertino     iOS-style widgets
  Pub           Dart and Flutter package manager

## 2. How Flutter Works

Flutter uses a **widget-based** approach: the user interface is composed
of widgets, from small elements such as text and buttons to complete
screens and application layouts.

Common widgets:

  Widget             Purpose
  ------------------ ---------------------------------------------------
  `MaterialApp`      Configures a Material Design application
  `CupertinoApp`     Configures an iOS-style application
  `Scaffold`         Provides the basic visual page structure
  `AppBar`           Top application bar
  `Container`        A box for layout, sizing, decoration, and spacing
  `Row`              Arranges children horizontally
  `Column`           Arranges children vertically
  `Stack`            Places widgets on top of each other
  `ListView`         Displays a scrollable list
  `Text`             Displays text
  `Image`            Displays an image
  `TextField`        Accepts text input
  `ElevatedButton`   Displays an elevated button
  `Navigator`        Manages navigation between screens

### Minimal Flutter application

``` dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Hello Flutter'),
        ),
        body: const Center(
          child: Text('My first Flutter application'),
        ),
      ),
    );
  }
}
```

## 3. Installation and Setup

Install the Flutter SDK by following the official instructions for your
operating system:

-   [Flutter installation
    guide](https://docs.flutter.dev/get-started/install)
-   [Set up an editor](https://docs.flutter.dev/tools)
-   [Android
    setup](https://docs.flutter.dev/platform-integration/android/setup)
-   [iOS setup](https://docs.flutter.dev/platform-integration/ios/setup)

### Verify the installation

``` bash
flutter doctor
flutter doctor -v
flutter --version
dart --version
```

`flutter doctor` checks your development environment and reports missing
dependencies.

### Android setup

Install Android Studio, the Android SDK, and at least one emulator. Then
run:

``` bash
flutter doctor --android-licenses
flutter emulators
flutter devices
```

### iOS setup (macOS only)

Install Xcode and its command-line tools. Then run:

``` bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
flutter doctor
```

For iOS Simulator:

``` bash
open -a Simulator
flutter devices
```

> **Note:** Building and signing iOS applications requires macOS and
> Xcode. Windows and Linux builds require their respective platform
> toolchains.

## 4. Create a Project

Create a new Flutter application:

``` bash
flutter create my_app
cd my_app
```

Create a project with a specific reverse-domain organization:

``` bash
flutter create --org com.example my_app
```

Create a project for selected platforms:

``` bash
flutter create --platforms=android,ios,web my_app
```

Open the current folder in Visual Studio Code (if the `code` command is
installed):

``` bash
code .
```

Run the application:

``` bash
flutter run
```

## 5. Project Structure

A typical Flutter project looks like this:

``` text
my_app/
├── android/              # Android-specific project files
├── ios/                  # iOS-specific project files
├── web/                  # Web entry point and configuration
├── windows/              # Windows runner
├── macos/                # macOS runner
├── linux/                # Linux runner
├── lib/                  # Main Dart application code
│   └── main.dart
├── test/                 # Unit and widget tests
├── integration_test/     # End-to-end integration tests (if added)
├── assets/               # Images, fonts, and other assets (if configured)
├── pubspec.yaml          # Project metadata and dependencies
├── pubspec.lock          # Resolved dependency versions
├── analysis_options.yaml # Dart analyzer configuration
└── README.md
```

The exact folders depend on which platforms and features are enabled.

## 6. Essential Flutter Commands

### Project and SDK information

``` bash
flutter --help
flutter --version
flutter doctor
flutter doctor -v
flutter channel
flutter upgrade
```

### Project management

``` bash
flutter create my_app
flutter pub get
flutter clean
flutter pub cache repair
flutter precache
```

### Run the application

``` bash
flutter run
flutter run --debug
flutter run --profile
flutter run --release
flutter run -d chrome
```

List connected devices first:

``` bash
flutter devices
```

Run on a specific device using its ID:

``` bash
flutter run -d <device_id>
```

### Hot reload and hot restart

While `flutter run` is active in the terminal:

  Key   Action
  ----- -------------------------------------
  `r`   Hot reload
  `R`   Hot restart
  `h`   Show available interactive commands
  `q`   Quit the application

Hot reload applies many code changes without restarting the application.
Hot restart restarts the Dart application and resets its in-memory
state.

## 7. Dart Commands

Dart is included with the Flutter SDK. You generally do not need to
install it separately when using Flutter.

### Formatting

``` bash
dart format .
dart format lib/
dart format --output=none --set-exit-if-changed .
```

### Static analysis and fixes

``` bash
dart analyze
dart fix --dry-run
dart fix --apply
```

### Documentation

``` bash
dart doc
```

## 8. Dependencies and Packages

Flutter uses **Pub** to manage packages. Search for packages at
[pub.dev](https://pub.dev/).

### Add dependencies

``` bash
flutter pub add http
flutter pub add provider
flutter pub add shared_preferences
```

### Add development dependencies

``` bash
flutter pub add --dev flutter_lints
flutter pub add --dev mockito
```

### Remove a dependency

``` bash
flutter pub remove package_name
```

### Inspect and update dependencies

``` bash
flutter pub get
flutter pub upgrade
flutter pub upgrade --major-versions
flutter pub outdated
flutter pub deps
```

> Review package maintenance, compatibility, popularity, and license
> information before adding a dependency.

## 9. Testing

Flutter supports different testing levels.

### Unit tests

Test individual functions, classes, and business logic:

``` bash
flutter test
flutter test test/unit/
flutter test test/unit/example_test.dart
```

### Widget tests

Test widgets, rendering, and user interactions:

``` bash
flutter test test/widget/
flutter test test/widget/widget_test.dart
```

### Integration tests

Integration tests verify complete application flows on a target device
or emulator. Add the SDK integration test package to `dev_dependencies`
in `pubspec.yaml`:

``` yaml
dev_dependencies:
  integration_test:
    sdk: flutter
```

Then run:

``` bash
flutter test integration_test/
```

### Run selected tests

``` bash
flutter test --name "test description"
flutter test --plain-name "exact test description"
flutter test --reporter expanded
```

### Code coverage

``` bash
flutter test --coverage
```

Coverage output is typically written to:

``` text
coverage/lcov.info
```

Coverage generation does not automatically mean that a project has
achieved a particular quality level; review the report to understand
which code is tested.

## 10. Code Quality

Before committing changes, run:

``` bash
dart format .
flutter analyze
flutter test
```

Check formatting without modifying files:

``` bash
dart format --output=none --set-exit-if-changed .
```

Apply supported automated fixes after reviewing them:

``` bash
dart fix --dry-run
dart fix --apply
```

## 11. Debugging and Devices

### Device and emulator commands

``` bash
flutter devices
flutter emulators
flutter emulators --launch <emulator_id>
```

### Install and attach

``` bash
flutter install
flutter attach
```

### Logs and screenshots

``` bash
flutter logs
flutter screenshot
```

Some commands require a connected device or a running application. Use
`flutter <command> --help` to see command-specific options.

## 12. Build and Release

Build commands depend on the target platform and its installed
toolchain.

### Android APK

``` bash
flutter build apk
```

Build separate APKs for supported CPU architectures:

``` bash
flutter build apk --split-per-abi
```

### Android App Bundle

``` bash
flutter build appbundle
```

### iOS

``` bash
flutter build ios
```

### Web

``` bash
flutter build web
```

### Windows

``` bash
flutter build windows
```

### macOS

``` bash
flutter build macos
```

### Linux

``` bash
flutter build linux
```

Build outputs are generally placed in the `build/` directory. Store
signing keys and credentials securely; never commit private signing keys
or secrets to a public repository.

## 13. Performance and DevTools

Flutter DevTools helps inspect and debug application performance.

Start DevTools:

``` bash
flutter pub global activate devtools
flutter pub global run devtools
```

You can also use the DevTools link provided by Flutter when running or
debugging an application.

Useful areas include:

-   Flutter Inspector and widget tree
-   CPU profiler
-   Memory profiler
-   Network profiling (where supported)
-   Performance timeline
-   Debugging and logging

Documentation: [Flutter
DevTools](https://docs.flutter.dev/tools/devtools).

## 14. Useful Resources

  ------------------------------------------------------------------------------------
  Resource                            Link
  ----------------------------------- ------------------------------------------------
  Flutter documentation               https://docs.flutter.dev/

  Dart documentation                  https://dart.dev/

  Flutter API reference               https://api.flutter.dev/

  Dart packages                       https://pub.dev/

  Flutter GitHub repository           https://github.com/flutter/flutter

  Flutter cookbook                    https://docs.flutter.dev/cookbook

  Flutter testing                     https://docs.flutter.dev/testing

  Flutter CLI reference               https://docs.flutter.dev/reference/flutter-cli
  ------------------------------------------------------------------------------------

------------------------------------------------------------------------

## Author

**Ghaith Riabi**

-   GitHub: [ghaithrb](https://github.com/ghaithrb)
-   LinkedIn: [Ghaith
    Riabi](https://www.linkedin.com/in/riabi-ghaith-2a1b09316/)
-   Portfolio:
    [ghaith-riabi-cyber.netlify.app](https://ghaith-riabi-cyber.netlify.app/)

------------------------------------------------------------------------

```{=html}
<p align="center">
```
`<strong>`{=html}Flutter Development
Guide`</strong>`{=html}`<br>`{=html} A practical reference for learning
and building cross-platform applications.
```{=html}
</p>
```
