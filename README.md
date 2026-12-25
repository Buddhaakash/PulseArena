# 🎯 PulseArena

> **Many phones. One room. One pulse.**

PulseArena turns every phone in a room into a live buzzer, voting pad and scoreboard. A host opens a room, everyone scans a QR code to join, and the whole crowd plays quizzes and reacts to live polls together, in real time.

> **Current status:** The Flutter app connects to the Serverpod room, quiz, scoring, pulse and streaming backend. Physical-device testing remains part of demo preparation.

Built for the **"01 · Here, Together"** challenge: *many phones, one shared experience in the same place.*

![Flutter](https://img.shields.io/badge/Flutter-Mobile-02569B?logo=flutter)
![Serverpod](https://img.shields.io/badge/Backend-Serverpod-blue)
![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-336791?logo=postgresql)
![Status](https://img.shields.io/badge/Status-Hackathon%20Build-orange)

---

## 📌 Table of Contents

1. [Problem Statement](#-problem-statement)
2. [Our Solution](#-our-solution)
3. [Key Features](#-key-features)
4. [Demo Flow](#-demo-flow)
5. [Tech Stack](#-tech-stack)
6. [System Architecture](#-system-architecture)
7. [Data Models](#-data-models)
8. [API / Endpoints](#-api--endpoints)
9. [Real-Time Event Types](#-real-time-event-types)
10. [Scoring Logic](#-scoring-logic)
11. [App Screens](#-app-screens)
12. [Project Structure](#-project-structure)
13. [Getting Started](#-getting-started)
14. [Deploying to Serverpod Cloud](#-deploying-to-serverpod-cloud)
15. [Testing](#-testing)
16. [Use Cases](#-use-cases)
17. [Roadmap](#-roadmap)
18. [Team](#-team)
19. [Hackathon Submission Checklist](#-hackathon-submission-checklist)
20. [License](#-license)

---

## ❓ Problem Statement

Most "group" apps are really chat apps with extra steps. In a classroom, college fest, conference or team event, people are **physically in the same place** but their phones are isolated from each other. Existing tools (quiz apps, polling tools) are often heavy to set up, need logins, or feel disconnected from the room.

## 💡 Our Solution

**PulseArena** is a lightweight, join-in-seconds real-time room. One host, many phones, one shared state. When any person acts (answers a question, sends a reaction), **every other screen in the room changes instantly**.

There are two modes inside every room:

| Mode | What happens |
|---|---|
| 🧠 **Quiz Mode** | Live questions with a countdown. Faster correct answers earn more points. A leaderboard updates live. |
| 🔥 **Pulse Mode** | Live polls and emoji reactions. The host screen shows the crowd's mood as a live meter or chart. |

---

## ✨ Key Features

- 📱 **Join in seconds** with a 5-character room code or by scanning a QR code
- 🔄 **True real-time sync** across all devices using Serverpod streams
- 🏆 **Live leaderboard** with animated rank changes
- ⏱️ **Speed-based scoring** that rewards quick, correct answers
- 🔥 **Pulse reactions** (👍 🔥 😴 ❓) shown as a live crowd meter
- 🖥️ **Host / projector view** designed for a big screen
- 👥 **Live lobby** showing players as they join
- ☁️ **Deployed on Serverpod Cloud** with a public, testable backend
- 🚫 **No sign-up needed**: just enter a name and play

---

## 🎬 Demo Flow

1. Host taps **Create Room**. A big QR code and room code appear on the host screen.
2. 3+ phones scan the QR code, enter a nickname and appear in the **live lobby**.
3. Host starts **Quiz Mode**. A question appears on all phones with a countdown.
4. Players tap an answer. The **leaderboard moves live** as scores come in.
5. Host switches to **Pulse Mode**. Everyone taps reactions and the crowd meter jumps in real time.
6. Final **winner screen** with confetti 🎉

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Mobile app | **Flutter** (Dart) |
| Backend | **Serverpod** (Dart) |
| Real-time | **Serverpod streaming endpoints** and the session message system |
| Database | **PostgreSQL** (via Serverpod ORM and migrations) |
| Deployment | **Serverpod Cloud** |
| State management | `riverpod` (or `provider`) |
| QR | `qr_flutter` (generate), `mobile_scanner` (scan) |
| Charts | `fl_chart` |
| Effects | `confetti` |
| Version control | Git and GitHub |
| Local DB | Serverpod embedded PostgreSQL for development and test (Docker Compose is optional) |

---

## 🏗️ System Architecture

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│  Phone A     │     │  Phone B     │     │  Host Screen │
│  (Flutter)   │     │  (Flutter)   │     │  (Flutter)   │
└──────┬───────┘     └──────┬───────┘     └──────┬───────┘
       │  actions + stream  │                    │
       └────────────┬───────┴────────────────────┘
                    ▼
        ┌───────────────────────────┐
        │   Serverpod Server        │
        │   • RoomEndpoint          │
        │   • Streaming: watchRoom  │
        │   • Message channel       │
        │     "room-<CODE>"         │
        └─────────────┬─────────────┘
                      ▼
              ┌───────────────┐
              │  PostgreSQL   │
              │ rooms, players│
              │ questions...  │
              └───────────────┘
```

**How the real-time loop works:**

1. Every phone opens one stream: `watchRoom(roomCode)`.
2. When someone acts (join, answer, react), the app calls an endpoint.
3. The server updates PostgreSQL and **posts an event** to the channel `room-<CODE>`.
4. Every phone subscribed to that room receives the event instantly and updates its UI.

---

## 🗄️ Data Models

Serverpod model files live under `pulsearena_server/lib/src/arena/`.

| Model | Purpose |
|---|---|
| `Room` | Stores the room code, mode, current question, host token, and timer state. |
| `Player` | Stores a room member, score, and private player token. |
| `QuizQuestion` | Stores quiz prompts, options, answer key, and duration. |
| `Answer` | Stores a player's single answer per question and server-calculated score. |
| `PulseVote` | Stores each player's current reaction so counts survive reconnects. |
| `RoomCredentials`, `PlayerCredentials`, `RoomState`, `PlayerInfo`, `QuizQuestionView`, `QuestionInput`, `AnswerResult` | Public request and response models generated into the Dart client. |
| `RoomEvent` | Typed stream event with a `type` and JSON `payload`. |
| `ArenaException` | Typed error with a stable `code` and user-facing `message`. |

Database rows containing host/player tokens and correct answers are server-only. The public question view never includes the answer key.

---

## 🔌 API / Endpoints

All endpoints live in `RoomEndpoint`.

| Endpoint | Purpose |
|---|---|
| `createRoom()` | Creates a room and returns its code plus the host token |
| `joinRoom(code, name)` | Adds a player to an active room and returns their player token |
| `addQuestions(code, hostToken, questions)` | Replaces the lobby quiz questions |
| `startQuiz(code, hostToken)` | Starts quiz mode from the lobby or pulse mode |
| `startQuestion(code, hostToken, questionIndex)` | Starts a question and broadcasts its public fields |
| `submitAnswer(code, playerToken, choice)` | Records one answer; the server checks the timer and scores it |
| `endQuestion(code, hostToken)` | Closes the active question and reveals the correct option |
| `getLeaderboard(code)` | Returns the players ranked by score |
| `startPulse(code, hostToken, prompt)` | Switches to pulse mode and resets reaction counts |
| `sendPulse(code, playerToken, emoji)` | Saves the player's current reaction and broadcasts counts |
| `endRoom(code, hostToken)` | Finishes the room and broadcasts its final leaderboard |
| `getRoomState(code)` | Returns a snapshot for new or reconnected clients |
| `watchRoom(code)` | Streams typed `RoomEvent`s for the room |

The host token is returned only by `createRoom`; the player token is returned only by `joinRoom`. Keep each token on its corresponding device and pass it to later host/player actions. Subscribe to `watchRoom(code)` and then call `getRoomState(code)` so a client gets both live updates and the current snapshot.

Example client setup:

```dart
import 'dart:convert';

final credentials = await client.room.createRoom();
final eventSubscription = client.room.watchRoom(credentials.code).listen((event) {
  final payload = jsonDecode(event.payload);
  // Update the lobby, question, leaderboard, or pulse view by event.type.
});
final state = await client.room.getRoomState(credentials.code);
```

Call `eventSubscription.cancel()` when leaving the room.

---

## 📡 Real-Time Event Types

| `type` | When it fires | Payload (JSON) |
|---|---|---|
| `playerJoined` | A player joins the lobby | `{ name, playerId }` |
| `quizStarted` | Host starts quiz mode | `{}` |
| `questionStarted` | A new question begins | `{ index, text, options, durationSec }` |
| `scoreUpdate` | Someone answers; scores change | `{ leaderboard: [...] }` |
| `questionEnded` | Host ends the question | `{ index, correctIndex }` |
| `pulseStarted` | Host starts a pulse poll | `{ prompt, counts }` |
| `pulse` | A reaction is sent | `{ emoji, counts: {...} }` |
| `finished` | Session ends | `{ winner, leaderboard }` |

---

## 🧮 Scoring Logic

Faster correct answers earn more points:

```
score = max(100, 1000 - (answerTimeMs / 20))
```

- Wrong answer: **0 points**
- Correct at 0 ms: **1000 points**
- Correct at 10 s: **500 points**
- Minimum for any correct answer: **100 points**

The scoring happens **on the server**, so players cannot cheat from their phones.
Answer time is measured from the server's question start time; clients do not submit a time value. Answers after the configured question duration are rejected, and each player can submit only once per question.

---

## 📱 App Screens

| Screen | Description |
|---|---|
| **Home** | Create a room or join with a code / QR scan |
| **Join** | Enter a nickname |
| **Lobby** | Live list of players as they join |
| **Question** | Countdown timer and answer buttons |
| **Result** | Shows whether you were correct, and your points |
| **Leaderboard** | Animated live ranking |
| **Pulse** | Emoji reaction buttons and a live crowd meter |
| **Host View** | Large QR code, current question, live chart (made for a projector) |
| **Winner** | Final podium with confetti |

---

## 📂 Project Structure

```
pulsearena/
├── pulsearena_server/          # Serverpod backend
│   ├── lib/src/arena/          # RoomEndpoint and *.spy.yaml models
│   ├── lib/src/generated/      # auto-generated server protocol
│   ├── migrations/
│   ├── config/
│   └── docker-compose.yaml
├── pulsearena_client/          # auto-generated Dart client
├── pulsearena_flutter/         # Flutter app
│   └── lib/
│       ├── screens/
│       ├── providers/
│       ├── widgets/
│       └── main.dart
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart) (included with Flutter)
- [Docker Desktop](https://www.docker.com/) (optional; Serverpod 4 uses embedded PostgreSQL for local development)
- Serverpod CLI
- An Android / iOS phone or emulator (a **real phone is recommended**)

### Local setup

Install Flutter and the Serverpod CLI, then resolve the workspace dependencies.

```bash
dart install serverpod_cli
flutter pub get
```

From the repository root, start the generated Serverpod development stack.

```bash
serverpod start
```

The generated app supports a server URL override. For a physical phone, use your computer's LAN address and keep both on the same network.

```bash
cd pulsearena_flutter
flutter run --dart-define=SERVER_URL=http://192.168.1.10:8080/
```

On Windows, Flutter plugins may require Developer Mode for symlink support. See the [Serverpod installation guide](https://docs.serverpod.dev/installation) for current prerequisites.

---

## ☁️ Deploying to Serverpod Cloud

From the repository root, install dependencies and then deploy from the server directory.

```bash
dart pub get
cd pulsearena_server
scloud deploy --wet-run
scloud deploy
```

The pre-deploy hook generates the Serverpod client and builds Flutter web into `web/app`. Install Flutter and the Serverpod CLIs first, and sign in with `scloud auth login` if needed. The wet run checks the archive without publishing. Use `serverpod cloud launch` only when creating or linking a project. See the [official deployment guide](https://docs.serverpod.dev/cloud/concepts/deployments).

- **Web app:** https://pulsearena.serverpod.space/
- **API:** https://pulsearena.api.serverpod.space/

**Project ID:** pulsearena

---

## 🧪 Testing

Manual test checklist (run on **2+ real devices**):

- [ ] Host creates a room and gets a unique code
- [ ] Two or more phones join using the code
- [ ] Two or more phones join using the QR
- [ ] Lobby updates live on every phone
- [ ] Question appears on all phones at the same time
- [ ] Scores update live after answers
- [ ] A late joiner sees the correct current state
- [ ] Pulse reactions update the host meter live
- [ ] The app handles a phone reconnecting after losing WiFi
- [ ] Everything works on the **live Serverpod Cloud** URL

Run unit tests (scoring logic, room code generation):

```bash
cd pulsearena_server
dart test
```

---

## 🌍 Use Cases

- 🎓 **Classrooms:** live quizzes and "did you understand?" checks
- 🎉 **College fests and events:** audience games and live voting
- 🎤 **Conferences and talks:** live audience polls and mood
- 🏢 **Team events and icebreakers:** quick competitive fun
- 🏛️ **Community meetings:** quickly gauge how the room feels

---

## 🗺️ Roadmap

- [ ] Host dashboard to create quizzes before the event
- [ ] Team mode (groups compete against each other)
- [ ] Shared drawing canvas mode (TogetherDraw)
- [ ] AI-generated quiz questions from a topic
- [ ] Nearby-only joining using location or Bluetooth
- [ ] Export results as CSV
- [ ] Sound effects, themes and avatars

---

## 👥 Team

| Name | Role |
|---|---|
| `<Akash>` | Team Lead, DevOps, Testing and Pitch |
| `<Shanawaz>` | Backend (Serverpod endpoints and streams) |
| `<Kaushik>` | Game Logic and Database |
| `<Ibrahim>` | Flutter UI (join, lobby, questions) |
| `<Ibrahim>` | Flutter UI (leaderboard, pulse mode, host view) |

---

## ✅ Hackathon Submission Checklist

- [ ] Challenge: **01 · Here, Together**
- [ ] Demo working on **2 or more devices**
- [x] Greeting scaffold deployed on **Serverpod Cloud**
- [ ] Live version tested
- [ ] Cloud link or project ID submitted
- [ ] README completed
- [ ] Demo video or backup screen recording ready
- [ ] Presentation ready

---

## 📄 License

This project is built for a hackathon and released under the [MIT License](LICENSE).

---

<p align="center"><b>PulseArena</b>: because the best experiences happen when everyone is in the room. 🎯</p>

## Team leader resources

- [Leader runbook and device checklist](docs/leader-runbook.md)
- [Pitch and demo script](docs/pitch-and-demo.md)
