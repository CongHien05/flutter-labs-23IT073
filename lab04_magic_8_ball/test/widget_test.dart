import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab04_magic_8_ball/main.dart';

void main() {
  testWidgets(
    'The ball answers in Vietnamese and never repeats the last answer',
    (tester) async {
      expect(answers.toSet().length, greaterThanOrEqualTo(15));
      tester.view.physicalSize = const Size(390, 850);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const Magic8BallApp());
      expect(find.text('Bạn muốn hỏi gì?'), findsOneWidget);

      String? previous;
      for (var i = 1; i <= 12; i++) {
        await tester.tap(find.text(i == 2 ? previous! : 'Hỏi quả cầu'));
        await tester.pumpAndSettle();
        final shown = answers.singleWhere(
          (answer) => find.text(answer).evaluate().isNotEmpty,
        );
        expect(shown, isNot(previous));
        expect(find.text('Lượt hỏi: $i'), findsOneWidget);
        previous = shown;
      }
    },
  );
}
