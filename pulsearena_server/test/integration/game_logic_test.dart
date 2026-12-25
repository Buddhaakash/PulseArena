import 'package:pulsearena_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Game logic and PostgreSQL', (session, endpoints) {
    test('concurrent answers award points once', () async {
      final host = await endpoints.room.createRoom(session);
      final player = await endpoints.room.joinRoom(session, host.code, 'Alex');
      await endpoints.room.addQuestions(session, host.code, host.hostToken, [
        const QuestionInput(
          prompt: 'Two plus two?',
          options: ['3', '4'],
          correctIndex: 1,
          durationSeconds: 30,
        ),
      ]);
      await endpoints.room.startQuiz(session, host.code, host.hostToken);
      await endpoints.room.startQuestion(session, host.code, host.hostToken, 0);

      Future<AnswerResult?> submit() async {
        try {
          return await endpoints.room.submitAnswer(
            session,
            host.code,
            player.playerToken,
            1,
          );
        } on ArenaException catch (error) {
          expect(error.code, 'answer_already_submitted');
          return null;
        }
      }

      final results = await Future.wait([submit(), submit()]);
      final accepted = results.whereType<AnswerResult>().toList();
      expect(accepted, hasLength(1));
      final leaderboard = await endpoints.room.getLeaderboard(
        session,
        host.code,
      );
      expect(leaderboard.single.score, accepted.single.points);
    });
  }, rollbackDatabase: RollbackDatabase.disabled);
}
