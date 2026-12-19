import 'package:flutter_test/flutter_test.dart';
import 'package:pulsearena/main.dart';

void main() {
  testWidgets('shows the PulseArena scaffold', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('PulseArena'), findsOneWidget);
    expect(find.text('Enter your name'), findsOneWidget);
  });
}
