<<<<<<< HEAD
# 🎯 PulseArena

> **Many phones. One room. One pulse.**

PulseArena turns every phone in a room into a live buzzer, voting pad and scoreboard. A host opens a room, everyone scans a QR code to join, and the whole crowd plays quizzes and reacts to live polls together, in real time.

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
| Local DB | Docker (for Postgres during development) |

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

Defined in `pulsearena_server/lib/src/*.spy.yaml`.

### Room
```yaml
class: Room
table: room
fields:
  code: String
  status: String          # lobby | quiz | pulse | finished
  currentQuestion: int?
```

### Player
```yaml
class: Player
table: player
fields:
  roomCode: String
  name: String
  score: int
```

### Question
```yaml
class: Question
table: question
fields:
  roomCode: String
  text: String
  options: List<String>
  correctIndex: int
```

### Answer
```yaml
class: Answer
table: answer
fields:
  roomCode: String
  playerId: int
  questionIndex: int
  choice: int
  timeMs: int
```

### RoomEvent (stream payload, not stored)
```yaml
class: RoomEvent
fields:
  type: String
  payload: String         # JSON string
```

---

## 🔌 API / Endpoints

All endpoints live in `RoomEndpoint`.

| Endpoint | Purpose |
|---|---|
| `createRoom()` | Generates a unique room code and creates the room |
| `joinRoom(code, name)` | Adds a player to the room and broadcasts `playerJoined` |
| `addQuestions(code, questions)` | Host loads the quiz questions |
| `startQuiz(code)` | Moves the room to quiz mode |
| `startQuestion(code, index)` | Broadcasts the question to all phones |
| `submitAnswer(code, playerId, choice, timeMs)` | Records the answer, updates the score, broadcasts `scoreUpdate` |
| `getLeaderboard(code)` | Returns the players ranked by score |
| `startPulse(code, prompt)` | Switches to pulse mode with a prompt |
| `sendPulse(code, emoji)` | Broadcasts a reaction |
| `endRoom(code)` | Finishes the session and broadcasts `finished` |
| `watchRoom(code)` | **Stream** of `RoomEvent`s that every phone listens to |

Example of the streaming endpoint:

```dart
Stream<RoomEvent> watchRoom(Session session, String code) async* {
  var stream = session.messages.createStream<RoomEvent>('room-$code');
  await for (var event in stream) {
    yield event;
  }
}
```

Example of broadcasting from any endpoint:

```dart
await session.messages.postMessage(
  'room-$code',
  RoomEvent(type: 'playerJoined', payload: jsonEncode({'name': name})),
);
```

---

## 📡 Real-Time Event Types

| `type` | When it fires | Payload (JSON) |
|---|---|---|
| `playerJoined` | A player joins the lobby | `{ name, playerId }` |
| `quizStarted` | Host starts quiz mode | `{}` |
| `questionStarted` | A new question begins | `{ index, text, options, durationSec }` |
| `scoreUpdate` | Someone answers; scores change | `{ leaderboard: [...] }` |
| `questionEnded` | Timer ends | `{ correctIndex }` |
| `pulseStarted` | Host starts a pulse poll | `{ prompt }` |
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
│   ├── lib/src/
│   │   ├── endpoints/
│   │   │   └── room_endpoint.dart
│   │   ├── models/             # *.spy.yaml files
│   │   └── generated/          # auto-generated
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
- [Docker](https://www.docker.com/) (for local PostgreSQL)
- Serverpod CLI
- An Android / iOS phone or emulator (a **real phone is recommended**)

### 1. Install the Serverpod CLI

```bash
dart pub global activate serverpod_cli
```

### 2. Clone the repository

```bash
git clone https://github.com/<your-team>/pulsearena.git
cd pulsearena
```

### 3. Start the local database

```bash
cd pulsearena_server
docker compose up --build --detach
```

### 4. Generate code and apply migrations

```bash
serverpod generate
dart bin/main.dart --apply-migrations
```

### 5. Run the server

```bash
dart bin/main.dart
```

### 6. Run the Flutter app

In a new terminal:

```bash
cd pulsearena_flutter
flutter pub get
flutter run
```

> 💡 **Testing on a real phone?** Change the server URL in the Flutter app's client setup from `localhost` to your computer's local IP (for example `http://192.168.x.x:8080/`) and keep both devices on the same WiFi. For the final demo, use the **Serverpod Cloud URL** instead.

---

## ☁️ Deploying to Serverpod Cloud

Deploying to Serverpod Cloud is **mandatory** for this hackathon.

1. Create a Serverpod Cloud account and install the Serverpod Cloud CLI (`scloud`). Follow the official Serverpod Cloud documentation for the latest steps.
2. Log in and create a project:
   ```bash
   scloud auth login
   ```
3. Deploy the server from `pulsearena_server`:
   ```bash
   scloud deploy
   ```
4. Copy the **live URL** and **project ID** from the output.
5. Update the Flutter client to use the live URL, and **test the live version** on real phones.
6. Submit the **Cloud link or project ID**.

> ⚠️ The exact `scloud` commands may change. Always cross-check with the official Serverpod Cloud docs. Deploy a simple hello-world endpoint on **day one**, then redeploy as you build.

**Live backend:** `<paste-your-serverpod-cloud-url-here>`
**Project ID:** `<paste-project-id-here>`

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
| `<Name 1>` | Team Lead, DevOps, Testing and Pitch |
| `<Name 2>` | Backend (Serverpod endpoints and streams) |
| `<Name 3>` | Game Logic and Database |
| `<Name 4>` | Flutter UI (join, lobby, questions) |
| `<Name 5>` | Flutter UI (leaderboard, pulse mode, host view) |

---

## ✅ Hackathon Submission Checklist

- [ ] Challenge: **01 · Here, Together**
- [ ] Demo working on **2 or more devices**
- [ ] Backend deployed on **Serverpod Cloud**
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
=======
# Pulse Arena
>>>>>>> dfd286dee51e3374916a52b7bcb261c107bca887
