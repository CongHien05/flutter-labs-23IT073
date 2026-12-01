import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab06_quizzler/main.dart';
import 'package:lab06_quizzler/quiz_brain.dart';

void main() {
  testWidgets('Quiz explains each answer, scores once and permits replay', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const QuizzlerApp());
    final questions = QuizBrain.questions;
    expect(questions, hasLength(15));
    expect(questions.map((q) => q.topic).toSet(), hasLength(5));

    for (var index = 0; index < questions.length; index++) {
      final question = questions[index];
      expect(find.text('Câu ${index + 1}/15'), findsOneWidget);
      final value = index == 0 ? !question.answer : question.answer;
      final answer = find.text(value ? 'Đúng' : 'Sai');
      await tester.scrollUntilVisible(answer.hitTestable(), 125);
      await tester.tap(answer);
      await tester.pump();
      expect(find.text(question.explanation), findsOneWidget);
      expect(
        find.text(index == 0 ? 'Chưa chính xác' : 'Chính xác'),
        findsOneWidget,
      );
      final next = find.text(
        index == questions.length - 1 ? 'Xem kết quả' : 'Câu tiếp theo',
      );
      await tester.scrollUntilVisible(next.hitTestable(), 125);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    expect(find.text('14/15'), findsOneWidget);
    await tester.tap(find.text('Chơi lại'));
    await tester.pumpAndSettle();
    expect(find.text('Câu 1/15'), findsOneWidget);
    expect(find.text('Đúng 0 · Sai 0'), findsOneWidget);
  });

  test('A selected answer counts only once', () {
    final quiz = QuizBrain();
    quiz.answer(true);
    quiz.answer(false);
    expect(quiz.answered, 1);
    expect(quiz.correct, 1);
    expect(quiz.incorrect, 0);
  });
}
