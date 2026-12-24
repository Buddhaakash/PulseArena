import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../models/room_state.dart';
import '../protocol.dart';
import '../shared/navigation.dart';
import '../shared/interactions.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import 'final_results_screen.dart';
import 'personal_score_screen.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  RoomState? _room;
  String? _error;
  bool _loading = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _refresh();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _refresh());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    if (_loading) return;
    _loading = true;
    try {
      final room = await kProtocol.fetchRoom(GameState.roomId);
      if (mounted)
        setState(() {
          _room = room;
          _error = null;
        });
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      _loading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final room = _room;
    if (room == null) {
      return PulseBackground(
        appBar: paBar('Leaderboard'),
        child: Center(
          child: _error == null
              ? const CircularProgressIndicator()
              : TextButton(onPressed: _refresh, child: Text('Retry · $_error')),
        ),
      );
    }
    final players = [...room.players]
      ..sort((a, b) {
        final byScore = b.score.compareTo(a.score);
        return byScore != 0 ? byScore : a.id.compareTo(b.id);
      });
    final rank = players.indexWhere((p) => p.id == GameState.playerId) + 1;
    return PulseBackground(
      appBar: paBar(
        'Leaderboard',
        actions: [
          if (rank > 0)
            IconButton(
              tooltip: 'Final results',
              icon: const Icon(Icons.emoji_events, color: PA.gold),
              onPressed: () => goTo(
                context,
                FinalResultsScreen(rank: rank, players: players),
              ),
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const FadeSlideIn(
              child: Icon(Icons.emoji_events, color: PA.gold, size: 48),
            ),
            Text(
              _error == null
                  ? 'Live rankings'
                  : 'Updates unavailable · retrying',
              style: TextStyle(color: _error == null ? PA.muted : PA.red),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: players.length,
                itemBuilder: (context, i) {
                  final p = players[i];
                  final isMe = p.id == GameState.playerId;
                  return AnimatedSwitcher(
                    duration: motionDuration(
                      context,
                      const Duration(milliseconds: 260),
                    ),
                    child: Container(
                      key: ValueKey('${p.id}-$i'),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: isMe ? PA.gold.withAlpha(50) : PA.card,
                        borderRadius: BorderRadius.circular(12),
                        border: isMe ? Border.all(color: PA.gold) : null,
                      ),
                      child: Row(
                        children: [
                          Text(
                            '${i + 1}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 12),
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: PA.violet,
                            child: Text(p.name.isEmpty ? '?' : p.name[0]),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(isMe ? '${p.name} (You)' : p.name),
                          ),
                          TweenAnimationBuilder<int>(
                            tween: IntTween(begin: p.score, end: p.score),
                            duration: motionDuration(
                              context,
                              const Duration(milliseconds: 300),
                            ),
                            builder: (_, score, __) => Text(
                              '$score',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            if (rank > 0)
              GradientButton(
                label: 'Your Rank #$rank',
                onPressed: () => goTo(context, PersonalScoreScreen(rank: rank)),
              ),
          ],
        ),
      ),
    );
  }
}
