import 'package:test/test.dart';
import 'package:pulsearena_server/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('PulseArena review', (session, endpoints) {
    test('room, quiz, scoring, pulse and final state', () async {
      final host = await endpoints.room.createRoom(session);
      expect(host.code.length, 5);
      final player = await endpoints.room.joinRoom(session, host.code, 'Alex');
      final other = await endpoints.room.joinRoom(session, host.code, 'Sam');
      expect(
        (await endpoints.room.getRoomState(session, host.code)).players.length,
        2,
      );
      await expectLater(
        endpoints.room.startQuiz(session, host.code, 'wrong-token'),
        throwsA(isA<ArenaException>()),
      );
      await endpoints.room.addQuestions(session, host.code, host.hostToken, [
        const QuestionInput(
          prompt: 'Two plus two?',
          options: ['3', '4'],
          correctIndex: 1,
          durationSeconds: 30,
        ),
      ]);
      await endpoints.room.startQuiz(session, host.code, host.hostToken);
      final question = await endpoints.room.startQuestion(
        session,
        host.code,
        host.hostToken,
        0,
      );
      expect(question.prompt, 'Two plus two?');
      final answer = await endpoints.room.submitAnswer(
        session,
        host.code,
        player.playerToken,
        1,
      );
      expect(answer.isCorrect, isTrue);
      expect(answer.points, greaterThan(0));
      await expectLater(
        endpoints.room.submitAnswer(session, host.code, player.playerToken, 1),
        throwsA(isA<ArenaException>()),
      );
      final wrong = await endpoints.room.submitAnswer(
        session,
        host.code,
        other.playerToken,
        0,
      );
      expect(wrong.points, 0);
      await endpoints.room.endQuestion(session, host.code, host.hostToken);
      expect(
        (await endpoints.room.getRoomState(
          session,
          host.code,
        )).revealedCorrectIndex,
        1,
      );
      await endpoints.room.startPulse(
        session,
        host.code,
        host.hostToken,
        'How is it?',
      );
      await endpoints.room.sendPulse(
        session,
        host.code,
        player.playerToken,
        '🔥',
      );
      final pulse = await endpoints.room.getRoomState(session, host.code);
      expect(pulse.pulseCounts['🔥'], 1);
      await endpoints.room.endRoom(session, host.code, host.hostToken);
      expect(
        (await endpoints.room.getRoomState(session, host.code)).status,
        'finished',
      );
    });
  });
}
