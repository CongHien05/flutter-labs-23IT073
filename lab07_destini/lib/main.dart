import 'package:flutter/material.dart';

import 'story_brain.dart';

void main() => runApp(const DestiniApp());

class DestiniApp extends StatelessWidget {
  const DestiniApp({super.key});

  static const ink = Color(0xFF141722);
  static const paper = Color(0xFFF1E8D9);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '24 giờ trước deadline',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE1B879),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: ink,
        appBarTheme: const AppBarTheme(backgroundColor: ink),
      ),
      home: const StoryPage(),
    );
  }
}

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  final _storyBrain = StoryBrain();

  void _makeChoice(int index) => setState(() => _storyBrain.choose(index));
  void _restartStory() => setState(_storyBrain.restart);

  @override
  Widget build(BuildContext context) {
    final story = _storyBrain.currentStory;
    final finished = _storyBrain.isFinished;

    return Scaffold(
      appBar: AppBar(
        title: const Text('24 giờ trước deadline'),
        actions: [
          IconButton(
            tooltip: 'Khởi động lại truyện',
            onPressed: _storyBrain.currentIndex == 0 ? null : _restartStory,
            icon: const Icon(Icons.restart_alt),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 570),
            child: ListView(
              key: ValueKey(_storyBrain.currentIndex),
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 32),
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: DestiniApp.paper,
                    border: Border(
                      left: BorderSide(width: 5, color: Color(0xFFB04D43)),
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        finished
                            ? 'Kết thúc'
                            : 'Thời gian còn lại · ${story.timeLeft}',
                        style: const TextStyle(
                          color: Color(0xFF5D5148),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        story.title,
                        style: const TextStyle(
                          color: Color(0xFF211F23),
                          fontSize: 29,
                          height: 1.15,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'serif',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  story.text,
                  style: const TextStyle(
                    color: Color(0xFFF3EEE6),
                    fontSize: 19,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 24),
                if (finished)
                  FilledButton(
                    onPressed: _restartStory,
                    child: const Text('Bắt đầu lại'),
                  )
                else ...[
                  const Text(
                    'Bạn sẽ làm gì?',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  for (var index = 0; index < story.choices.length; index++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OutlinedButton(
                        onPressed: () => _makeChoice(index),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFF3EEE6),
                          backgroundColor: const Color(0xFF242837),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.all(14),
                        ),
                        child: Row(
                          children: [
                            Text('${index + 1}.'),
                            const SizedBox(width: 12),
                            Expanded(child: Text(story.choices[index].text)),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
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
