import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../models/quiz.dart';
import 'quiz_review_screen.dart';
import '../shared/navigation.dart';
import '../shared/interactions.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import '../widgets/quiz_question_view.dart';

class ResultScreen extends StatelessWidget {
  final AnswerRecord record;
  const ResultScreen({super.key, required this.record});

  void _next(BuildContext context) {
    GameState.index++;
    replaceWith(
      context,
      GameState.index >= GameState.total
          ? const QuizReviewScreen()
          : const QuizQuestionView(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = record;
    final color = r.correct ? PA.green : PA.red;
    final title = r.correct
        ? 'Correct!'
        : r.timedOut
        ? "Time's up!"
        : 'Wrong!';
    final isLast = GameState.index + 1 >= GameState.total;

    return PulseBackground(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 8),
          Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: motionDuration(
                context,
                const Duration(milliseconds: 700),
              ),
              curve: Curves.elasticOut,
              builder: (_, v, child) => Transform.scale(scale: v, child: child),
              child: Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color,
                  boxShadow: [
                    BoxShadow(
                      color: color.withAlpha(120),
                      blurRadius: 40,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Icon(
                  r.correct ? Icons.check_rounded : Icons.close_rounded,
                  size: 80,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          FadeSlideIn(
            delayMs: 200,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 12),
          FadeSlideIn(
            delayMs: 350,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: r.correct ? PA.green : PA.card,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  '+${r.points} Points',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          FadeSlideIn(
            delayMs: 450,
            child: PulseCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (r.timedOut)
                    const Text(
                      'You did not answer in time.',
                      style: TextStyle(color: PA.muted, fontSize: 15),
                    )
                  else if (!r.correct)
                    Text(
                      'Your answer: ${r.options[r.choice]}',
                      style: const TextStyle(color: PA.muted, fontSize: 15),
                    ),
                  if (!r.correct) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Correct answer: ${r.options[r.correctIndex]}',
                      style: const TextStyle(
                        color: PA.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  const Text(
                    'Why',
                    style: TextStyle(
                      color: PA.neon,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    r.explanation.isEmpty
                        ? 'No explanation provided.'
                        : r.explanation,
                    style: const TextStyle(fontSize: 16, height: 1.4),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          FadeSlideIn(
            delayMs: 550,
            child: GradientButton(
              label: isLast ? 'See Review  →' : 'Next  →',
              onPressed: () => _next(context),
            ),
          ),
        ],
      ),
    );
  }
}
