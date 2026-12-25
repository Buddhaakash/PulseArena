import 'package:flutter_test/flutter_test.dart';
import 'package:pulsearena/arena_session.dart';
import 'package:pulsearena_client/pulsearena_client.dart' as pod;

// Opt in explicitly because this creates a room in the configured database.
const runCloudSmoke = bool.fromEnvironment('CLOUD_SMOKE');

Future<void> waitFor(bool Function() condition) async {
  final deadline = DateTime.now().add(const Duration(seconds: 25));
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) {
      throw StateError('Timed out waiting for a live room update');
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
}

void main() {
  test(
    'cloud room syncs quiz, scores and pulse between clients',
    () async {
      final host = ArenaSession(ServerpodArenaApi());
      final player = ArenaSession(ServerpodArenaApi());
      try {
        expect(
          await host.createRoom([
            const pod.QuestionInput(
              prompt: 'What is 2 + 2?',
              options: ['3', '4'],
              correctIndex: 1,
              durationSeconds: 30,
            ),
          ]),
          isTrue,
          reason: host.error,
        );
        expect(
          await player.joinRoom(host.code!, 'CloudSmoke'),
          isTrue,
          reason: player.error,
        );
        await waitFor(() => host.room?.players.length == 1);
        expect(await host.startQuiz(), isTrue, reason: host.error);
        await waitFor(() => player.room?.currentQuestion?.questionIndex == 0);
        expect(await player.submitAnswer(1), isTrue, reason: player.error);
        await waitFor(() => (host.room?.players.firstOrNull?.score ?? 0) > 0);
        expect(await host.endQuestion(), isTrue, reason: host.error);
        expect(
          await host.startPulse('Cloud smoke test'),
          isTrue,
          reason: host.error,
        );
        await waitFor(() => player.room?.status == 'pulse');
        expect(await player.sendPulse('🔥'), isTrue, reason: player.error);
        await waitFor(() => host.room?.pulseCounts['🔥'] == 1);
        await waitFor(
          () => host.eventsReceived > 0 && player.eventsReceived > 0,
        );
        expect(await host.endRoom(), isTrue, reason: host.error);
        await waitFor(() => player.room?.status == 'finished');
      } finally {
        if (host.code != null && host.room?.status != 'finished') {
          await host.endRoom();
        }
        host.dispose();
        player.dispose();
      }
    },
    skip: !runCloudSmoke,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
