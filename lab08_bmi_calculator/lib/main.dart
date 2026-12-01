import 'package:flutter/material.dart';

import 'calculator_brain.dart';
import 'result_page.dart';

void main() => runApp(const BmiApp());

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  static const blue = Color(0xFF2159A6);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: blue)
            .copyWith(primary: blue),
        scaffoldBackgroundColor: const Color(0xFFF4F8FD),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFE1EDFA)),
      ),
      home: const BmiInputPage(),
    );
  }
}

class BmiInputPage extends StatefulWidget {
  const BmiInputPage({super.key});

  @override
  State<BmiInputPage> createState() => _BmiInputPageState();
}

class _BmiInputPageState extends State<BmiInputPage> {
  int _height = 170;
  int _weight = 65;

  void _calculate() {
    final height = _height;
    final weight = _weight;
    final bmi = CalculatorBrain(height: height, weight: weight).calculateBMI();
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => ResultPage(bmi: bmi, height: height, weight: weight),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 510),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 26, 22, 28),
              children: [
                const Text(
                  'Tính chỉ số BMI',
                  style: TextStyle(
                    color: Color(0xFF133568),
                    fontSize: 32,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Dùng thanh trượt để chọn nhanh, rồi bấm − hoặc + để chỉnh từng đơn vị.',
                  style: TextStyle(fontSize: 16, height: 1.45),
                ),
                const SizedBox(height: 24),
                MeasurementInput(
                  label: 'Chiều cao',
                  unit: 'cm',
                  value: _height,
                  min: CalculatorBrain.minHeight,
                  max: CalculatorBrain.maxHeight,
                  onChanged: (value) => setState(() => _height = value),
                ),
                const SizedBox(height: 14),
                MeasurementInput(
                  label: 'Cân nặng',
                  unit: 'kg',
                  value: _weight,
                  min: CalculatorBrain.minWeight,
                  max: CalculatorBrain.maxWeight,
                  onChanged: (value) => setState(() => _weight = value),
                ),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: _calculate,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  child: const Text('Tính BMI'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MeasurementInput extends StatelessWidget {
  const MeasurementInput({
    super.key,
    required this.label,
    required this.unit,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final String unit;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 9, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFCDDEF3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Giảm ${label.toLowerCase()}',
                    onPressed: value > min ? () => onChanged(value - 1) : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Text(
                    '$value $unit',
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      color: BmiApp.blue,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tăng ${label.toLowerCase()}',
                    onPressed: value < max ? () => onChanged(value + 1) : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
          Semantics(
            label: label,
            child: Slider(
              value: value.toDouble(),
              min: min.toDouble(),
              max: max.toDouble(),
              divisions: max - min,
              label: '$value $unit',
              semanticFormatterCallback: (value) => '${value.round()} $unit',
              onChanged: (value) => onChanged(value.round()),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('$min $unit'), Text('$max $unit')],
          ),
        ],
      ),
    );
  }
}
