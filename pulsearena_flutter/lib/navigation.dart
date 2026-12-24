import 'package:material_ui/material_ui.dart';

import '../screens/lobby_screen.dart';
import 'interactions.dart';

PageRouteBuilder<T> animatedRoute<T>(BuildContext context, Widget page) {
  final duration = motionDuration(context, const Duration(milliseconds: 280));
  return PageRouteBuilder<T>(
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, animation, __, child) {
      final eased = animation.drive(CurveTween(curve: Curves.easeOutCubic));
      return FadeTransition(
        opacity: eased,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.035, 0.015),
            end: Offset.zero,
          ).animate(eased),
          child: child,
        ),
      );
    },
  );
}

Future<T?> pushAnimated<T>(BuildContext context, Widget page) =>
    Navigator.of(context).push(animatedRoute<T>(context, page));

void goTo(BuildContext c, Widget page) => pushAnimated<void>(c, page);

void replaceWith(BuildContext c, Widget page) =>
    Navigator.of(c).pushReplacement(animatedRoute<void>(c, page));

void resetToLobby(BuildContext c) => Navigator.pushAndRemoveUntil(
  c,
  animatedRoute<void>(c, const LobbyScreen()),
  (r) => r.isFirst,
);

void showError(BuildContext c, Object e) =>
    ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(e.toString())));

PreferredSizeWidget paBar(
  String title, {
  Color color = Colors.black,
  List<Widget>? actions,
}) {
  return AppBar(
    backgroundColor: color,
    surfaceTintColor: Colors.transparent,
    foregroundColor: Colors.white,
    elevation: 0,
    title: Text(title),
    actions: actions,
  );
}
