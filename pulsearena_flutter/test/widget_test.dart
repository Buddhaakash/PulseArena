import 'package:flutter_test/flutter_test.dart';
import 'package:pulsearena/main.dart';
import 'package:pulsearena/join_room_screen.dart';

void main() {
  testWidgets('PulseArena starts', (tester) async {
    await tester.pumpWidget(const PulseArenaApp());
    expect(find.byType(PulseArenaApp), findsOneWidget);
    expect(find.text('Choose how to connect'), findsOneWidget);
  });

  testWidgets('demo connection opens the join screen', (tester) async {
    await tester.pumpWidget(const PulseArenaApp());
    await tester.tap(find.text('Connect'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Continue'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Join a Room'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byType(JoinRoomScreen), findsOneWidget);
    expect(find.text('Room code'), findsOneWidget);
  });
}
