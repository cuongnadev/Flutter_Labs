import 'package:flutter/material.dart';
import 'question.dart';

class QuizzlerPage extends StatefulWidget {
  const QuizzlerPage({super.key});

  @override
  State<QuizzlerPage> createState() => _QuizzlerPageState();
}

class _QuizzlerPageState extends State<QuizzlerPage> {
  final questions = const [
    Question(
      text: 'Flutter is a UI toolkit.',
      answer: true,
    ),
    Question(
      text: 'Dart is the language used by Flutter.',
      answer: true,
    ),
    Question(
      text: 'A StatefulWidget cannot change its state.',
      answer: false,
    ),
    Question(
      text: 'pubspec.yaml can declare assets.',
      answer: true,
    ),
  ];

  int current = 0;
  final List<IconData> scoreKeeper = [];

  void answerQuestion(bool answer) {
    final correct = answer == questions[current].answer;

    setState(() {
      scoreKeeper.add(
        correct ? Icons.check_rounded : Icons.close_rounded,
      );

      current++;

      if (current >= questions.length) {
        current = 0;
        scoreKeeper.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Quizzler',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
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
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              24,
              20,
              20,
            ),
            child: Column(
              children: [
                // Header
                const Text(
                  'QUIZZLER',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Test your Flutter knowledge',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.65),
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 30),

                // Question counter
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${current + 1} / ${questions.length}',
                    style: TextStyle(
                      color: Colors.cyanAccent.withValues(alpha: 0.9),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: (current + 1) / questions.length,
                    minHeight: 5,
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    valueColor: const AlwaysStoppedAnimation(
                      Colors.cyanAccent,
                    ),
                  ),
                ),

                // Question
                Expanded(
                  child: Center(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 25,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.quiz_rounded,
                            color: Colors.cyanAccent,
                            size: 42,
                          ),

                          const SizedBox(height: 24),

                          Text(
                            questions[current].text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Answer buttons
                Row(
                  children: [
                    Expanded(
                      child: _answerButton(
                        text: 'TRUE',
                        value: true,
                        icon: Icons.check_rounded,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _answerButton(
                        text: 'FALSE',
                        value: false,
                        icon: Icons.close_rounded,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Score
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'YOUR ANSWERS',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.55),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: scoreKeeper.isEmpty
                      ? Text(
                          'Answer the question to start',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.4),
                            fontSize: 13,
                          ),
                        )
                      : Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: scoreKeeper.map((icon) {
                            final isCorrect =
                                icon == Icons.check_rounded;

                            return Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isCorrect
                                    ? Colors.green.withValues(alpha: 0.15)
                                    : Colors.red.withValues(alpha: 0.15),
                              ),
                              child: Icon(
                                icon,
                                size: 19,
                                color: isCorrect
                                    ? Colors.greenAccent
                                    : Colors.redAccent,
                              ),
                            );
                          }).toList(),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _answerButton({
    required String text,
    required bool value,
    required IconData icon,
  }) {
    return SizedBox(
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () => answerQuestion(value),
        icon: Icon(icon),
        label: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: value
              ? Colors.greenAccent
              : Colors.redAccent,
          foregroundColor: const Color(0xFF0F2027),
          elevation: 6,
          shadowColor: Colors.black.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
