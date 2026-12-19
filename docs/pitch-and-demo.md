# Pitch and demo

Draft for the completed product. Confirm each feature works before presenting it as live.

## Five-slide pitch · approximately 4 minutes 30 seconds

### 1. Problem · 30 seconds

People can share a classroom or conference hall while their phones remain isolated. Getting a whole room involved often takes more setup than the activity itself.

### 2. Solution · 30 seconds

PulseArena turns phones into a shared live experience. Many phones. One room. One pulse. A host opens a room and participants join with a code or QR.

### 3. Live demo · 2 minutes

Use the script below. The speaker talks while the operator handles the phones.

### 4. Technology · 45 seconds

Flutter renders the phone and host screens. Serverpod handles room actions and streams events to connected clients. PostgreSQL stores room and game state. Serverpod Cloud hosts the backend. Show the architecture diagram from the README and describe only the deployed components.

### 5. Use cases and close · 45 seconds

Classrooms can check understanding, festivals can run quick games, and teams can break the ice. Next, we want to improve quiz preparation and support team play. Thank you.

## Two-minute demo script

**0:00–0:20** — “Here is the host screen. Scan this QR to join, or enter the room code.” Show the projector and invite a judge to join.

**0:20–0:40** — “Our teammates are joining now. Watch the lobby update as each person enters.” Show the live player list.

**0:40–1:20** — “We’ll start two questions. Each answer updates the leaderboard, and the server calculates the score.” Run both questions.

**1:20–1:45** — “Now we’re switching to Pulse. Tap a reaction and watch the room’s meter move.” Invite the audience to react.

**1:45–2:00** — “Here is the final leaderboard and winner. Everyone took part from their own phone.” Show the winner screen.

If the live demo fails, explain the issue briefly and play the recorded successful run.

## Judge questions

- **How does this differ from Kahoot or Mentimeter?** PulseArena aims for quick, account-free joining and combines quiz play with a shared reaction mode.
- **What happens if the network drops?** Describe and demonstrate reconnection and state resync after verifying them on devices.
- **How do you prevent cheating?** Scoring should be calculated and validated on the server. Confirm the implementation before making security claims.
- **How would it scale?** Rooms can use separate event channels. Measure concurrent connections and database load before making capacity claims.
