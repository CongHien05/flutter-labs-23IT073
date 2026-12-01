import 'package:flutter_test/flutter_test.dart';
import 'package:lab07_destini/main.dart';
import 'package:lab07_destini/story_brain.dart';

void main() {
  test('Every path is acyclic, reaches an ending and can restart', () {
    final endings = <int>{};
    final reached = <int>{};
    var pathCount = 0;

    void walk(List<int> choices, Set<int> parents) {
      final brain = StoryBrain();
      for (final choice in choices) {
        brain.choose(choice);
      }
      final index = brain.currentIndex;
      expect(parents, isNot(contains(index)), reason: 'cycle at $choices');
      reached.add(index);
      if (brain.isFinished) {
        pathCount++;
        endings.add(index);
        brain.choose(0);
        expect(brain.currentIndex, index);
        brain.restart();
        expect(brain.currentIndex, 0);
        return;
      }
      for (
        var choice = 0;
        choice < brain.currentStory.choices.length;
        choice++
      ) {
        final destination = brain.currentStory.choices[choice].nextStory;
        expect(destination, inInclusiveRange(0, StoryBrain.stories.length - 1));
        walk([...choices, choice], {...parents, index});
      }
    }

    walk([], {});
    expect(reached, hasLength(13));
    expect(reached, hasLength(StoryBrain.stories.length));
    expect(endings, hasLength(4));
    expect(pathCount, 14);
  });

  testWidgets('Story choices lead to a distinct ending and restart', (
    tester,
  ) async {
    await tester.pumpWidget(const DestiniApp());
    for (final label in [
      'Nhắn bạn trong nhóm',
      'Gộp nhánh của bạn ấy',
      'Gọi bạn rà lại bản gộp',
    ]) {
      final choice = find.text(label);
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pumpAndSettle();
    }
    expect(find.text('Một bàn tay nữa'), findsOneWidget);
    await tester.tap(find.text('Bắt đầu lại'));
    await tester.pumpAndSettle();
    expect(find.text('Build đỏ ngay đêm trước hạn'), findsOneWidget);
  });
}
