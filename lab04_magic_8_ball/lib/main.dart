import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const Magic8BallApp());

const answers = [
  'Hôm nay vận may đứng về phía bạn.',
  'Có thể, nhưng hãy làm bài tập trước.',
  'Deadline không cho phép điều đó.',
  'Khả năng cao là có.',
  'Hãy thử hỏi lại sau giờ học.',
  'Câu trả lời nằm trong giáo trình.',
  'Có, nếu cả nhóm cùng online.',
  'Hình như Wi-Fi vũ trụ đang yếu.',
  'Sao Thủy bảo cứ mạnh dạn thử.',
  'Cà phê chưa ngấm. Hỏi lại nhé!',
  'Có triển vọng, nhớ lưu bài.',
  'Vũ trụ bỏ phiếu trắng.',
  'Cứ thử một bước nhỏ trước.',
  'Chắc là không, ít nhất là hôm nay.',
  'Có. Nhớ kiểm tra lại sau khi chạy thử.',
  'Hẹn bạn sau tiết thực hành.',
  'Có thể, hỏi thêm đứa ngồi cạnh xem.',
  'Tín hiệu tốt hơn lúc chạy build đầu tiên.',
];

class Magic8BallApp extends StatelessWidget {
  const Magic8BallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magic 8 Ball',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF141C3E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF858CF3),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF141C3E),
          centerTitle: true,
        ),
      ),
      home: const Magic8BallPage(),
    );
  }
}

class Magic8BallPage extends StatefulWidget {
  const Magic8BallPage({super.key});

  @override
  State<Magic8BallPage> createState() => _Magic8BallPageState();
}

class _Magic8BallPageState extends State<Magic8BallPage> {
  final Random _random = Random();
  int? _answerIndex;
  int _questionsAsked = 0;

  void _askBall() {
    setState(() {
      final previous = _answerIndex;
      _answerIndex = previous == null
          ? _random.nextInt(answers.length)
          : (previous + 1 + _random.nextInt(answers.length - 1)) %
                answers.length;
      _questionsAsked++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final answer = _answerIndex == null
        ? 'Bạn muốn hỏi gì?'
        : answers[_answerIndex!];

    return Scaffold(
      appBar: AppBar(title: const Text('Magic 8 Ball')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 435),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              children: [
                const Text(
                  'Nghĩ một câu hỏi có hoặc không.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFC9D0F5), fontSize: 16),
                ),
                const SizedBox(height: 20),
                AspectRatio(
                  aspectRatio: 1.05,
                  child: CustomPaint(
                    painter: const OrbitPainter(),
                    child: Center(
                      child: FractionallySizedBox(
                        widthFactor: .78,
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Material(
                            shape: const CircleBorder(),
                            clipBehavior: Clip.antiAlias,
                            color: const Color(0xFF12172C),
                            child: Ink(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.fromBorderSide(
                                  BorderSide(color: Color(0xFF8493CB)),
                                ),
                                gradient: RadialGradient(
                                  center: Alignment(-.48, -.62),
                                  radius: 1.02,
                                  colors: [
                                    Color(0xFF495576),
                                    Color(0xFF1B2344),
                                    Color(0xFF090E24),
                                  ],
                                ),
                              ),
                              child: InkWell(
                                onTap: _askBall,
                                child: Padding(
                                  padding: const EdgeInsets.all(28),
                                  child: Center(
                                    child: AnimatedSwitcher(
                                      duration: const Duration(
                                        milliseconds: 260,
                                      ),
                                      child: Semantics(
                                        key: ValueKey(answer),
                                        liveRegion: true,
                                        child: Text(
                                          answer,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            height: 1.22,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Lượt hỏi: $_questionsAsked',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFFD0D4FF),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: _askBall,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFD0D4FF),
                    foregroundColor: const Color(0xFF171E45),
                    minimumSize: const Size.fromHeight(50),
                  ),
                  child: const Text('Hỏi quả cầu'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OrbitPainter extends CustomPainter {
  const OrbitPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final star = Paint()..color = const Color(0xFFB1BFFB);
    for (final (x, y, radius) in const [
      (.08, .20, 2.0),
      (.24, .06, 1.4),
      (.76, .07, 1.6),
      (.91, .29, 3.0),
      (.05, .70, 2.4),
      (.23, .94, 1.6),
      (.80, .88, 2.0),
      (.94, .69, 1.2),
      (.66, .97, 1.0),
    ]) {
      canvas.drawCircle(Offset(size.width * x, size.height * y), radius, star);
    }
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-.45);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: size.width * .98,
        height: size.height * .43,
      ),
      Paint()
        ..color = const Color(0xFF7D8DC7)
        ..style = PaintingStyle.stroke,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant OrbitPainter oldDelegate) => false;
}
