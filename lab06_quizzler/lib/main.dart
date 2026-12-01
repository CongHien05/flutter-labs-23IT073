import 'package:flutter/material.dart';

import 'quiz_brain.dart';

void main() => runApp(const QuizzlerApp());

class QuizzlerApp extends StatelessWidget {
  const QuizzlerApp({super.key});

  static const indigo = Color(0xFF2F348A);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IT Quiz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: indigo),
        scaffoldBackgroundColor: const Color(0xFFFBFAFF),
        appBarTheme: const AppBarTheme(
          backgroundColor: indigo,
          foregroundColor: Colors.white,
        ),
      ),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final _quiz = QuizBrain();

  Future<void> _continue() async {
    if (!_quiz.isLastQuestion) {
      setState(_quiz.nextQuestion);
      return;
    }
    final replay = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            QuizResult(correct: _quiz.correct, incorrect: _quiz.incorrect),
      ),
    );
    if (mounted && replay == true) setState(_quiz.reset);
  }

  @override
  Widget build(BuildContext context) {
    final question = _quiz.currentQuestion;
    final selected = _quiz.selectedAnswer;
    return Scaffold(
      appBar: AppBar(title: const Text('IT Quiz')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              key: ValueKey(_quiz.questionNumber),
              padding: const EdgeInsets.all(22),
              children: [
                const Text(
                  'Thử thách kiến thức công nghệ',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: QuizzlerApp.indigo,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    Text(
                      'Câu ${_quiz.questionNumber}/${_quiz.total}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text('Đúng ${_quiz.correct} · Sai ${_quiz.incorrect}'),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: _quiz.answered / _quiz.total,
                  semanticsLabel: 'Tiến trình trả lời',
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(8),
                ),
                const SizedBox(height: 28),
                Text(
                  question.topic,
                  style: const TextStyle(
                    color: QuizzlerApp.indigo,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  question.text,
                  style: const TextStyle(
                    fontSize: 25,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 22),
                for (final value in [true, false])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: OutlinedButton(
                      onPressed: selected == null
                          ? () => setState(() => _quiz.answer(value))
                          : null,
                      style: OutlinedButton.styleFrom(
                        alignment: Alignment.centerLeft,
                        minimumSize: const Size.fromHeight(48),
                        disabledBackgroundColor: selected == value
                            ? const Color(0xFFE9E7FF)
                            : Colors.transparent,
                        disabledForegroundColor: const Color(0xFF44446C),
                      ),
                      child: Text(value ? 'Đúng' : 'Sai'),
                    ),
                  ),
                if (selected != null) ...[
                  const SizedBox(height: 8),
                  Semantics(
                    liveRegion: true,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      color: const Color(0xFFEEEDFF),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selected == question.answer
                                ? 'Chính xác'
                                : 'Chưa chính xác',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: QuizzlerApp.indigo,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(question.explanation),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _continue,
                    child: Text(
                      _quiz.isLastQuestion ? 'Xem kết quả' : 'Câu tiếp theo',
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class QuizResult extends StatelessWidget {
  const QuizResult({super.key, required this.correct, required this.incorrect});

  final int correct;
  final int incorrect;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kết quả IT Quiz')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  'Hoàn thành bài quiz',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  '$correct/${correct + incorrect}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 58,
                    fontWeight: FontWeight.bold,
                    color: QuizzlerApp.indigo,
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: const Text('Số câu đúng'),
                  trailing: Text('$correct'),
                ),
                ListTile(
                  leading: const Icon(Icons.cancel_outlined),
                  title: const Text('Số câu sai'),
                  trailing: Text('$incorrect'),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Chơi lại'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
