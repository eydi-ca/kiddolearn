import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/learnit_header.dart';
import '../shared/mascot_badge.dart';
import 'quiz_intro_screen.dart';

class ColorsModuleScreen extends StatelessWidget {
  const ColorsModuleScreen({super.key});

  void openQuizIntro(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const QuizIntroScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 28),
          child: Column(
            children: [
              const LearnItHeader(showBack: true),

              const SizedBox(height: 24),

              const Text(
                'Colors',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  color: LearnItColors.primary,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Choose a fun activity!',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: LearnItColors.textMuted,
                ),
              ),

              const SizedBox(height: 24),

              ModuleActivityCard(
                title: 'Learn Colors',
                subtitle: 'Listen and discover colors',
                emoji: '🎨',
                backgroundColor: LearnItColors.yellow,
                borderColor: LearnItColors.yellowDark,
                icon: Icons.volume_up_rounded,
                onTap: () {},
              ),

              const SizedBox(height: 16),

              ModuleActivityCard(
                title: 'Match the Color',
                subtitle: 'Pick the correct color',
                emoji: '🧩',
                backgroundColor: LearnItColors.blue,
                borderColor: LearnItColors.blueDark,
                icon: Icons.touch_app_rounded,
                onTap: () {},
              ),

              const SizedBox(height: 16),

              ModuleActivityCard(
                title: 'Speak the Color',
                subtitle: 'Say the color out loud',
                emoji: '🎤',
                backgroundColor: LearnItColors.purpleCard,
                borderColor: LearnItColors.primary,
                icon: Icons.mic_rounded,
                onTap: () => openQuizIntro(context),
              ),

              const SizedBox(height: 16),

              ModuleActivityCard(
                title: 'Camera Color Hunt',
                subtitle: 'Find colors around you',
                emoji: '📷',
                backgroundColor: const Color(0xFFFFC6DD),
                borderColor: const Color(0xFFFF77B7),
                icon: Icons.camera_alt_rounded,
                onTap: () {},
              ),

              const SizedBox(height: 26),

              ChunkyButton(
                label: 'Start Color Game',
                icon: Icons.play_arrow_rounded,
                onTap: () => openQuizIntro(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModuleActivityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final Color backgroundColor;
  final Color borderColor;
  final IconData icon;
  final VoidCallback onTap;

  const ModuleActivityCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.backgroundColor,
    required this.borderColor,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 132,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(36),
          border: Border.all(
            color: borderColor,
            width: 3.5,
          ),
          boxShadow: [
            BoxShadow(
              color: borderColor,
              offset: const Offset(0, 6),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            MascotBadge(
              size: 70,
              emoji: emoji,
              backgroundColor: const Color(0xFFC4E7FF),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: LearnItColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: LearnItColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Container(
              height: 52,
              width: 52,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: LearnItColors.primary,
                size: 28,
              ),
            ),
          ],
        ),
      ),
    );
  }
}