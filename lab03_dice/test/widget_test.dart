import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab03_dice/main.dart';

void main() {
  testWidgets(
    'Rolls stay in range, single die keeps the other, history and reset work',
    (tester) async {
      await tester.pumpWidget(const DiceApp());
      expect(find.text('Số lần gieo: 0'), findsOneWidget);

      for (var i = 1; i <= 35; i++) {
        await tester.tap(find.text('Gieo cả hai'));
        await tester.pump();
        final faces = tester
            .widgetList<DiceFace>(find.byType(DiceFace))
            .toList();
        expect(faces, hasLength(2));
        expect(faces[0].value, inInclusiveRange(1, 6));
        expect(faces[1].value, inInclusiveRange(1, 6));
        expect(
          find.text('Tổng: ${faces[0].value + faces[1].value}'),
          findsWidgets,
        );
      }
      expect(find.text('Số lần gieo: 35'), findsOneWidget);
      final before = tester
          .widgetList<DiceFace>(find.byType(DiceFace))
          .last
          .value;
      await tester.tap(find.byTooltip('Gieo viên trái'));
      await tester.pump();
      expect(
        tester.widgetList<DiceFace>(find.byType(DiceFace)).last.value,
        before,
      );
      expect(find.byKey(const ValueKey('roll-36')), findsOneWidget);
      expect(find.byKey(const ValueKey('roll-32')), findsOneWidget);
      expect(find.byKey(const ValueKey('roll-31')), findsNothing);

      final reset = find.text('Đặt lại');
      await tester.scrollUntilVisible(reset.hitTestable(), 125);
      await tester.tap(reset);
      await tester.pump();
      expect(find.text('Số lần gieo: 0'), findsOneWidget);
      expect(find.text('Chưa có lượt gieo nào.'), findsOneWidget);
    },
  );
}
