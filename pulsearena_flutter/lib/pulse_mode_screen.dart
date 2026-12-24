import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../models/pulse_state.dart';
import '../protocol.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import '../widgets/pulse_results_chart.dart';

/// A live room poll. The server owns votes and returns each player's choice.
class PulseModeScreen extends StatefulWidget {
  const PulseModeScreen({super.key});
  @override
  State<PulseModeScreen> createState() => _PulseModeScreenState();
}

class _PulseModeScreenState extends State<PulseModeScreen> {
  PulseState? _pulse;
  String? _error;
  bool _loaded = false;
  bool _busy = false;
  bool _refreshing = false;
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
    if (_refreshing || _busy) return;
    _refreshing = true;
    try {
      final pulse = await kProtocol.fetchPulse(
        GameState.roomId,
        GameState.playerId,
      );
      if (mounted)
        setState(() {
          _pulse = pulse;
          _loaded = true;
          _error = null;
        });
    } catch (e) {
      if (mounted)
        setState(() {
          _error = e.toString();
          _loaded = true;
        });
    } finally {
      _refreshing = false;
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        // Wait for an in-flight refresh before fetching the updated poll.
        while (_refreshing && mounted) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
        if (mounted) await _refresh();
      }
    }
  }

  Future<void> _create() async {
    final draft = await showDialog<(String, List<String>)>(
      context: context,
      builder: (_) => const _PollEditor(),
    );
    if (draft == null || !mounted) return;
    await _run(
      () => kProtocol.createPulse(
        GameState.roomId,
        GameState.playerId,
        draft.$1,
        draft.$2,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pulse = _pulse;
    return PulseBackground(
      appBar: paBar('Pulse Mode'),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (!_loaded) const Center(child: CircularProgressIndicator()),
          if (_error != null) ...[
            Text(_error!, style: const TextStyle(color: PA.red)),
            TextButton(onPressed: _refresh, child: const Text('Retry')),
          ],
          if (_loaded && _error == null && pulse == null)
            const PulseCard(
              child: Column(
                children: [
                  Icon(Icons.poll_outlined, color: PA.neon, size: 48),
                  SizedBox(height: 12),
                  Text(
                    'No pulse poll yet',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'The host can open a quick vote or mood check here.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          if (pulse != null) ...[
            Text(
              pulse.isOpen ? '●  Voting open' : 'Voting closed',
              style: TextStyle(color: pulse.isOpen ? PA.green : PA.muted),
            ),
            const SizedBox(height: 12),
            Text(
              pulse.question,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (pulse.isMood) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var i = 0; i < MoodCheck.options.length; i++)
                    ChoiceChip(
                      label: Text(
                        '${MoodCheck.options[i]}  ${MoodCheck.labels[i]}',
                      ),
                      selected: pulse.myVote == i,
                      onSelected: !pulse.isOpen || pulse.myVote != null || _busy
                          ? null
                          : (_) => _run(
                              () => kProtocol.votePulse(
                                GameState.roomId,
                                GameState.playerId,
                                pulse.id,
                                i,
                              ),
                            ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              PulseCard(child: PulseResultsChart(pulse: pulse)),
            ] else
              for (var i = 0; i < pulse.options.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: PulseCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                pulse.options[i],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (pulse.myVote == i)
                              const Icon(Icons.check_circle, color: PA.green),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: 0,
                            end: pulse.totalVotes == 0
                                ? 0
                                : pulse.counts[i] / pulse.totalVotes,
                          ),
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 350),
                          builder: (_, value, __) => LinearProgressIndicator(
                            value: value,
                            color: PA.violet,
                            backgroundColor: PA.bg,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${pulse.counts[i]} vote(s)',
                          style: const TextStyle(color: PA.muted),
                        ),
                        if (pulse.isOpen && pulse.myVote == null)
                          TextButton(
                            onPressed: _busy
                                ? null
                                : () => _run(
                                    () => kProtocol.votePulse(
                                      GameState.roomId,
                                      GameState.playerId,
                                      pulse.id,
                                      i,
                                    ),
                                  ),
                            child: const Text('Vote'),
                          ),
                      ],
                    ),
                  ),
                ),
            Text(
              '${pulse.totalVotes} total votes',
              style: const TextStyle(color: PA.muted),
            ),
            if (GameState.isHost && pulse.isOpen)
              TextButton(
                onPressed: _busy
                    ? null
                    : () => _run(
                        () => kProtocol.closePulse(
                          GameState.roomId,
                          GameState.playerId,
                          pulse.id,
                        ),
                      ),
                child: const Text('Close poll'),
              ),
          ],
          if (GameState.isHost &&
              _loaded &&
              _error == null &&
              (pulse == null || !pulse.isOpen)) ...[
            const SizedBox(height: 16),
            GradientButton(
              label: 'Create poll',
              onPressed: _busy ? null : _create,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy
                  ? null
                  : () => _run(
                      () => kProtocol.createPulse(
                        GameState.roomId,
                        GameState.playerId,
                        MoodCheck.question,
                        MoodCheck.options,
                      ),
                    ),
              icon: const Icon(Icons.emoji_emotions_outlined),
              label: const Text('Start mood check'),
            ),
          ],
        ],
      ),
    );
  }
}

class _PollEditor extends StatefulWidget {
  const _PollEditor();
  @override
  State<_PollEditor> createState() => _PollEditorState();
}

class _PollEditorState extends State<_PollEditor> {
  final _question = TextEditingController();
  final _options = [TextEditingController(), TextEditingController()];
  String? _error;
  @override
  void dispose() {
    _question.dispose();
    for (final c in _options) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final question = _question.text.trim();
    final options = _options.map((c) => c.text.trim()).toList();
    if (question.isEmpty ||
        options.any((s) => s.isEmpty) ||
        options.toSet().length != options.length) {
      setState(
        () => _error = 'Enter a question and distinct, non-empty options.',
      );
      return;
    }
    Navigator.pop(context, (question, options));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Create pulse poll'),
    content: SizedBox(
      width: 360,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _question,
              decoration: const InputDecoration(
                labelText: 'Question or mood check',
              ),
            ),
            for (var i = 0; i < _options.length; i++)
              TextField(
                controller: _options[i],
                decoration: InputDecoration(labelText: 'Option ${i + 1}'),
              ),
            if (_options.length < 6)
              TextButton(
                onPressed: () =>
                    setState(() => _options.add(TextEditingController())),
                child: const Text('Add option'),
              ),
            if (_options.length > 2)
              TextButton(
                onPressed: () =>
                    setState(() => _options.removeLast().dispose()),
                child: const Text('Remove last option'),
              ),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: PA.red)),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      TextButton(onPressed: _submit, child: const Text('Open poll')),
    ],
  );
}
