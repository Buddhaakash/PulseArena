import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../models/subject.dart';
import '../protocol.dart';
import 'lobby_screen.dart';
import '../shared/interactions.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class SubjectSelectScreen extends StatefulWidget {
  const SubjectSelectScreen({super.key});
  @override
  State<SubjectSelectScreen> createState() => _SubjectSelectScreenState();
}

class _SubjectSelectScreenState extends State<SubjectSelectScreen> {
  late final Future<List<Subject>> _subjects = kProtocol.fetchSubjects();
  final Set<String> _picked = {};
  String? _subjectId;
  bool _busy = false;

  void _toggle(String conceptId) {
    setState(() {
      if (!_picked.remove(conceptId)) _picked.add(conceptId);
    });
  }

  // R3, R4: the host's profile name, and only the picked concepts.
  Future<void> _create() async {
    setState(() => _busy = true);
    try {
      final profile = await kProtocol.fetchProfile();
      final ticket = await kProtocol.createRoom(_picked.toList(), profile.name);
      GameState.roomId = ticket.roomId;
      GameState.playerId = ticket.playerId;
      GameState.isHost = true;
      if (!mounted) return;
      replaceWith(context, const LobbyScreen());
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PulseBackground(
      appBar: paBar('Choose Topics'),
      child: FutureBuilder<List<Subject>>(
        future: _subjects,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Text(
                '${snap.error}',
                style: const TextStyle(color: PA.red),
              ),
            );
          }
          if (!snap.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: PA.violet),
            );
          }
          final subjects = snap.data!;
          if (subjects.isEmpty) {
            return const Center(child: Text('No subjects are available.'));
          }
          final currentId = _subjectId ?? subjects.first.id;
          final current = subjects.firstWhere((s) => s.id == currentId);

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const FadeSlideIn(
                  child: Text(
                    'Pick a subject, then the concepts you want to quiz on.',
                    style: TextStyle(color: PA.muted),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 48,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: subjects.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final s = subjects[i];
                      final n = s.concepts
                          .where((c) => _picked.contains(c.id))
                          .length;
                      return ChoiceChip(
                        label: Text(n == 0 ? s.name : '${s.name} ($n)'),
                        selected: s.id == currentId,
                        onSelected: (_) => setState(() => _subjectId = s.id),
                        selectedColor: PA.purple,
                        backgroundColor: PA.card,
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: AnimatedSwitcher(
                      duration: motionDuration(
                        context,
                        const Duration(milliseconds: 240),
                      ),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.04),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: Wrap(
                        key: ValueKey(current.id),
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (final c in current.concepts)
                            FilterChip(
                              label: Text(c.name),
                              selected: _picked.contains(c.id),
                              onSelected: (_) => _toggle(c.id),
                              selectedColor: PA.violet,
                              checkmarkColor: Colors.white,
                              backgroundColor: PA.card,
                              labelStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                AnimatedSwitcher(
                  duration: motionDuration(
                    context,
                    const Duration(milliseconds: 180),
                  ),
                  child: Text(
                    '${_picked.length} concept(s) selected',
                    key: ValueKey(_picked.length),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: PA.muted),
                  ),
                ),
                const SizedBox(height: 12),
                GradientButton(
                  label: _busy
                      ? 'Creating...'
                      : 'Create Room (${_picked.length} selected)',
                  onPressed: (_picked.isEmpty || _busy) ? null : _create,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
