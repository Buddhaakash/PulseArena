import 'package:material_ui/material_ui.dart';

import '../models/student_profile.dart';
import '../protocol.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';

class EditProfileScreen extends StatefulWidget {
  final StudentProfile profile;
  const EditProfileScreen({super.key, required this.profile});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final _name = TextEditingController(text: widget.profile.name);
  late final _college = TextEditingController(text: widget.profile.college);
  late final _branch = TextEditingController(text: widget.profile.branch);
  late final _year = TextEditingController(text: '${widget.profile.year}');
  late final _email = TextEditingController(text: widget.profile.email);
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _college.dispose();
    _branch.dispose();
    _year.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final year = int.tryParse(_year.text.trim());
    if (_name.text.trim().isEmpty) {
      showError(context, 'Name is required');
      return;
    }
    if (year == null || year < 1 || year > 6) {
      showError(context, 'Enter a year between 1 and 6');
      return;
    }
    setState(() => _busy = true);
    try {
      await kProtocol.saveProfile({
        'name': _name.text.trim(),
        'college': _college.text.trim(),
        'branch': _branch.text.trim(),
        'year': year,
        'email': _email.text.trim(),
      });
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showError(context, e);
    }
  }

  Widget _field(TextEditingController c, String label, {TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: c,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: PA.card,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PulseBackground(
      appBar: paBar('Edit Profile'),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _field(_name, 'Full name'),
          _field(_college, 'College'),
          _field(_branch, 'Branch'),
          _field(_year, 'Year', type: TextInputType.number),
          _field(_email, 'Email', type: TextInputType.emailAddress),
          const SizedBox(height: 10),
          GradientButton(
            label: _busy ? 'Saving...' : 'Save',
            onPressed: _busy ? null : _save,
          ),
        ],
      ),
    );
  }
}
