import 'dart:async';

import 'package:flutter/material.dart';

import 'note_player.dart';

void main() => runApp(const XylophoneApp());

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key, this.playNote});

  final Future<void> Function(int)? playNote;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Xylophone',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5631)),
        scaffoldBackgroundColor: const Color(0xFFFAECD9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4E1C9),
          centerTitle: true,
        ),
      ),
      home: XylophonePage(playNote: playNote),
    );
  }
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key, this.playNote});

  final Future<void> Function(int)? playNote;

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  static const _notes = [
    ('Do', 'C5', Color(0xFFA73732)),
    ('Re', 'D5', Color(0xFFAE5321)),
    ('Mi', 'E5', Color(0xFFE7B443)),
    ('Fa', 'F5', Color(0xFF4F6C44)),
    ('Sol', 'G5', Color(0xFF286F73)),
    ('La', 'A5', Color(0xFF365E98)),
    ('Si', 'B5', Color(0xFF744C85)),
  ];

  NotePlayer? _player;
  String? _lastNote;

  Future<void> _playSound(int index) async {
    final (note, pitch, _) = _notes[index];
    setState(() => _lastNote = '$note · $pitch');

    try {
      final play = widget.playNote ?? (_player ??= NotePlayer()).play;
      await play(index);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Chưa phát được nốt. Hãy thử chạm lại.'),
            ),
          );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.playNote == null) _player = NotePlayer();
  }

  @override
  void dispose() {
    final player = _player;
    if (player != null) unawaited(player.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Xylophone')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
              children: [
                const Text(
                  'Bảy nốt trên thanh đàn',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Chạm các phím để chơi giai điệu.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 32),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 92,
                      height: 50,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xFF8C5937),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (var index = 0; index < _notes.length; index++)
                          Expanded(
                            child: NoteKey(
                              label: _notes[index].$1,
                              color: _notes[index].$3,
                              height: 222 - index * 13,
                              onPressed: () => _playSound(index),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    _lastNote == null
                        ? 'Nốt vừa chạm: —'
                        : 'Nốt vừa chạm: $_lastNote',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NoteKey extends StatelessWidget {
  const NoteKey({
    super.key,
    required this.label,
    required this.color,
    required this.height,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final double height;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final foreground =
        ThemeData.estimateBrightnessForColor(color) == Brightness.light
        ? const Color(0xFF2A1B12)
        : const Color(0xFFFFF9EA);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: SizedBox(
        height: height,
        child: Material(
          color: color,
          elevation: 4,
          borderRadius: BorderRadius.circular(9),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            highlightColor: Colors.white38,
            splashColor: Colors.white38,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.circle, color: foreground, size: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      style: TextStyle(
                        color: foreground,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                Icon(Icons.circle, color: foreground, size: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
