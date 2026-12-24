import 'package:material_ui/material_ui.dart';

import '../client.dart';
import '../protocol.dart';
import '../shared/navigation.dart';
import '../shared/theme.dart';
import '../shared/widgets.dart';
import 'home_screen.dart';

class GreetingsScreen extends StatefulWidget {
  const GreetingsScreen({super.key});
  @override
  State<GreetingsScreen> createState() => _GreetingsScreenState();
}

class _GreetingsScreenState extends State<GreetingsScreen> {
  final _url = TextEditingController(text: kDefaultServerUrl);
  bool _demo = true;
  bool _busy = false;
  String? _message;
  String? _error;

  @override
  void dispose() {
    _url.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    final url = _url.text.trim();
    final normalized = url.contains('://') ? url : 'http://$url';
    final uri = Uri.tryParse(normalized);
    if (!_demo &&
        (uri == null ||
            !uri.hasAuthority ||
            !['http', 'https'].contains(uri.scheme))) {
      setState(() => _error = 'Enter a valid server URL.');
      return;
    }
    ServerClient.instance
      ..useDemo = _demo
      ..baseUrl = normalized.replaceFirst(RegExp(r'/+$'), '');
    setState(() {
      _busy = true;
      _error = null;
      _message = null;
    });
    try {
      final message = await kProtocol.greeting();
      if (mounted) setState(() => _message = message);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => PulseBackground(
    child: LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - 48).clamp(0.0, double.infinity),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const FadeSlideIn(child: PulseLogo(size: 92)),
                  const SizedBox(height: 24),
                  if (_message != null) ...[
                    FadeSlideIn(
                      child: Text(
                        _message!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    GradientButton(
                      label: 'Continue',
                      onPressed: () => replaceWith(context, const HomeScreen()),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _message = null),
                      child: const Text('Change connection'),
                    ),
                  ] else ...[
                    const Text(
                      'Choose how to connect',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: true, label: Text('Demo')),
                        ButtonSegment(value: false, label: Text('Server')),
                      ],
                      selected: {_demo},
                      onSelectionChanged: _busy
                          ? null
                          : (value) => setState(() {
                              _demo = value.first;
                              _error = null;
                            }),
                    ),
                    const SizedBox(height: 16),
                    if (!_demo) ...[
                      TextField(
                        controller: _url,
                        decoration: const InputDecoration(
                          labelText: 'Server URL',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Android emulator: 10.0.2.2:8080. On a phone, use your computer’s LAN address.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: PA.muted, fontSize: 12),
                      ),
                    ] else
                      const Text(
                        'Try the quiz flow on this device.',
                        style: TextStyle(color: PA.muted),
                      ),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          _error!,
                          style: const TextStyle(color: PA.red),
                        ),
                      ),
                    const SizedBox(height: 16),
                    if (_busy)
                      const CircularProgressIndicator()
                    else
                      GradientButton(label: 'Connect', onPressed: _connect),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
