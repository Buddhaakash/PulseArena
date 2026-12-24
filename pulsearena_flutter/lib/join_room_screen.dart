import 'package:material_ui/material_ui.dart';

import '../game_state.dart';
import '../protocol.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import 'lobby_screen.dart';
import 'qr_scanner_screen.dart';

class JoinRoomScreen extends StatefulWidget {
  const JoinRoomScreen({super.key});
  @override
  State<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends State<JoinRoomScreen> {
  final _code = TextEditingController();
  final _nickname = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    try {
      final profile = await kProtocol.fetchProfile();
      if (mounted && _nickname.text.isEmpty) _nickname.text = profile.name;
    } catch (_) {
      // A nickname can still be entered manually.
    }
  }

  Future<void> _scan() async {
    final code = await pushAnimated<String>(context, const QrScannerScreen());
    if (mounted && code != null) _code.text = code;
  }

  @override
  void dispose() {
    _code.dispose();
    _nickname.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final code = _code.text.trim();
    if (!RegExp(r'^\d{4}$').hasMatch(code)) {
      showError(context, 'Enter the four-digit room code');
      return;
    }
    final name = _nickname.text.trim();
    if (name.isEmpty) {
      showError(context, 'Enter a nickname');
      return;
    }
    setState(() => _busy = true);
    try {
      final playerId = await kProtocol.joinRoom(code, name);
      GameState.roomId = code;
      GameState.playerId = playerId;
      GameState.isHost = false;
      if (mounted) replaceWith(context, const LobbyScreen());
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        showError(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) => PulseBackground(
    appBar: paBar('Join Room'),
    child: ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const FadeSlideIn(
          child: PulseCard(
            child: Column(
              children: [
                Icon(Icons.meeting_room_outlined, size: 64, color: PA.neon),
                SizedBox(height: 12),
                Text(
                  'Enter the code shared by your host.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _code,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) {
            if (!_busy) _join();
          },
          decoration: const InputDecoration(
            labelText: 'Room code',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _busy ? null : _scan,
          icon: const Icon(Icons.qr_code_scanner),
          label: const Text('Scan QR code'),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _nickname,
          maxLength: 40,
          decoration: const InputDecoration(
            labelText: 'Nickname',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        GradientButton(
          label: _busy ? 'Joining...' : 'Join',
          onPressed: _busy ? null : _join,
        ),
      ],
    ),
  );
}
