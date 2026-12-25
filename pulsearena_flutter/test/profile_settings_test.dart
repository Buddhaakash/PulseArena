import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulsearena/main.dart';
import 'package:pulsearena/settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('student details and settings are available from the home page', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await AppSettings.load();
    await tester.pumpWidget(const PulseArenaApp());
    await tester.pump();

    Future<void> navigate() async {
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
    }

    await tester.tap(find.text('Student profile'));
    await navigate();
    expect(find.text('My Profile'), findsOneWidget);
    expect(find.text('Student information'), findsOneWidget);
    await tester.ensureVisible(find.text('Edit Profile'));
    await tester.tap(find.text('Edit Profile'));
    await navigate();
    await tester.enterText(find.byType(TextField).first, 'Anita');
    await tester.ensureVisible(find.text('Save'));
    await tester.tap(find.text('Save'));
    await navigate();
    expect(find.text('Anita'), findsOneWidget);

    await tester.pageBack();
    await navigate();
    await tester.tap(find.text('Settings'));
    await navigate();
    expect(find.text('Student profile'), findsOneWidget);
    await tester.tap(find.byType(SwitchListTile));
    await navigate();
    expect(AppSettings.feedbackEnabled, isFalse);
    await AppSettings.load();
    expect(AppSettings.feedbackEnabled, isFalse);

    await tester.pageBack();
    await navigate();
    await tester.tap(find.text('Join room'));
    await navigate();
    expect(find.text('Anita'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
