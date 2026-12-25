import 'package:flutter/material.dart';

import 'settings.dart';
import 'navigation.dart';
import 'theme.dart';
import 'widgets.dart';
import 'profile_screen.dart';
import 'use_cases_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _saving = false;

  Future<void> _setFeedback(bool enabled) async {
    setState(() => _saving = true);
    try {
      await AppSettings.setFeedbackEnabled(enabled);
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => PulseBackground(
    appBar: paBar('Settings'),
    child: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: PA.card,
          child: ListTile(
            leading: const Icon(Icons.person, color: PA.neon),
            title: const Text('Student profile'),
            onTap: () => goTo(context, const ProfileScreen()),
          ),
        ),
        Card(
          color: PA.card,
          child: SwitchListTile(
            secondary: const Icon(Icons.vibration, color: PA.neon),
            title: const Text('Answer feedback'),
            subtitle: const Text('Sound and vibration when submitting'),
            value: AppSettings.feedbackEnabled,
            onChanged: _saving ? null : _setFeedback,
          ),
        ),
        Card(
          color: PA.card,
          child: ListTile(
            leading: const Icon(Icons.lightbulb_outline, color: PA.neon),
            title: const Text('Use Cases'),
            onTap: () => goTo(context, const UseCasesScreen()),
          ),
        ),
        Card(
          color: PA.card,
          child: ListTile(
            leading: const Icon(Icons.help_outline, color: PA.neon),
            title: const Text('Help'),
            onTap: () => showDialog<void>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('How to play'),
                content: const Text(
                  'Set your student profile. Create a room by choosing concepts, or join with a room code. The host starts the quiz. After each answer, review the explanation and continue to the rankings.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
          ),
        ),
        Card(
          color: PA.card,
          child: ListTile(
            leading: const Icon(Icons.info_outline, color: PA.neon),
            title: const Text('About PulseArena'),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'PulseArena',
              applicationVersion: '1.0.0',
            ),
          ),
        ),
      ],
    ),
  );
}
