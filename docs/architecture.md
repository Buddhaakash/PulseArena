# Architecture and database

## Components

| Component | Location | Responsibility |
|---|---|---|
| Flutter frontend | `pulsearena_flutter/` | Renders the home, join, host setup, lobby, quiz, pulse, leaderboard, profile and settings screens. |
| Generated client | `pulsearena_client/` | Provides typed Dart methods and models for communicating with Serverpod. |
| Serverpod backend | `pulsearena_server/` | Validates room actions, calculates scores, persists game state and publishes room events. |
| PostgreSQL | `pulsearena_server/migrations/` | Stores rooms, players, questions, answers and pulse votes. Serverpod applies the schema migrations. |
| Cloud hosting | `pulsearena_server/scloud.yaml` | Links the project to Serverpod Cloud and runs generation and the Flutter web build before deployment. |
| Automation | `.github/workflows/` | Runs formatting, analysis and tests. The Cloud deployment workflow is manually triggered. |

## Request flow

```text
Phone / browser (Flutter)
        |
        | typed calls and room stream
        v
Generated Dart client -> Serverpod RoomEndpoint
                              |
                              | ORM reads and writes
                              v
                          PostgreSQL

Serverpod session messages -> room stream -> connected clients
```

1. The host creates a room and receives a private host token.
2. Players join using the room code and receive their own private player tokens.
3. The Flutter session subscribes to `watchRoom` and fetches `getRoomState` for the current snapshot.
4. A server action updates the database and broadcasts a room event. Clients refresh their view from the latest state.
5. The server checks the question time limit and calculates points when a player answers.

Tokens are held by the corresponding client session. The public room state does not expose private tokens or unrevealed answer keys.

## Room API

| Endpoint | Purpose |
|---|---|
| `createRoom` | Creates a room and returns its code and host token. |
| `joinRoom` | Adds a player and returns a player token. |
| `addQuestions` | Sets the lobby's quiz questions using the host token. |
| `startQuiz`, `startQuestion`, `endQuestion` | Control quiz progression. |
| `submitAnswer` | Validates and scores a player's answer on the server. |
| `getLeaderboard` | Returns players in score order. |
| `startPulse`, `sendPulse` | Start a reaction prompt and record player reactions. |
| `endRoom` | Finishes the room. |
| `getRoomState`, `watchRoom` | Fetch a snapshot and subscribe to room events. |

Room events include player joins, quiz and question changes, score updates, pulse changes and room completion. The client also refreshes periodically to recover from missed events.

## Database tables

The source models are in `pulsearena_server/lib/src/arena/*.spy.yaml`. The generated Dart models are in `pulsearena_server/lib/src/generated/`.

| Table | Stored information |
|---|---|
| `room` | Room code, status, host token and current game state |
| `player` | Room membership, display name, score and private session token |
| `quiz_question` | Room, question order, prompt, options, correct index and duration |
| `answer` | Player, question index, choice, correctness, points and answer time |
| `pulse_vote` | Player's current emoji reaction in a room |

Migrations live in `pulsearena_server/migrations/`. When changing a model, regenerate the protocol and create and review a migration before deploying.

Student profile details and feedback preferences use Flutter's local preferences storage. They remain on the current device or browser and are not stored in the game database.

## Source map

- `pulsearena_flutter/lib/main.dart` starts the app.
- `pulsearena_flutter/lib/arena_screens.dart` contains the active room flow.
- `pulsearena_flutter/lib/arena_session.dart` manages the live client session and reconnection.
- `pulsearena_flutter/lib/profile_screen.dart`, `edit_profile_screen.dart` and `settings_screen.dart` provide profile and settings navigation.
- `pulsearena_flutter/lib/local_profile_store.dart` stores student details locally.
- `pulsearena_server/lib/src/arena/room_endpoint.dart` implements room actions and streams.
- `pulsearena_server/lib/src/arena/game_rules.dart` contains scoring and timing rules.
- `pulsearena_server/lib/server.dart` starts Serverpod and serves the Flutter web build when present.
- `pulsearena_server/test/` covers game rules and server integration. `pulsearena_flutter/test/` covers the UI and an opt-in Cloud smoke test.

Some older Flutter screens and the demo backend remain in `pulsearena_flutter/lib/` for reference. The app entry point uses `ArenaRoot` and `ServerpodArenaApi` for the live room flow.

## Scoring

An incorrect answer earns zero points. A correct answer earns `max(100, 1000 - elapsedMs ~/ 20)` points, where elapsed time is measured by the server. The server rejects answers outside the question's time limit and records at most one answer per player per question.
