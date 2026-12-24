import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import 'leaderboard_screen.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class QuizReviewScreen extends StatelessWidget {
  const QuizReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = GameState.history;
    final correctCount = history.where((r) => r.correct).length;

    return PulseBackground(
      appBar: paBar('Quiz Review'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FadeSlideIn(
              child: Text(
                '$correctCount / ${history.length} correct · '
                '${GameState.score} points',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: history.length,
                itemBuilder: (_, i) {
                  final r = history[i];
                  final tone = r.correct ? PA.green : PA.red;
                  return FadeSlideIn(
                    key: ValueKey('rev-$i'),
                    delayMs: i * 60,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: PA.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: tone),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                r.correct ? Icons.check_circle : Icons.cancel,
                                color: tone,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Q${i + 1}. ${r.question}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            r.timedOut
                                ? 'Your answer: no answer (time ran out)'
                                : 'Your answer: ${r.options[r.choice]}',
                            style: const TextStyle(color: PA.muted),
                          ),
                          if (!r.correct)
                            Text(
                              'Correct answer: ${r.options[r.correctIndex]}',
                              style: const TextStyle(color: PA.green),
                            ),
                          const SizedBox(height: 6),
                          Text(
                            r.explanation,
                            style: const TextStyle(height: 1.4),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delayMs: 300,
              child: GradientButton(
                label: 'See Leaderboard',
                onPressed: () =>
                    replaceWith(context, const LeaderboardScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
