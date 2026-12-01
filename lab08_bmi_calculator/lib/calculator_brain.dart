class CalculatorBrain {
  const CalculatorBrain({required this.height, required this.weight});

  static const minHeight = 100;
  static const maxHeight = 230;
  static const minWeight = 20;
  static const maxWeight = 250;

  final int height;
  final int weight;

  double calculateBMI() {
    RangeError.checkValueInInterval(height, minHeight, maxHeight, 'height');
    RangeError.checkValueInInterval(weight, minWeight, maxWeight, 'weight');
    final meters = height / 100;
    return weight / (meters * meters);
  }
}
