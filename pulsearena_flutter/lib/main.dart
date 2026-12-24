import 'package:material_ui/material_ui.dart';

import 'screens/greetings_screen.dart';
import 'shared/theme.dart';
import 'providers/session_provider.dart';

void main() => runApp(const PulseArenaApp());

class PulseArenaApp extends StatelessWidget {
  const PulseArenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SessionScope(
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
        home: const GreetingsScreen(),
      ),
    );
  }
}
