import 'package:material_ui/material_ui.dart';

import '../models/student_profile.dart';
import '../protocol.dart';
import 'edit_profile_screen.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<StudentProfile> _future = kProtocol.fetchProfile();

  void _reload() => setState(() => _future = kProtocol.fetchProfile());

  Future<void> _edit(StudentProfile p) async {
    final saved = await pushAnimated<bool>(
      context,
      EditProfileScreen(profile: p),
    );
    if (mounted && saved == true) _reload();
  }

  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: PA.neon, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: PA.muted)),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(label, style: const TextStyle(fontSize: 12, color: PA.muted)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PulseBackground(
      appBar: paBar('My Profile'),
      child: FutureBuilder<StudentProfile>(
        future: _future,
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
          final p = snap.data!;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              FadeSlideIn(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 44,
                      backgroundColor: PA.violet,
                      child: Text(
                        p.initials,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${p.branch} · Year ${p.year}',
                      style: const TextStyle(color: PA.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              FadeSlideIn(
                delayMs: 150,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: PA.card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: PA.purple.withAlpha(120)),
                  ),
                  child: Column(
                    children: [
                      _row(Icons.school, 'College', p.college),
                      const Divider(height: 1),
                      _row(Icons.account_tree, 'Branch', p.branch),
                      const Divider(height: 1),
                      _row(Icons.calendar_today, 'Year', '${p.year}'),
                      const Divider(height: 1),
                      _row(Icons.email_outlined, 'Email', p.email),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                delayMs: 250,
                child: PulseCard(
                  child: Row(
                    children: [
                      _stat('${p.quizzesPlayed}', 'Quizzes'),
                      _stat('${p.bestScore}', 'Best score'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FadeSlideIn(
                delayMs: 350,
                child: GradientButton(
                  label: 'Edit Profile',
                  onPressed: () => _edit(p),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
