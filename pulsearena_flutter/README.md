# PulseArena Flutter

The app connects to the Serverpod room endpoint using the generated
`pulsearena_client` package. The default API is
`https://pulsearena.api.serverpod.space/`.

## Run

From the repository root, run:

```cmd
flutter pub get
cd pulsearena_flutter
flutter run -d chrome
```

For a phone, use `flutter devices` and replace `chrome` with the device ID.
To target another Serverpod instance, pass
`--dart-define=SERVER_URL=https://your-api.example/` to `flutter run` or
`flutter build`. The URL must be the Serverpod API URL.

## Multiplayer demo

1. On the host device, choose **Create room**. Edit the sample questions or
   add questions, then create the room.
2. On another device, choose **Join room**, enter the five-character code
   and a name, or scan the host's QR code.
3. Start the quiz on the host. Players answer on their own devices. The
   leaderboard updates from server state.
4. End each question and start the next one on the host. Start a pulse
   prompt to collect emoji reactions, or finish the room.

The server stores scores and reactions in PostgreSQL and enforces answer
timing. The app subscribes to `watchRoom` and fetches a fresh snapshot after
events, on app resume and periodically as a fallback. It retries a disconnected
stream. Host and player tokens remain in memory on their respective devices.
Closing the app loses those tokens, so a new room or player may be needed.

## Tests

```cmd
flutter test
```

The normal suite uses a fake API. An optional live test creates and finishes
one room in the configured cloud database.

```cmd
flutter test test/cloud_smoke_test.dart --dart-define=CLOUD_SMOKE=true
```

Use `SERVER_URL` as another Dart define to test a different deployment.
The live test requires network access and leaves the finished test room in
the database.

## Source layout

- `lib/arena_session.dart` manages the generated client, room credentials,
  subscriptions and synchronization.
- `lib/arena_screens.dart` contains the active host, join, lobby, quiz,
  leaderboard and pulse flow.
- Older demo and profile screens remain in the repository as reference
  material. The active flow uses Serverpod directly.
