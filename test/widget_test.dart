import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:ritim_oyunu/main.dart';
import 'package:ritim_oyunu/providers/game_provider.dart';

void main() {
  testWidgets('Game screen loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => GameProvider(),
        child: const RhythmMentorApp(),
      ),
    );

    // Başlık görünüyor mu?
    expect(find.text('Ritim Ustası'), findsOneWidget);

    // Başla butonu görünüyor mu?
    expect(find.text('Başla!'), findsOneWidget);
  });
}
