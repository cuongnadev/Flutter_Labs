import 'package:flutter/material.dart';
import 'story_brain.dart';

class DestiniPage extends StatefulWidget {
  const DestiniPage({super.key});

  @override
  State<DestiniPage> createState() => _DestiniPageState();
}

class _DestiniPageState extends State<DestiniPage> {
  final StoryBrain brain = StoryBrain();

  void choose(int choice) {
    setState(() {
      if (brain.isEnd) {
        brain.restart();
      } else {
        brain.nextStory(choice);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final story = brain.currentStory;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Destini',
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
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/destini/background.png',
              fit: BoxFit.cover,
            ),
          ),

          // Dark overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF0F2027).withValues(alpha: 0.65),
                    const Color(0xFF203A43).withValues(alpha: 0.72),
                    const Color(0xFF000000).withValues(alpha: 0.82),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                children: [
                  // Header
                  const Text(
                    'DESTINI',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 4,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Choose your path',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.65),
                      fontSize: 14,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Story card
                  Expanded(
                    child: Center(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.15),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 30,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Story icon
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.cyanAccent.withValues(
                                  alpha: 0.10,
                                ),
                                border: Border.all(
                                  color: Colors.cyanAccent.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.cyan.withValues(
                                      alpha: 0.15,
                                    ),
                                    blurRadius: 20,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.auto_stories_rounded,
                                color: Colors.cyanAccent,
                                size: 30,
                              ),
                            ),

                            const SizedBox(height: 28),

                            // Story text
                            Text(
                              story.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Choices
                  if (!brain.isEnd) ...[
                    _choiceButton(
                      text: story.choice1,
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () => choose(1),
                    ),

                    const SizedBox(height: 14),

                    _choiceButton(
                      text: story.choice2,
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () => choose(2),
                      secondary: true,
                    ),
                  ] else
                    _choiceButton(
                      text: story.choice1,
                      icon: Icons.restart_alt_rounded,
                      onPressed: () => choose(1),
                    ),

                  const SizedBox(height: 8),

                  Text(
                    brain.isEnd
                        ? 'The story has reached an ending'
                        : 'Your choice determines what happens next',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.45),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _choiceButton({
    required String text,
    required IconData icon,
    required VoidCallback onPressed,
    bool secondary = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: secondary
              ? Colors.white.withValues(alpha: 0.12)
              : Colors.cyanAccent,
          foregroundColor: secondary
              ? Colors.white
              : const Color(0xFF0F2027),
          elevation: secondary ? 0 : 6,
          shadowColor: Colors.cyan.withValues(alpha: 0.35),
          side: secondary
              ? BorderSide(
                  color: Colors.white.withValues(alpha: 0.18),
                )
              : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}