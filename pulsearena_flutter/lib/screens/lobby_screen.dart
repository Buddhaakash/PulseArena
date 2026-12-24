import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../client.dart';
import '../game_state.dart';
import '../models/room_state.dart';
import '../protocol.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import '../widgets/quiz_question_view.dart';
import 'host_view_screen.dart';
import 'pulse_mode_screen.dart';

class LobbyScreen extends StatefulWidget {
  const LobbyScreen({super.key});
  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen> {
  RoomState? _room;
  String? _error;
  bool _starting = false;
  bool _startedHere = false;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _refresh();
    _poll = Timer.periodic(const Duration(seconds: 2), (_) => _refresh());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final room = await kProtocol.fetchRoom(GameState.roomId);
      if (!mounted) return;
      setState(() {
        _room = room;
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  // R6: the host starts the round. A guest joins only once the host has started it.
  Future<void> _startQuiz() async {
    setState(() => _starting = true);
    try {
      if (GameState.isHost && !_startedHere) {
        await kProtocol.startQuiz(GameState.roomId, GameState.playerId);
        _startedHere = true;
      } else if (!GameState.isHost) {
        final room = await kProtocol.fetchRoom(GameState.roomId);
        if (room.phase != RoomPhase.quiz) {
          throw const ServerException('The host has not started the quiz yet');
        }
      }
      await _enterQuiz();
    } catch (e) {
      if (!mounted) return;
      setState(() => _starting = false);
      showError(context, e);
    }
  }

  Future<void> _enterQuiz() async {
    final questions = await kProtocol.fetchQuestions(GameState.roomId);
    if (questions.isEmpty)
      throw const ServerException('The quiz has no questions');
    if (!mounted) return;
    _poll?.cancel();
    GameState.questions = questions;
    GameState.reset();
    replaceWith(context, const QuizQuestionView());
  }

  @override
  Widget build(BuildContext context) {
    final room = _room;
    return PulseBackground(
      appBar: paBar(
        'Room Lobby',
        actions: [
          IconButton(
            tooltip: 'Pulse Mode',
            onPressed: () => goTo(context, const PulseModeScreen()),
            icon: const Icon(Icons.poll_outlined),
          ),
          if (GameState.isHost)
            IconButton(
              tooltip: 'Host View',
              onPressed: () => goTo(context, const HostViewScreen()),
              icon: const Icon(Icons.dashboard_outlined),
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            FadeSlideIn(
              child: Text(
                'Room ID: ${GameState.roomId}',
                style: const TextStyle(color: PA.muted),
              ),
            ),
            const SizedBox(height: 16),
            const FadeSlideIn(delayMs: 80, child: _LobbyBadge()),
            const SizedBox(height: 16),
            Expanded(
              child: room == null
                  ? Center(
                      child: _error != null
                          ? Text(_error!, style: const TextStyle(color: PA.red))
                          : const CircularProgressIndicator(color: PA.violet),
                    )
                  : Card(
                      color: PA.card,
                      child: ListView.separated(
                        itemCount: room.players.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final p = room.players[i];
                          final isMe = p.id == GameState.playerId;
                          final isHostPlayer = p.id == room.hostId;
                          return FadeSlideIn(
                            key: ValueKey(p.id),
                            delayMs: i * 80,
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: PA.violet,
                                child: Text(p.name[0]),
                              ),
                              title: Text(isMe ? '${p.name} (You)' : p.name),
                              subtitle: Text(
                                isHostPlayer
                                    ? 'Host'
                                    : p.isBot
                                    ? 'Bot'
                                    : 'Player',
                                style: const TextStyle(color: PA.muted),
                              ),
                              trailing: isHostPlayer
                                  ? const Icon(
                                      Icons.workspace_premium,
                                      color: PA.gold,
                                    )
                                  : null,
                            ),
                          );
                        },
                      ),
                    ),
            ),
            const SizedBox(height: 8),
            if (room != null)
              Text(
                '${room.players.length} / 50 players',
                style: const TextStyle(color: PA.muted),
              ),
            const SizedBox(height: 12),
            GradientButton(
              label: _starting
                  ? 'Starting...'
                  : GameState.isHost
                  ? 'Start Quiz'
                  : 'Join Quiz',
              onPressed: _starting ? null : _startQuiz,
            ),
          ],
        ),
      ),
    );
  }
}

// Pulsing circle shown at the top of the lobby.
class _LobbyBadge extends StatefulWidget {
  const _LobbyBadge();
  @override
  State<_LobbyBadge> createState() => _LobbyBadgeState();
}

class _LobbyBadgeState extends State<_LobbyBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
      _c.value = 0.5;
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        final t = _c.value;
        return Container(
          height: 110,
          width: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: PA.card,
            boxShadow: [
              BoxShadow(
                color: PA.purple.withAlpha((80 + 80 * t).round()),
                blurRadius: 30 + 20 * t,
                spreadRadius: 2 + 4 * t,
              ),
            ],
          ),
          child: const Icon(Icons.groups, size: 56, color: PA.neon),
        );
      },
    );
  }
}
