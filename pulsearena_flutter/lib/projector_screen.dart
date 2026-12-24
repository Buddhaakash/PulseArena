import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../models/pulse_state.dart';
import '../models/room_state.dart';
import '../protocol.dart';
import '../providers/session_provider.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import '../shared/navigation.dart';
import '../widgets/room_qr_card.dart';
import '../widgets/pulse_results_chart.dart';

/// Large, readable room display for a shared screen or projector.
class ProjectorScreen extends StatefulWidget {
  const ProjectorScreen({super.key});
  @override
  State<ProjectorScreen> createState() => _ProjectorScreenState();
}

class _ProjectorScreenState extends State<ProjectorScreen> {
  RoomState? _room;
  PulseState? _pulse;
  String? _error;
  String? _pulseError;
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
      try {
        final pulse = await kProtocol.fetchPulse(
          GameState.roomId,
          GameState.playerId,
        );
        if (mounted)
          setState(() {
            _pulse = pulse;
            _pulseError = null;
          });
      } catch (e) {
        if (mounted) setState(() => _pulseError = e.toString());
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      _loading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionScope.maybeOf(context) ?? SessionController.instance;
    final question = session.index < session.questions.length
        ? session.questions[session.index]
        : null;
    final players = [...?_room?.players]
      ..sort((a, b) => b.score.compareTo(a.score));
    final maxScore = players.isEmpty ? 0 : players.first.score;
    return PulseBackground(
      appBar: paBar('Projector View'),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 850;
          final join = PulseCard(
            child: RoomQrCard(roomId: session.roomId, size: wide ? 260 : 180),
          );
          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PulseCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Room status · ${_room?.phase ?? 'Loading'}',
                      style: const TextStyle(
                        color: PA.neon,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (question != null &&
                        _room?.phase != RoomPhase.lobby) ...[
                      Text(
                        'Question ${session.index + 1} / ${session.questions.length}',
                        style: const TextStyle(color: PA.muted),
                      ),
                      Text(
                        question.text,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      for (final option in question.options)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            option,
                            style: const TextStyle(fontSize: 20),
                          ),
                        ),
                    ] else
                      const Text(
                        'Waiting for the quiz to start',
                        style: TextStyle(fontSize: 24),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              PulseCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Live scores',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (final player in players.take(10)) ...[
                      Text('${player.name} · ${player.score} pts'),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: maxScore == 0 ? 0 : player.score / maxScore,
                        minHeight: 10,
                        color: PA.violet,
                        backgroundColor: PA.bg,
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (players.isEmpty) const Text('No participants yet'),
                  ],
                ),
              ),
              if (_pulse != null) ...[
                const SizedBox(height: 16),
                PulseCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _pulse!.question,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      PulseResultsChart(pulse: _pulse!),
                    ],
                  ),
                ),
              ],
              if (_error != null || _pulseError != null)
                TextButton(
                  onPressed: _refresh,
                  child: Text('Refresh · ${_error ?? _pulseError}'),
                ),
            ],
          );
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 310, child: join),
                      const SizedBox(width: 20),
                      Expanded(child: content),
                    ],
                  )
                : Column(children: [join, const SizedBox(height: 16), content]),
          );
        },
      ),
    );
  }
}
