import 'package:flutter_test/flutter_test.dart';
import 'package:lab05_xylophone/main.dart';

void main() {
  testWidgets(
    'Seven note buttons trigger the correct asset index in tap order',
    (tester) async {
      final played = <int>[];
      await tester.pumpWidget(
        XylophoneApp(playNote: (index) async => played.add(index)),
      );

      for (final note in ['Do', 'Re', 'Mi', 'Fa', 'Sol', 'La', 'Si', 'Do']) {
        await tester.tap(find.text(note));
        await tester.pump();
      }

      expect(played, [0, 1, 2, 3, 4, 5, 6, 0]);
      expect(find.text('Nốt vừa chạm: Do · C5'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
