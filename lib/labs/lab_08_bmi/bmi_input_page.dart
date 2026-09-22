import 'package:flutter/material.dart';

import 'calculator_brain.dart';
import 'bmi_results_page.dart';
import 'components/bottom_button.dart';
import 'components/icon_content.dart';
import 'components/reusable_card.dart';
import 'components/round_icon_button.dart';

class BmiInputPage extends StatefulWidget {
  const BmiInputPage({super.key});

  @override
  State<BmiInputPage> createState() => _BmiInputPageState();
}

class _BmiInputPageState extends State<BmiInputPage> {
  int height = 170;
  int weight = 60;
  int age = 20;

  String gender = 'Male';

  void calculate() {
    final calculator = CalculatorBrain(
      heightCm: height,
      weightKg: weight,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BmiResultsPage(
          calculator: calculator,
          gender: gender,
          age: age,
        ),
      ),
    );
  }

  void changeWeight(int value) {
    setState(() {
      weight += value;

      if (weight < 1) {
        weight = 1;
      }
    });
  }

  void changeAge(int value) {
    setState(() {
      age += value;

      if (age < 1) {
        age = 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text(
          'BMI Calculator',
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
          child: Column(
            children: [
              const SizedBox(height: 18),

              const Text(
                'BODY METRICS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 4,
                ),
              ),

              const SizedBox(height: 7),

              Text(
                'Enter your information',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 25),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    0,
                    20,
                    20,
                  ),
                  child: Column(
                    children: [
                      // Gender
                      _sectionTitle(
                        icon: Icons.person_outline_rounded,
                        title: 'GENDER',
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: ReusableCard(
                              selected: gender == 'Male',
                              onTap: () {
                                setState(() {
                                  gender = 'Male';
                                });
                              },
                              child: const IconContent(
                                icon: Icons.male_rounded,
                                label: 'MALE',
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: ReusableCard(
                              selected: gender == 'Female',
                              onTap: () {
                                setState(() {
                                  gender = 'Female';
                                });
                              },
                              child: const IconContent(
                                icon: Icons.female_rounded,
                                label: 'FEMALE',
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Height
                      _sectionTitle(
                        icon: Icons.height_rounded,
                        title: 'HEIGHT',
                      ),

                      const SizedBox(height: 12),

                      ReusableCard(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              crossAxisAlignment:
                                  CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '$height',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 46,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),

                                const SizedBox(width: 7),

                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: 8,
                                  ),
                                  child: Text(
                                    'cm',
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.55,
                                      ),
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor:
                                    Colors.cyanAccent,
                                inactiveTrackColor:
                                    Colors.white.withValues(
                                  alpha: 0.12,
                                ),
                                thumbColor: Colors.cyanAccent,
                                overlayColor:
                                    Colors.cyanAccent.withValues(
                                  alpha: 0.15,
                                ),
                                trackHeight: 5,
                              ),
                              child: Slider(
                                min: 120,
                                max: 220,
                                value: height.toDouble(),
                                onChanged: (value) {
                                  setState(() {
                                    height = value.round();
                                  });
                                },
                              ),
                            ),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                _rangeText('120 cm'),
                                _rangeText('220 cm'),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Weight + Age
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ReusableCard(
                              child: _counter(
                                label: 'WEIGHT',
                                value: weight,
                                unit: 'kg',
                                onMinus: () => changeWeight(-1),
                                onPlus: () => changeWeight(1),
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: ReusableCard(
                              child: _counter(
                                label: 'AGE',
                                value: age,
                                unit: 'years',
                                onMinus: () => changeAge(-1),
                                onPlus: () => changeAge(1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  20,
                ),
                child: BottomButton(
                  label: 'CALCULATE BMI',
                  icon: Icons.calculate_rounded,
                  onPressed: calculate,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle({
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.cyanAccent,
          size: 18,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.6),
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }

  Widget _counter({
    required String label,
    required int value,
    required String unit,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.55),
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),

        const SizedBox(height: 7),

        Text(
          '$value',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.w800,
          ),
        ),

        Text(
          unit,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.4),
            fontSize: 11,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RoundIconButton(
              icon: Icons.remove_rounded,
              onPressed: onMinus,
            ),

            const SizedBox(width: 10),

            RoundIconButton(
              icon: Icons.add_rounded,
              onPressed: onPlus,
            ),
          ],
        ),
      ],
    );
  }

  Widget _rangeText(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.35),
        fontSize: 11,
      ),
    );
  }
}