import 'package:flutter/material.dart';

import 'arena_screens.dart';
import 'arena_session.dart';
import 'theme.dart';

void main() => runApp(const PulseArenaApp());

class PulseArenaApp extends StatefulWidget {
  const PulseArenaApp({super.key, this.session});

  /// An optional session for widget tests.
  final ArenaSession? session;

  @override
  State<PulseArenaApp> createState() => _PulseArenaAppState();
}

class _PulseArenaAppState extends State<PulseArenaApp>
    with WidgetsBindingObserver {
  late final ArenaSession _session =
      widget.session ?? ArenaSession(ServerpodArenaApi());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _session.refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (widget.session == null) _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ArenaScope(
      session: _session,
      child: MaterialApp(
        title: 'PulseArena',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: PA.bg,
          colorScheme: const ColorScheme.dark(
            primary: PA.purple,
            secondary: PA.violet,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.black,
            surfaceTintColor: Colors.transparent,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: const ArenaRoot(),
      ),
    );
  }
}
