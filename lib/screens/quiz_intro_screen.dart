import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/mascot_badge.dart';

class QuizIntroScreen extends StatelessWidget {
  const QuizIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 30),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: LearnItColors.borderLight,
                          width: 2.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: LearnItColors.primary,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              const MascotBadge(
                size: 150,
                emoji: '🎤',
                backgroundColor: Color(0xFFC4E7FF),
              ),

              const SizedBox(height: 34),

              const Text(
                "Let's play a\ncolor game!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  height: 1.15,
                  fontWeight: FontWeight.w900,
                  color: LearnItColors.textDark,
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Listen, speak, and find colors around you.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 19,
                  height: 1.35,
                  fontWeight: FontWeight.w700,
                  color: LearnItColors.textMuted,
                ),
              ),

              const SizedBox(height: 34),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: LearnItColors.primaryLight,
                  borderRadius: BorderRadius.circular(34),
                  border: Border.all(
                    color: LearnItColors.purpleCard,
                    width: 3,
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.mic_rounded,
                      color: LearnItColors.primary,
                      size: 34,
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'First, say the color you see.',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: LearnItColors.textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              ChunkyButton(
                label: 'START',
                icon: Icons.play_arrow_rounded,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Voice Quiz screen is next.'),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}