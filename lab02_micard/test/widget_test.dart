import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab02_micard/main.dart';

void main() {
  testWidgets(
    'MiCard displays the supplied student profile and copies GitHub',
    (tester) async {
      String? copied;
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      await tester.pumpWidget(const MyApp());

      expect(find.text('Phạm Công Hiền'), findsOneWidget);
      expect(find.textContaining('23IT073'), findsOneWidget);
      expect(
        find.text('Đại học Công nghệ Thông tin và Truyền thông Việt – Hàn'),
        findsOneWidget,
      );
      expect(find.text('Flutter'), findsOneWidget);

      final copy = find.byTooltip('Sao chép liên kết GitHub');
      await tester.scrollUntilVisible(copy, 140);
      await tester.tap(copy);
      await tester.pump();
      expect(copied, 'https://github.com/CongHien05');
      expect(find.text('Đã sao chép liên kết GitHub'), findsOneWidget);
    },
  );
}
