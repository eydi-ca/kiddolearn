import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/mascot_badge.dart';
import 'main_navigation_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void goToHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainNavigationScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 28, 26, 34),
          child: Column(
            children: [
              const Spacer(),

              const MascotBadge(
                size: 150,
                emoji: '🤖',
                backgroundColor: Color(0xFFC4E7FF),
              ),

              const SizedBox(height: 28),

              const Text(
                'KiddoLearn',
                style: TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.w900,
                  color: LearnItColors.primary,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Learn through play!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: LearnItColors.textMuted,
                ),
              ),

              const Spacer(),

              ChunkyButton(
                label: 'Start Learning',
                icon: Icons.play_arrow_rounded,
                onTap: () => goToHome(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}