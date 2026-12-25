import 'package:pulsearena_server/src/arena/game_rules.dart';
import 'package:test/test.dart';

void main() {
  group('quiz scoring', () {
    test('correct answers lose points as elapsed time increases', () {
      expect(GameRules.score(correct: true, elapsedMs: 0), 1000);
      expect(GameRules.score(correct: true, elapsedMs: 2000), 900);
      expect(GameRules.score(correct: true, elapsedMs: 50000), 100);
    });

    test('incorrect answers earn no points', () {
      expect(GameRules.score(correct: false, elapsedMs: 0), 0);
    });

    test('accepts answers only within the question duration', () {
      expect(
        GameRules.isWithinTime(elapsedMs: -1, durationSeconds: 5),
        isFalse,
      );
      expect(
        GameRules.isWithinTime(elapsedMs: 5000, durationSeconds: 5),
        isTrue,
      );
      expect(
        GameRules.isWithinTime(elapsedMs: 5001, durationSeconds: 5),
        isFalse,
      );
    });
  });
}
