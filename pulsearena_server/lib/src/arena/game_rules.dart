import 'dart:math';

/// Server-side quiz rules. Elapsed time must be measured by the server.
class GameRules {
  const GameRules._();

  static bool isWithinTime({
    required int elapsedMs,
    required int durationSeconds,
  }) => elapsedMs >= 0 && elapsedMs <= durationSeconds * 1000;

  static int score({
    required bool correct,
    required int elapsedMs,
  }) {
    if (!correct) return 0;
    return max(100, 1000 - max(0, elapsedMs) ~/ 20);
  }
}
