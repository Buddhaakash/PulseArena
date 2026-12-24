import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../models/room_state.dart';
import '../protocol.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import '../widgets/quiz_question_view.dart';
import 'leaderboard_screen.dart';
import 'pulse_mode_screen.dart';
import 'projector_screen.dart';
import '../providers/session_provider.dart';
import '../widgets/room_qr_card.dart';

/// Host controls for the current room. Open from the lobby or a paused quiz.
class HostViewScreen extends StatefulWidget {
  final bool returnToQuiz;
  const HostViewScreen({super.key, this.returnToQuiz = false});
  @override
  State<HostViewScreen> createState() => _HostViewScreenState();
}

class _HostViewScreenState extends State<HostViewScreen> {
  RoomState? _room;
  String? _error;
  bool _busy = false;
  bool _refreshing = false;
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
    if (_refreshing || _busy) return;
    _refreshing = true;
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
      _refreshing = false;
    }
  }

  Future<void> _start() async {
    setState(() => _busy = true);
    try {
      if (!_startedHere) {
        await kProtocol.startQuiz(GameState.roomId, GameState.playerId);
        _startedHere = true;
      }
      final questions = await kProtocol.fetchQuestions(GameState.roomId);
      if (questions.isEmpty) throw StateError('The quiz has no questions');
      GameState.questions = questions;
      GameState.reset();
      if (mounted) replaceWith(context, const QuizQuestionView());
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _control(String action) async {
    if (action == 'end') {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('End this quiz?'),
          content: const Text('Participants will be taken to the results.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('End quiz'),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }
    setState(() => _busy = true);
    try {
      await kProtocol.controlQuiz(GameState.roomId, GameState.playerId, action);
      if (!mounted) return;
      if (action == 'end') {
        Navigator.of(context).pushAndRemoveUntil(
          animatedRoute<void>(context, const LeaderboardScreen()),
          (route) => route.isFirst,
        );
      } else if (action == 'resume' && widget.returnToQuiz) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        _refresh();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionScope.maybeOf(context) ?? SessionController.instance;
    final room = _room;
    final phase = room?.phase;
    final host = GameState.isHost;
    return PulseBackground(
      appBar: paBar('Host View'),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          PulseCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.dashboard_outlined, color: PA.neon, size: 36),
                const SizedBox(height: 10),
                Text(
                  'Room ${GameState.roomId}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Status: ${phase ?? 'Loading'}',
                  style: const TextStyle(color: PA.muted),
                ),
                Text(
                  '${room?.players.length ?? 0} / 50 participants',
                  style: const TextStyle(color: PA.muted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => goTo(context, const ProjectorScreen()),
            icon: const Icon(Icons.screenshot_monitor),
            label: const Text('Projector view'),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(_error!, style: const TextStyle(color: PA.red)),
            ),
          const SizedBox(height: 16),
          if (!host) const Text('Only the host can control this room.'),
          if (host &&
              (phase == RoomPhase.lobby ||
                  phase == RoomPhase.results ||
                  _startedHere))
            GradientButton(
              label: _startedHere ? 'Enter Quiz' : 'Start Quiz',
              onPressed: _busy ? null : _start,
            ),
          if (host && phase == RoomPhase.quiz)
            GradientButton(
              label: 'Pause Quiz',
              onPressed: _busy ? null : () => _control('pause'),
            ),
          if (host && phase == RoomPhase.paused)
            GradientButton(
              label: 'Resume Quiz',
              onPressed: _busy ? null : () => _control('resume'),
            ),
          if (host && (phase == RoomPhase.quiz || phase == RoomPhase.paused))
            TextButton(
              onPressed: _busy ? null : () => _control('end'),
              child: const Text('End Quiz', style: TextStyle(color: PA.red)),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => goTo(context, const PulseModeScreen()),
            icon: const Icon(Icons.poll_outlined),
            label: const Text('Pulse Mode'),
          ),
          const SizedBox(height: 16),
          PulseCard(child: RoomQrCard(roomId: session.roomId)),
          const SizedBox(height: 20),
          const Text(
            'Participants',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          if (room != null)
            for (final player in room.players)
              ListTile(
                leading: const Icon(Icons.person, color: PA.neon),
                title: Text(player.name),
                subtitle: Text(
                  player.id == room.hostId
                      ? 'Host'
                      : player.isBot
                      ? 'Bot'
                      : 'Player',
                ),
                trailing: Text('${player.score} pts'),
              ),
        ],
      ),
    );
  }
}
