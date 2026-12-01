import 'package:flutter/material.dart';

void main() => runApp(const IAmRichApp());

class IAmRichApp extends StatelessWidget {
  const IAmRichApp({super.key});

  static const ink = Color(0xFF121212);
  static const gold = Color(0xFFE5C383);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'I Am Rich',
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: ink,
        appBar: AppBar(
          title: const Text('I Am Rich'),
          backgroundColor: const Color(0xFF1D1D1D),
          foregroundColor: gold,
          centerTitle: true,
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 48).clamp(
                    0.0,
                    double.infinity,
                  ),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'images/black_diamond.png',
                          width: 320,
                          semanticLabel: 'Kim cương đen cắt giác',
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Black Diamond',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: gold,
                            fontSize: 42,
                            fontFamily: 'serif',
                            height: 1.08,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const SizedBox(width: 100, child: Divider(color: gold)),
                        const SizedBox(height: 12),
                        const Text(
                          'Ánh bạc trên từng mặt cắt làm nổi bật sắc đen của viên kim cương.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFE2DED8),
                            fontSize: 17,
                            height: 1.55,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
