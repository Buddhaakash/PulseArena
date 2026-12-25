import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pulsearena_client/pulsearena_client.dart' as pod;
import 'package:qr_flutter/qr_flutter.dart';

import 'arena_session.dart';
import 'local_profile_store.dart';
import 'navigation.dart' show paBar;
import 'profile_screen.dart';
import 'qr_scanner_screen.dart';
import 'settings.dart';
import 'settings_screen.dart';
import 'theme.dart';
import 'widgets.dart';

class ArenaScope extends InheritedNotifier<ArenaSession> {
  const ArenaScope({
    super.key,
    required ArenaSession session,
    required super.child,
  }) : super(notifier: session);

  static ArenaSession of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ArenaScope>()!.notifier!;
}

class ArenaRoot extends StatelessWidget {
  const ArenaRoot({super.key});

  @override
  Widget build(BuildContext context) {
    final session = ArenaScope.of(context);
    return session.code == null ? const ArenaHome() : const ArenaRoomScreen();
  }
}

class ArenaHome extends StatelessWidget {
  const ArenaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return PulseBackground(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              children: [
                const PulseLogo(),
                const SizedBox(height: 16),
                const Text(
                  'Many phones. One room. One pulse.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ArenaHostSetup(),
                    ),
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text('Create room'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ArenaJoinScreen(),
                    ),
                  ),
                  icon: const Icon(Icons.login),
                  label: const Text('Join room'),
                ),
                const SizedBox(height: 24),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    TextButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ProfileScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.person_outline),
                      label: const Text('Student profile'),
                    ),
                    TextButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const SettingsScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.settings_outlined),
                      label: const Text('Settings'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ArenaJoinScreen extends StatefulWidget {
  const ArenaJoinScreen({super.key});

  @override
  State<ArenaJoinScreen> createState() => _ArenaJoinScreenState();
}

class _ArenaJoinScreenState extends State<ArenaJoinScreen> {
  final _code = TextEditingController();
  final _name = TextEditingController();
  String? _validation;

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    try {
      final profile = await LocalProfileStore.load();
      if (mounted && _name.text.isEmpty && profile.name != 'Student') {
        _name.text = profile.name;
      }
    } catch (_) {
      // Joining remains available if local storage is unavailable.
    }
  }

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final code = _code.text.trim().toUpperCase();
    if (!RegExp(r'^[A-Z2-9]{5}$').hasMatch(code) ||
        _name.text.trim().isEmpty ||
        _name.text.trim().length > 24) {
      setState(
        () => _validation =
            'Enter a 5-character code and a name of up to 24 characters.',
      );
      return;
    }
    setState(() => _validation = null);
    final success = await ArenaScope.of(context).joinRoom(code, _name.text);
    if (mounted && success) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ArenaScope.of(context);
    return PulseBackground(
      appBar: paBar('Join room'),
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          TextField(
            controller: _code,
            textCapitalization: TextCapitalization.characters,
            maxLength: 5,
            decoration: const InputDecoration(
              labelText: 'Room code',
              border: OutlineInputBorder(),
            ),
          ),
          OutlinedButton.icon(
            onPressed: session.busy
                ? null
                : () async {
                    final code = await Navigator.of(context).push<String>(
                      MaterialPageRoute(
                        builder: (_) => const QrScannerScreen(),
                      ),
                    );
                    if (mounted && code != null) _code.text = code;
                  },
            icon: const Icon(Icons.qr_code_scanner),
            label: const Text('Scan QR code'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _name,
            maxLength: 24,
            decoration: const InputDecoration(
              labelText: 'Your name',
              border: OutlineInputBorder(),
            ),
          ),
          if (_validation ?? session.error case final message?)
            Text(message, style: const TextStyle(color: PA.red)),
          FilledButton(
            onPressed: session.busy ? null : _join,
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }
}

List<pod.QuestionInput> sampleQuestions() => [
  const pod.QuestionInput(
    prompt: 'Which planet is known as the Red Planet?',
    options: ['Venus', 'Mars', 'Jupiter', 'Mercury'],
    correctIndex: 1,
    durationSeconds: 30,
  ),
  const pod.QuestionInput(
    prompt: 'What is 7 × 8?',
    options: ['48', '54', '56', '64'],
    correctIndex: 2,
    durationSeconds: 30,
  ),
  const pod.QuestionInput(
    prompt: 'Which gas do plants absorb during photosynthesis?',
    options: ['Oxygen', 'Carbon dioxide', 'Nitrogen', 'Helium'],
    correctIndex: 1,
    durationSeconds: 30,
  ),
];

class ArenaHostSetup extends StatefulWidget {
  const ArenaHostSetup({super.key});

  @override
  State<ArenaHostSetup> createState() => _ArenaHostSetupState();
}

class _ArenaHostSetupState extends State<ArenaHostSetup> {
  final _questions = sampleQuestions();

  Future<void> _edit([int? index]) async {
    final old = index == null ? null : _questions[index];
    var prompt = old?.prompt ?? '';
    final options = List.generate(
      4,
      (i) => old != null && i < old.options.length ? old.options[i] : '',
    );
    var correct = old?.correctIndex ?? 0;
    String? validation;
    final result = await showDialog<pod.QuestionInput>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Quiz question'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: prompt,
                  maxLength: 500,
                  onChanged: (value) => prompt = value,
                  decoration: const InputDecoration(labelText: 'Question'),
                ),
                for (var i = 0; i < 4; i++)
                  TextFormField(
                    initialValue: options[i],
                    onChanged: (value) => options[i] = value,
                    decoration: InputDecoration(labelText: 'Option ${i + 1}'),
                  ),
                DropdownButton<int>(
                  value: correct,
                  items: [
                    for (var i = 0; i < 4; i++)
                      DropdownMenuItem(
                        value: i,
                        child: Text('Correct option ${i + 1}'),
                      ),
                  ],
                  onChanged: (value) => setDialogState(() => correct = value!),
                ),
                if (validation != null)
                  Text(validation!, style: const TextStyle(color: PA.red)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final values = options.map((v) => v.trim()).toList();
                if (prompt.trim().isEmpty || values.any((v) => v.isEmpty)) {
                  setDialogState(
                    () => validation = 'Enter a question and all four options.',
                  );
                  return;
                }
                Navigator.pop(
                  context,
                  pod.QuestionInput(
                    prompt: prompt.trim(),
                    options: values,
                    correctIndex: correct,
                    durationSeconds: old?.durationSeconds ?? 30,
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (mounted && result != null) {
      setState(() {
        if (index == null) {
          _questions.add(result);
        } else {
          _questions[index] = result;
        }
      });
    }
  }

  Future<void> _create() async {
    final success = await ArenaScope.of(context).createRoom(_questions);
    if (mounted && success) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ArenaScope.of(context);
    return PulseBackground(
      appBar: paBar('Set up quiz'),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Edit the sample questions or add your own. Each question lasts 30 seconds.',
          ),
          for (var i = 0; i < _questions.length; i++)
            Card(
              child: ListTile(
                title: Text('${i + 1}. ${_questions[i].prompt}'),
                trailing: Wrap(
                  children: [
                    IconButton(
                      onPressed: session.busy ? null : () => _edit(i),
                      icon: const Icon(Icons.edit),
                      tooltip: 'Edit',
                    ),
                    if (_questions.length > 1)
                      IconButton(
                        onPressed: session.busy
                            ? null
                            : () => setState(() => _questions.removeAt(i)),
                        icon: const Icon(Icons.delete),
                        tooltip: 'Remove',
                      ),
                  ],
                ),
              ),
            ),
          OutlinedButton(
            onPressed: session.busy || _questions.length >= 50
                ? null
                : () => _edit(),
            child: const Text('Add question'),
          ),
          if (session.error != null)
            Text(session.error!, style: const TextStyle(color: PA.red)),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: session.busy ? null : _create,
            child: const Text('Create room'),
          ),
        ],
      ),
    );
  }
}

