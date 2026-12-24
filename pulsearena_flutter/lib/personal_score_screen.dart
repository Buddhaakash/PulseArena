import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../shared/navigation.dart';
import '../shared/interactions.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class PersonalScoreScreen extends StatelessWidget {
  final int rank;
  const PersonalScoreScreen({super.key, required this.rank});

  Widget _stat(String value, String label, int delayMs) {
    return FadeSlideIn(
      delayMs: delayMs,
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(label, style: const TextStyle(fontSize: 12, color: PA.muted)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = GameState.total;
    final acc = total == 0 ? 0 : (GameState.correctCount / total * 100).round();

    return PulseBackground(
      appBar: paBar('Your Score', color: kScoreHeader),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Spacer(),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.6, end: 1.0),
              duration: motionDuration(
                context,
                const Duration(milliseconds: 800),
              ),
              curve: Curves.elasticOut,
              builder: (_, v, child) => Transform.scale(scale: v, child: child),
              child: const Icon(Icons.star_rounded, size: 110, color: PA.gold),
            ),
            const SizedBox(height: 10),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: GameState.score),
              duration: motionDuration(
                context,
                const Duration(milliseconds: 1200),
              ),
              curve: Curves.easeOutCubic,
              builder: (_, v, __) => Text(
                '$v',
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            FadeSlideIn(
              delayMs: 300,
              child: Text(
                'Rank #$rank',
                style: const TextStyle(fontSize: 18, color: PA.neon),
              ),
            ),
            const Divider(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _stat('${GameState.correctCount}', 'Correct', 400),
                _stat('$total', 'Total', 500),
                _stat('$acc%', 'Accuracy', 600),
              ],
            ),
            const Spacer(),
            FadeSlideIn(
              delayMs: 700,
              child: GradientButton(
                label: 'Back to Lobby',
                onPressed: () => resetToLobby(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
