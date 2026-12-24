import 'package:material_ui/material_ui.dart';

import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class UseCasesScreen extends StatelessWidget {
  const UseCasesScreen({super.key});
  static const cases = <(IconData, String, String)>[
    (
      Icons.school,
      'Classrooms',
      'Live quizzes and “did you understand?” checks',
    ),
    (
      Icons.celebration,
      'College fests and events',
      'Audience games and live voting',
    ),
    (Icons.mic, 'Conferences and talks', 'Live audience polls and mood'),
    (Icons.groups, 'Team events and icebreakers', 'Quick competitive fun'),
    (
      Icons.account_balance,
      'Community meetings',
      'Quickly gauge how the room feels',
    ),
  ];
  @override
  Widget build(BuildContext context) => PulseBackground(
    appBar: paBar('Use Cases'),
    child: ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: cases.length,
      itemBuilder: (context, i) {
        final (icon, title, detail) = cases[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: FadeSlideIn(
            delayMs: i * 80,
            child: PulseCard(
              child: Row(
                children: [
                  Icon(icon, color: PA.neon, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(detail, style: const TextStyle(color: PA.muted)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
