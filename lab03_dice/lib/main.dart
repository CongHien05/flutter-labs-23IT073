import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const DiceApp());

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  static const table = Color(0xFF173925);
  static const ivory = Color(0xFFFFF5DD);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: table,
          brightness: Brightness.dark,
        ).copyWith(primary: ivory, onPrimary: table),
        scaffoldBackgroundColor: table,
        appBarTheme: const AppBarTheme(
          backgroundColor: table,
          foregroundColor: ivory,
        ),
      ),
      home: const DicePage(),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  final Random _random = Random();
  final List<({int turn, int left, int right})> _history = [];
  int _leftDice = 1;
  int _rightDice = 1;
  int _turns = 0;

  void _rollDice({bool left = true, bool right = true}) {
    setState(() {
      if (left) _leftDice = _random.nextInt(6) + 1;
      if (right) _rightDice = _random.nextInt(6) + 1;
      _turns++;
      _history.insert(0, (turn: _turns, left: _leftDice, right: _rightDice));
      if (_history.length > 5) _history.removeLast();
    });
  }

  void _reset() {
    setState(() {
      _leftDice = 1;
      _rightDice = 1;
      _turns = 0;
      _history.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dice')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 24),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DiceFace(
                        value: _leftDice,
                        label: 'Gieo viên trái',
                        onPressed: () => _rollDice(right: false),
                      ),
                    ),
                    Expanded(
                      child: DiceFace(
                        value: _rightDice,
                        label: 'Gieo viên phải',
                        onPressed: () => _rollDice(left: false),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Chạm một viên để gieo riêng',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 14),
                Text(
                  'Tổng: ${_leftDice + _rightDice}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: DiceApp.ivory,
                    fontSize: 31,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: () => _rollDice(),
                  child: const Text('Gieo cả hai'),
                ),
                const SizedBox(height: 10),
                Text('Số lần gieo: $_turns', textAlign: TextAlign.center),
                const SizedBox(height: 22),
                const Text(
                  '5 lượt gần nhất',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const Divider(color: Color(0xFF678371)),
                if (_history.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Chưa có lượt gieo nào.'),
                  ),
                for (final roll in _history)
                  Padding(
                    key: ValueKey('roll-${roll.turn}'),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: Row(
                      children: [
                        Expanded(child: Text('#${roll.turn}')),
                        Expanded(
                          child: Text(
                            '${roll.left} + ${roll.right}',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '${roll.left + roll.right}',
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _turns == 0 ? null : _reset,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Đặt lại'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DiceFace extends StatelessWidget {
  const DiceFace({
    super.key,
    required this.value,
    required this.label,
    required this.onPressed,
  });

  final int value;
  final String label;
  final VoidCallback onPressed;

  static const _pips = [
    [4],
    [0, 8],
    [0, 4, 8],
    [0, 2, 6, 8],
    [0, 2, 4, 6, 8],
    [0, 2, 3, 5, 6, 8],
  ];

  @override
  Widget build(BuildContext context) {
    const shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(17)),
    );
    return Center(
      child: Tooltip(
        message: label,
        child: Semantics(
          value: '$value chấm',
          button: true,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 110),
            child: AspectRatio(
              aspectRatio: 1,
              child: Material(
                color: DiceApp.ivory,
                elevation: 4,
                shape: shape,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onPressed,
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Column(
                      children: [
                        for (var row = 0; row < 3; row++)
                          Expanded(
                            child: Row(
                              children: [
                                for (var col = 0; col < 3; col++)
                                  Expanded(
                                    child: Center(
                                      child:
                                          _pips[value - 1].contains(
                                            row * 3 + col,
                                          )
                                          ? const SizedBox.square(
                                              dimension: 13,
                                              child: DecoratedBox(
                                                decoration: BoxDecoration(
                                                  color: DiceApp.table,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            )
                                          : null,
                                    ),
                                  ),
                              ],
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
