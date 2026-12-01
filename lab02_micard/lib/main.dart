import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MiCard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF496C51)),
        scaffoldBackgroundColor: const Color(0xFFF5F2E9),
      ),
      home: const MiCardPage(),
    );
  }
}

class MiCardPage extends StatelessWidget {
  const MiCardPage({super.key});

  static const github = 'CongHien05';
  static const green = Color(0xFF284B36);

  Future<void> _copyGitHub(BuildContext context) async {
    await Clipboard.setData(
      const ClipboardData(text: 'https://github.com/$github'),
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Đã sao chép liên kết GitHub')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MiCard'),
        backgroundColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
              children: [
                Center(
                  child: Container(
                    width: 130,
                    height: 130,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4C6C50),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Text(
                      'CH',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 56,
                        color: Color(0xFFFFF9E9),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Phạm Công Hiền',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 31,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    color: green,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Sinh viên CNTT · 23IT073',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Đại học Công nghệ Thông tin và Truyền thông Việt – Hàn',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.4),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Phát triển ứng dụng di động đa nền tảng (1)',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                const Divider(),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    'Kỹ năng',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),
                ),
                const SkillRow(icon: Icons.widgets_outlined, label: 'Flutter'),
                const SkillRow(icon: Icons.code, label: 'Dart'),
                const SkillRow(icon: Icons.merge_type, label: 'Git'),
                const Divider(height: 28),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.terminal, color: green),
                  title: const Text('GitHub'),
                  subtitle: const Text(github),
                  trailing: IconButton(
                    tooltip: 'Sao chép liên kết GitHub',
                    onPressed: () => _copyGitHub(context),
                    icon: const Icon(Icons.copy, color: green),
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

class SkillRow extends StatelessWidget {
  const SkillRow({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        dense: true,
        leading: Icon(icon, color: MiCardPage.green),
        title: Text(label),
        tileColor: const Color(0xFFE9E9DD),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      ),
    );
  }
}
