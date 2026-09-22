import 'package:flutter/material.dart';

import 'calculator_brain.dart';
import 'components/bottom_button.dart';

class BmiResultsPage extends StatelessWidget {
  final CalculatorBrain calculator;
  final String gender;
  final int age;

  const BmiResultsPage({
    super.key,
    required this.calculator,
    required this.gender,
    required this.age,
  });

  Color get resultColor {
    switch (calculator.result) {
      case 'NORMAL':
        return Colors.greenAccent;

      case 'OVERWEIGHT':
        return Colors.orangeAccent;

      default:
        return Colors.orangeAccent;
    }
  }

  IconData get resultIcon {
    switch (calculator.result) {
      case 'NORMAL':
        return Icons.check_circle_rounded;

      case 'OVERWEIGHT':
        return Icons.warning_rounded;

      default:
        return Icons.info_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bmi = calculator.calculateBMI();

    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text(
          'BMI Result',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            padding: const EdgeInsets.fromLTRB(
              20,
              25,
              20,
              20,
            ),

            child: Column(
              children: [
                // ─────────────────────────────────────────
                // HEADER
                // ─────────────────────────────────────────

                const Text(
                  'YOUR RESULT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  '$gender • $age years',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.55),
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 28),

                // ─────────────────────────────────────────
                // RESULT CARD
                // ─────────────────────────────────────────

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(28),

                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(28),

                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 30,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ───────────────────────────────
                      // RESULT ICON
                      // ───────────────────────────────

                      Container(
                        width: 68,
                        height: 68,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          color: resultColor.withValues(
                            alpha: 0.1,
                          ),

                          border: Border.all(
                            color: resultColor.withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),

                        child: Icon(
                          resultIcon,
                          color: resultColor,
                          size: 34,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ───────────────────────────────
                      // RESULT
                      // ───────────────────────────────

                      Text(
                        calculator.result,
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: resultColor,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ───────────────────────────────
                      // BMI VALUE
                      // ───────────────────────────────

                      Text(
                        bmi.toStringAsFixed(1),

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 72,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'BMI',

                        style: TextStyle(
                          color: Colors.white.withValues(
                            alpha: 0.45,
                          ),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // ───────────────────────────────
                      // INTERPRETATION
                      // ───────────────────────────────

                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: 0.05,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              calculator.interpretation,

                              textAlign: TextAlign.center,

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 14),

                            Container(
                              height: 1,
                              color: Colors.white.withValues(
                                alpha: 0.08,
                              ),
                            ),

                            const SizedBox(height: 14),

                            Text(
                              'Normal BMI range',

                              style: TextStyle(
                                color: Colors.white.withValues(
                                  alpha: 0.45,
                                ),
                                fontSize: 11,
                                letterSpacing: 1,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              calculator.normalRange,

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ─────────────────────────────────────────
                // RE-CALCULATE
                // ─────────────────────────────────────────

                BottomButton(
                  label: 'RE-CALCULATE',
                  icon: Icons.refresh_rounded,

                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}