class ArenaRoomScreen extends StatelessWidget {
  const ArenaRoomScreen({super.key});

  Future<void> _pulse(BuildContext context, ArenaSession session) async {
    var value = 'How is the quiz going?';
    final prompt = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Start pulse'),
        content: TextFormField(
          initialValue: value,
          onChanged: (text) => value = text,
          maxLength: 200,
          decoration: const InputDecoration(labelText: 'Prompt'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (value.trim().isNotEmpty) {
                Navigator.pop(context, value.trim());
              }
            },
            child: const Text('Start'),
          ),
        ],
      ),
    );
    if (prompt != null) await session.startPulse(prompt);
  }

  @override
  Widget build(BuildContext context) {
    final session = ArenaScope.of(context);
    final room = session.room;
    final question = room?.currentQuestion;
    final index = room?.currentQuestionIndex;
    final answer = session.answers[index];
    final players = [...?room?.players]
      ..sort((a, b) {
        final score = b.score.compareTo(a.score);
        return score != 0 ? score : a.id.compareTo(b.id);
      });
    return PulseBackground(
      appBar: paBar(
        'Room ${session.code}',
        actions: [
          IconButton(
            tooltip: 'Leave room',
            icon: const Icon(Icons.logout),
            onPressed: session.busy
                ? null
                : () async {
                    final leave = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Leave this room?'),
                        content: Text(
                          session.isHost
                              ? 'Your host controls will be lost on this device.'
                              : 'You will leave this screen.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancel'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Leave'),
                          ),
                        ],
                      ),
                    );
                    if (leave == true) session.leave();
                  },
          ),
        ],
      ),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: SelectableText(
              session.code!,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                letterSpacing: 5,
              ),
            ),
          ),
          Center(
            child: Text(
              session.connected ? 'Live room' : 'Reconnecting…',
              style: const TextStyle(color: PA.muted),
            ),
          ),
          if (session.error != null) ...[
            Text(session.error!, style: const TextStyle(color: PA.red)),
            TextButton(
              onPressed: session.refresh,
              child: const Text('Refresh room'),
            ),
          ],
          if (room == null)
            const Center(child: CircularProgressIndicator())
          else ...[
            if (room.status == 'lobby') ...[
              const SizedBox(height: 12),
              Text(
                'Lobby · ${players.length} players',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              if (session.isHost) ...[
                const Text('Start the quiz when your players are ready.'),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: session.busy ? null : session.startQuiz,
                  child: const Text('Start quiz'),
                ),
                const SizedBox(height: 12),
                Center(
                  child: QrImageView(
                    data: session.code!,
                    size: 160,
                    backgroundColor: Colors.white,
                  ),
                ),
              ] else ...[
                const SizedBox(height: 12),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Icons.hourglass_empty),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'You joined the room. Waiting for the host to start the quiz. Questions will appear here automatically.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
            if (room.status == 'quiz') ...[
              if (question == null)
                const Text('Waiting for the host to start a question.')
              else ...[
                const SizedBox(height: 16),
                Text(
                  'Question ${question.questionIndex + 1}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  question.prompt,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text(
                  'Time limit: ${question.durationSeconds}s',
                  style: const TextStyle(color: PA.muted),
                ),
                for (var i = 0; i < question.options.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: OutlinedButton(
                      onPressed:
                          session.isHost ||
                              session.busy ||
                              !room.questionActive ||
                              answer != null
                          ? null
                          : () {
                              if (AppSettings.feedbackEnabled) {
                                unawaited(_answerFeedback());
                              }
                              session.submitAnswer(i);
                            },
                      child: Text(question.options[i]),
                    ),
                  ),
                if (answer != null)
                  Text(
                    answer.isCorrect
                        ? 'Correct! +${answer.points} points'
                        : 'Answer recorded',
                  ),
                if (room.revealedCorrectIndex != null &&
                    room.revealedCorrectIndex! < question.options.length)
                  Text(
                    'Correct answer: ${question.options[room.revealedCorrectIndex!]}',
                  ),
              ],
              if (session.isHost)
                if (room.questionActive)
                  FilledButton(
                    onPressed: session.busy ? null : session.endQuestion,
                    child: const Text('End question'),
                  )
                else if (index == null)
                  FilledButton(
                    onPressed: session.busy ? null : session.startFirstQuestion,
                    child: const Text('Start first question'),
                  )
                else if (session.hasNextQuestion)
                  FilledButton(
                    onPressed: session.busy ? null : session.nextQuestion,
                    child: const Text('Next question'),
                  )
                else
                  FilledButton(
                    onPressed: session.busy ? null : session.endRoom,
                    child: const Text('Finish quiz'),
                  ),
            ],
            if (room.status == 'pulse') ...[
              Text(
                room.pulsePrompt ?? 'Pulse',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Wrap(
                spacing: 8,
                children: [
                  for (final emoji in ['👍', '🔥', '😴', '❓'])
                    OutlinedButton(
                      onPressed: session.isHost || session.busy
                          ? null
                          : () => session.sendPulse(emoji),
                      child: Text('$emoji ${room.pulseCounts[emoji] ?? 0}'),
                    ),
                ],
              ),
            ],
            if (room.status == 'finished')
              Text(
                players.isEmpty
                    ? 'Room finished'
                    : 'Winner: ${players.first.name}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            if (session.isHost && room.status != 'finished') ...[
              if (room.status != 'pulse')
                OutlinedButton(
                  onPressed: session.busy
                      ? null
                      : () => _pulse(context, session),
                  child: const Text('Start pulse'),
                ),
              TextButton(
                onPressed: session.busy ? null : session.endRoom,
                child: const Text('Finish room'),
              ),
            ],
            const Divider(height: 32),
            Text('Leaderboard', style: Theme.of(context).textTheme.titleLarge),
            for (var i = 0; i < players.length; i++)
              ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text(players[i].name),
                trailing: Text('${players[i].score} pts'),
              ),
          ],
        ],
      ),
    );
  }
}

Future<void> _answerFeedback() async {
  try {
    await SystemSound.play(SystemSoundType.click);
    await HapticFeedback.selectionClick();
  } catch (_) {
    // Feedback is optional and may be unavailable on some platforms.
  }
}
