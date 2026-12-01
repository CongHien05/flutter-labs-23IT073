import 'package:flutter_test/flutter_test.dart';
import 'package:lab08_bmi_calculator/calculator_brain.dart';

void main() {
  test('BMI divides weight by squared height in meters', () {
    expect(
      const CalculatorBrain(height: 170, weight: 65).calculateBMI(),
      closeTo(22.49, 0.01),
    );
    expect(const CalculatorBrain(height: 200, weight: 80).calculateBMI(), 20);
  });

  test('Invalid measurements are rejected', () {
    for (final calculator in [
      const CalculatorBrain(height: 0, weight: 65),
      const CalculatorBrain(height: 231, weight: 65),
      const CalculatorBrain(height: 170, weight: -1),
      const CalculatorBrain(height: 170, weight: 251),
    ]) {
      expect(calculator.calculateBMI, throwsRangeError);
    }
  });
}
