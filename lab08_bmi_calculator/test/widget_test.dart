import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab08_bmi_calculator/main.dart';

void main() {
  testWidgets('Inputs, neutral result and recalculation work on narrow view', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const BmiApp());
    expect(find.byType(Slider), findsNWidgets(2));
    await tester.tap(find.byTooltip('Tăng cân nặng'));
    await tester.pump();
    expect(find.text('66 kg'), findsOneWidget);
    final calculate = find.text('Tính BMI');
    await tester.scrollUntilVisible(calculate.hitTestable(), 125);
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('22,8'), findsOneWidget);
    expect(find.text('170 cm · 66 kg'), findsOneWidget);
    expect(find.textContaining('chỉ số tham khảo'), findsOneWidget);
    final again = find.text('Tính lại');
    await tester.scrollUntilVisible(again.hitTestable(), 125);
    await tester.tap(again);
    await tester.pumpAndSettle();
    expect(find.text('66 kg'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
