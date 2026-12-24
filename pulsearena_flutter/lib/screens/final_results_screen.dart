import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../models/player_info.dart';
import 'settings_screen.dart';
import '../shared/navigation.dart';
import '../shared/interactions.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import '../widgets/confetti_overlay.dart';

class FinalResultsScreen extends StatelessWidget {
  final int rank;
  final List<PlayerInfo> players;
  const FinalResultsScreen({
    super.key,
    required this.rank,
    this.players = const [],
  });

  Widget _podium(BuildContext context, int place, double height, Color color) {
    final name = place <= players.length ? players[place - 1].name : null;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (name != null)
          SizedBox(
            width: 80,
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        Text(
          '$place',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: height),
          duration: motionDuration(
            context,
            Duration(milliseconds: 600 + place * 150),
          ),
          curve: Curves.easeOutBack,
          builder: (_, h, __) => Container(
            width: 80,
            height: h,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final champion = rank == 1;
    return PulseBackground(
      appBar: paBar('Final Results'),
      child: ConfettiOverlay(
        enabled: rank > 0 && rank <= 3,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 10),
              const FadeSlideIn(
                child: Icon(Icons.emoji_events, size: 120, color: PA.gold),
              ),
              const SizedBox(height: 16),
              FadeSlideIn(
                delayMs: 200,
                child: Text(
                  champion
                      ? "You're the Quiz Champion!"
                      : 'Nice game, keep pulsing!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: PA.gold,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (players.isEmpty || players.length >= 2) ...[
                    _podium(context, 2, 80, const Color(0xFF9CA3AF)),
                    const SizedBox(width: 8),
                  ],
                  _podium(context, 1, 120, PA.gold),
                  if (players.isEmpty || players.length >= 3) ...[
                    const SizedBox(width: 8),
                    _podium(context, 3, 60, const Color(0xFFB45309)),
                  ],
                ],
              ),
              const Spacer(),
              FadeSlideIn(
                delayMs: 500,
                child: GradientButton(
                  label: 'Play Again',
                  onPressed: () {
                    GameState.reset();
                    resetToLobby(context);
                  },
                ),
              ),
              const SizedBox(height: 12),
              FadeSlideIn(
                delayMs: 600,
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: PA.violet),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => goTo(context, const SettingsScreen()),
                    child: const Text(
                      'Settings',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
