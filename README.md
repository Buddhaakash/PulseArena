# PulseArena

**Many phones. One room. One pulse.**

PulseArena is a real-time quiz and reaction app for people sharing a classroom, event, or meeting. A host creates a room, players join by code or QR, and everyone sees room updates as the session progresses.

Built for the **01 · Here, Together** challenge.

## Open the project

- **Live project:** [https://pulsearena.serverpod.space/](https://pulsearena.serverpod.space/)
- [Serverpod API](https://pulsearena.api.serverpod.space/)
- [GitHub repository](https://github.com/Buddhaakash/PulseArena)
- Serverpod Cloud project ID: `pulsearena`

## Features

- Create a room with editable quiz questions.
- Join with a five-character code or scan a QR code.
- See players and scores update through Serverpod streams.
- Answer timed questions with points calculated on the server.
- Switch to Pulse mode and share emoji reactions.
- View the final leaderboard.
- Edit student details and answer feedback settings. These preferences are stored on the current device or browser.

## How to demo

1. Open the web app on two or more devices.
2. On the host device, select **Create room**, review the questions, and create the room.
3. On each player device, select **Join room** and enter the code or scan the QR.
4. Start the quiz and submit answers. Watch the lobby and leaderboard update across devices.
5. Start Pulse mode and send reactions. Finish the room to show the final ranking.

The [pitch and demo script](docs/pitch-and-demo.md) and [leader runbook](docs/leader-runbook.md) are available for the presentation.

## Project structure

```text
PulseArena/
├── pulsearena_flutter/           # Frontend — Flutter web and mobile UI
│   ├── lib/
│   │   ├── main.dart             # App entry point
│   │   ├── arena_screens.dart    # Active room, quiz, and pulse screens
│   │   ├── arena_session.dart    # Serverpod client, streams, and room state
│   │   ├── profile_screen.dart   # Student information
│   │   ├── settings_screen.dart  # App settings
│   │   └── local_profile_store.dart
│   └── test/                     # Flutter widget and opt-in cloud tests
├── pulsearena_client/            # Generated Dart client and protocol types
│   └── lib/src/protocol/
├── pulsearena_server/            # Backend and database integration
│   ├── bin/main.dart             # Server entry point
│   ├── lib/server.dart           # Server and web route configuration
│   ├── lib/src/arena/            # Room endpoint, game rules, and model definitions
│   ├── lib/src/generated/        # Generated Serverpod code
│   ├── migrations/               # PostgreSQL schema migrations
│   ├── config/                   # Server run-mode configuration
│   ├── test/                     # Unit and integration tests
│   └── scloud.yaml               # Cloud deployment hooks
├── docs/                         # Architecture, runbook, and pitch
├── .github/workflows/            # CI and manual deployment workflow
├── pubspec.yaml                  # Dart workspace
└── pubspec.lock                  # Shared dependency lockfile
```

See [Architecture and database](docs/architecture.md) for the request flow, tables, and source map. The package directory names follow Serverpod's workspace layout.

## Technology

| Layer | Technology |
|---|---|
| Frontend | Flutter and Dart |
| Backend | Serverpod and Dart |
| Real-time updates | Serverpod streaming endpoints and session messages |
| Database | PostgreSQL through Serverpod ORM |
| Client | Generated Serverpod Dart client |
| QR | `qr_flutter` and `mobile_scanner` |
| Hosting | Serverpod Cloud |
| CI | GitHub Actions |

## Local setup

Install Flutter, Dart, and the Serverpod CLI. The project pins its Serverpod version in the package manifests.

```bash
dart install serverpod_cli@4.2.0
dart install serverpod_cloud_cli@1.7.0
flutter pub get
```

For a local server, run the following from the repository root. Serverpod's development configuration uses embedded PostgreSQL. Set up local database credentials as described in the [Serverpod documentation](https://docs.serverpod.dev/get-started/installation) if your installation requires them.

```bash
cd pulsearena_server
serverpod generate
serverpod start
```

In another terminal, start the frontend against the local API.

```bash
cd pulsearena_flutter
flutter run -d chrome --dart-define=SERVER_URL=http://localhost:8080/
```

The default API URL is the live Cloud endpoint. For a physical phone using a local server, supply a reachable LAN address and ensure the server is accessible on that network. Never commit passwords or tokens.

## Tests

Run from the repository root after installing dependencies.

```bash
cd pulsearena_flutter
flutter test --no-pub
```

For backend tests, start from the repository root and run

```bash
cd pulsearena_server
dart test
```

Backend integration tests require the Serverpod test database configuration. The optional `cloud_smoke_test.dart` creates and finishes a room against the configured API when run with `--dart-define=CLOUD_SMOKE=true`.

## Deploy

From the repository root, install dependencies, then deploy from the server package.

```bash
flutter pub get
cd pulsearena_server
scloud auth login
scloud deploy --wet-run
scloud deploy
```

The pre-deploy hooks generate the protocol and build Flutter web into `web/app`. The wet run checks packaging without publishing. The project is linked to `pulsearena` in `scloud.yaml`. Use the [Serverpod Cloud deployment guide](https://docs.serverpod.dev/cloud/concepts/deployments) for account and deployment details.

## Submission checklist

- [x] Two-device live demo tested
- [x] Cloud website and API deployed
- [x] GitHub CI checks passed
- [ ] Attach the demo recording and presentation
- [ ] Submit the repository URL, live URL, and Cloud project ID

## Team

| Name | Role |
|---|---|
| Akash | Team lead, DevOps, testing and pitch |
| Shanawaz | Backend, Serverpod endpoints and streams |
| Kaushik | Game logic and database |
| Ibrahim | Flutter UI, join, lobby and questions |
| Ibrahim | Flutter UI, leaderboard, pulse and host view |

## License

No license file is currently included in the repository.
