import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab01_i_am_rich/main.dart';

void main() {
  testWidgets('Gallery shows the diamond asset and title on a phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const IAmRichApp());

    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'images/black_diamond.png');
    expect(find.text('I Am Rich'), findsOneWidget);
    expect(find.text('Black Diamond'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
