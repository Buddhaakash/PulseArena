import 'package:material_ui/material_ui.dart';

import 'join_room_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'subject_select_screen.dart';
import 'use_cases_screen.dart';
import '../shared/interactions.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _navItem(IconData icon, String label, VoidCallback onTap) {
    return PressFeedback(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: PA.neon),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: PA.muted)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PulseBackground(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const FadeSlideIn(child: PulseLogo(size: 90)),
            const Spacer(),
            FadeSlideIn(
              delayMs: 150,
              child: GradientButton(
                label: 'Join a Room',
                onPressed: () => goTo(context, const JoinRoomScreen()),
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideIn(
              delayMs: 250,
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
                  onPressed: () => goTo(context, const SubjectSelectScreen()),
                  child: const Text(
                    'Create Room',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideIn(
              delayMs: 350,
              child: OutlinedButton.icon(
                onPressed: () => goTo(context, const UseCasesScreen()),
                icon: const Icon(Icons.lightbulb_outline),
                label: const Text('Use Cases'),
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navItem(Icons.info_outline, 'About', () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'PulseArena',
                    applicationVersion: '1.0.0',
                    children: const [
                      Text('Interactive. Engaging. Unforgettable.'),
                    ],
                  );
                }),
                _navItem(
                  Icons.person,
                  'Profile',
                  () => goTo(context, const ProfileScreen()),
                ),
                _navItem(
                  Icons.settings,
                  'Settings',
                  () => goTo(context, const SettingsScreen()),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
