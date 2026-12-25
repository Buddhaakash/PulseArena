# PulseArena Flutter

PulseArena is an interactive quiz application built with Flutter. It allows hosts and students to participate in quizzes, track scores, and interact through live polls.

## Features

- Host and join quiz rooms
- Join rooms using room codes or QR codes
- Timed multiple-choice questions
- Instant answer feedback and explanations
- Leaderboards and personal scores
- Live polls and mood checks
- Student profiles
- Host controls for pausing and resuming quizzes
- Demo mode for offline, single-device testing
- Dark theme with purple accents

## Technologies

- Flutter
- Dart
- HTTP
- Mobile Scanner
- QR Flutter
- Serverpod

## Requirements

- Flutter 3.44.4 or compatible
- Dart 3.12.2 or compatible
- Git
- Android Studio or VS Code

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/Buddhaakash/PulseArena.git
cd PulseArena
```

### 2. Open the Flutter project

```bash
cd pulsearena_flutter
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the application

```bash
flutter run
```

For Chrome:

```bash
flutter run -d chrome
```

## Demo Mode

Select **Demo** on the connection screen to explore the application without a running server.

Demo mode uses a local backend and supports single-device testing.

## Server Mode

Select **Server** on the connection screen and enter the URL of a compatible backend.

For an Android emulator connecting to a local server, the default URL is

```text
http://10.0.2.2:8080
```

For a physical device, use the computer's local network IP address.

## Project Structure

```text
pulsearena_flutter/
├── android/
├── ios/
├── assets/
├── lib/
│   ├── main.dart
│   ├── client.dart
│   ├── protocol.dart
│   ├── demo_backend.dart
│   ├── theme.dart
│   ├── session_provider.dart
│   ├── home_screen.dart
│   ├── join_room_screen.dart
│   ├── host_view_screen.dart
│   ├── quiz_question_view.dart
│   ├── leaderboard_screen.dart
│   ├── pulse_mode_screen.dart
│   └── widgets.dart
├── test/
│   └── widget_test.dart
├── web/
├── pubspec.yaml
└── README.md
```

## Testing

Run static analysis

```bash
flutter analyze
```

Run automated tests

```bash
flutter test
```

## Build APK

```bash
flutter build apk --release
```

The generated APK will be available at

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Troubleshooting

### Flutter command not found

Ensure Flutter is installed and its `bin` directory is included in your system PATH.

```bash
flutter doctor
```

### Missing dependencies

```bash
flutter pub get
```

### Build errors

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
```

### Incorrect imports

Flutter Material widgets use

```dart
import 'package:flutter/material.dart';
```

Ensure relative imports match the actual file locations under `lib/`.

## Contributing

1. Create a new branch.
2. Make your changes.
3. Run Flutter analysis and tests.
4. Commit your changes.
5. Submit a pull request.

## Repository

[PulseArena on GitHub](https://github.com/Buddhaakash/PulseArena)
