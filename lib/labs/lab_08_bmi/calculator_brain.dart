import 'dart:math';

class CalculatorBrain {
  final int heightCm;
  final int weightKg;

  CalculatorBrain({
    required this.heightCm,
    required this.weightKg,
  });

  double calculateBMI() {
    return weightKg / pow(heightCm / 100, 2);
  }

  String get result {
    final bmi = calculateBMI();

    if (bmi >= 25) {
      return 'OVERWEIGHT';
    }

    if (bmi > 18.5) {
      return 'NORMAL';
    }

    return 'UNDERWEIGHT';
  }

  String get interpretation {
    switch (result) {
      case 'OVERWEIGHT':
        return 'Your BMI is above the normal range. '
            'Consider maintaining healthy habits and regular activity.';

      case 'NORMAL':
        return 'Your BMI is within the normal range. '
            'Keep maintaining healthy habits.';

      default:
        return 'Your BMI is below the normal range. '
            'Make sure you are getting enough nutrition.';
    }
  }

  String get normalRange => '18.5 - 24.9';
}