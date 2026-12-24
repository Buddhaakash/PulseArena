import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../settings.dart';
import '../screens/host_view_screen.dart';
import '../screens/pulse_mode_screen.dart';
import '../screens/leaderboard_screen.dart';
import '../game_state.dart';
import '../models/quiz.dart';
import '../protocol.dart';
import '../screens/result_screen.dart';
import '../shared/navigation.dart';
import '../shared/interactions.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import 'question_input.dart';

class QuizQuestionView extends StatefulWidget {
  const QuizQuestionView({super.key});
  @override
  State<QuizQuestionView> createState() => _QuizQuestionViewState();
}

class _QuizQuestionViewState extends State<QuizQuestionView> {
  static const _seconds = 15;
  int _timeLeft = _seconds;
  int? _selected;
  int? _correctIndex;
  bool _submitting = false;
  String? _error;
  Timer? _timer;
  Timer? _roomTimer;
  bool _paused = false;
  bool _syncing = false;
  bool _openingHost = false;

  QuizQuestion get q => GameState.questions[GameState.index];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_paused || ModalRoute.of(context)?.isCurrent != true) return;
      if (_timeLeft <= 1) {
        t.cancel();
        setState(() => _timeLeft = 0);
        _submit(-1); // R9: time's up is sent as -1
      } else {
        setState(() => _timeLeft--);
      }
    });
    _roomTimer = Timer.periodic(const Duration(seconds: 2), (_) => _syncRoom());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _roomTimer?.cancel();
    super.dispose();
  }

  Future<void> _syncRoom() async {
    if (_syncing || _submitting || _openingHost) return;
    _syncing = true;
    try {
      final room = await kProtocol.fetchRoom(GameState.roomId);
      if (!mounted) return;
      final paused = room.phase == RoomPhase.paused;
      if (paused != _paused) setState(() => _paused = paused);
      if (room.phase == RoomPhase.results &&
          _selected == null &&
          ModalRoute.of(context)?.isCurrent == true) {
        _timer?.cancel();
        _roomTimer?.cancel();
        replaceWith(context, const LeaderboardScreen());
      }
    } catch (_) {
      // Keep the current question available if a background refresh fails.
    } finally {
      _syncing = false;
    }
  }

  Future<void> _openHost() async {
    if (_openingHost || _selected != null) return;
    setState(() => _openingHost = true);
    try {
      if (!_paused) {
        await kProtocol.controlQuiz(
          GameState.roomId,
          GameState.playerId,
          'pause',
        );
        if (!mounted) return;
        setState(() => _paused = true);
      }
      if (mounted) {
        await pushAnimated<void>(
          context,
          const HostViewScreen(returnToQuiz: true),
        );
        if (mounted) await _syncRoom();
      }
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _openingHost = false);
    }
  }

  Future<void> _submit(int choice) async {
    if (_submitting || _selected != null || _paused) return;
    _timer?.cancel();
    setState(() {
      _submitting = true;
      _selected = choice;
      _error = null;
    });
    if (AppSettings.feedbackEnabled) {
      SystemSound.play(SystemSoundType.click);
      HapticFeedback.selectionClick();
    }
    try {
      final result = await kProtocol.submitAnswer(
        GameState.roomId,
        GameState.playerId,
        GameState.index,
        choice,
      );
      if (!mounted) return;
      GameState.score = result.score;
      if (result.correct) GameState.correctCount++;

      final record = AnswerRecord(
        question: q.text,
        options: q.options,
        choice: choice,
        correctIndex: result.correctIndex,
        points: result.points,
        explanation: result.explanation,
      );
      GameState.addAnswer(record);

      setState(() {
        _correctIndex = result.correctIndex;
        _submitting = false;
      });
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      replaceWith(context, ResultScreen(record: record));
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final low = _timeLeft <= 5;
    return PulseBackground(
      appBar: paBar(
        'Quiz',
        actions: [
          if (GameState.isHost)
            IconButton(
              tooltip: 'Pause and open Host View',
              onPressed: _openingHost || _selected != null ? null : _openHost,
              icon: const Icon(Icons.dashboard_outlined),
            ),
        ],
      ),
      child: _paused
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.pause_circle_outline,
                      size: 64,
                      color: PA.neon,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Quiz paused',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => goTo(context, const PulseModeScreen()),
                      icon: const Icon(Icons.poll_outlined),
                      label: const Text('Pulse Mode'),
                    ),
                  ],
                ),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Q${GameState.index + 1} / ${GameState.total}',
                          style: const TextStyle(
                            color: PA.muted,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          width: 54,
                          height: 54,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              TweenAnimationBuilder<double>(
                                tween: Tween(
                                  begin: 1.0,
                                  end: _timeLeft / _seconds,
                                ),
                                duration: motionDuration(
                                  context,
                                  const Duration(milliseconds: 900),
                                ),
                                builder: (_, v, __) =>
                                    CircularProgressIndicator(
                                      value: v,
                                      color: low ? PA.red : PA.neon,
                                      backgroundColor: PA.card,
                                      strokeWidth: 5,
                                    ),
                              ),
                              Text(
                                '${_timeLeft}s',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: low ? PA.red : Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Quiz Question',
                      style: TextStyle(color: PA.muted),
                    ),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      key: ValueKey('q-${GameState.index}'),
                      child: PulseCard(
                        child: Text(
                          q.text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    QuestionInput(
                      options: q.options,
                      selected: _selected,
                      correctIndex: _correctIndex,
                      onSelected: _submit,
                    ),
                    if (_error != null) ...[
                      Text(_error!, style: const TextStyle(color: PA.red)),
                      TextButton(
                        onPressed: () {
                          final choice = _selected!;
                          _selected = null;
                          _submit(choice);
                        },
                        child: const Text('Retry submission'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}
