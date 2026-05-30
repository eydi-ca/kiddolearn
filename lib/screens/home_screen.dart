import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/learnit_header.dart';
import '../shared/mascot_badge.dart';
import '../shared/progress_dots.dart';
import 'module_screen.dart';
import '../core/app_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openModule(BuildContext context, LearningModule module) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ModuleScreen(module: module),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const modules = LearningModules.all;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 10, 22, 88),
        child: Column(
          children: [
            const LearnItHeader(),

            const SizedBox(height: 22),

            const Text(
              'Ready to learn\ntoday?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 31,
                height: 1.25,
                fontWeight: FontWeight.w900,
                color: LearnItColors.textDark,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Let’s play some games!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: LearnItColors.textMuted,
              ),
            ),

            const SizedBox(height: 24),

            SubjectCard(
              module: modules[0],
              activeDots: 2,
              onTap: () => openModule(context, modules[0]),
            ),

            const SizedBox(height: 16),

            SubjectCard(
              module: modules[1],
              activeDots: 1,
              onTap: () => openModule(context, modules[1]),
            ),

            const SizedBox(height: 16),

            SubjectCard(
              module: modules[2],
              activeDots: 4,
              onTap: () => openModule(context, modules[2]),
            ),

            const SizedBox(height: 28),

            DailyQuizCard(
              onTap: () => openModule(context, modules[0]),
            ),

            const SizedBox(height: 20),

            const StarsSummaryCard(),
          ],
        ),
      ),
    );
  }
}

class SubjectCard extends StatelessWidget {
  final LearningModule module;
  final int activeDots;
  final VoidCallback onTap;

  const SubjectCard({
    super.key,
    required this.module,
    required this.activeDots,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 210,
        width: double.infinity,
        decoration: BoxDecoration(
          color: module.cardColor,
          borderRadius: BorderRadius.circular(42),
          border: Border.all(
            color: module.borderColor,
            width: 3.5,
          ),
          boxShadow: [
            BoxShadow(
              color: module.borderColor,
              offset: const Offset(0, 7),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MascotBadge(
              size: 84,
              emoji: module.emoji,
              backgroundColor: const Color(0xFFC4E7FF),
            ),
            const SizedBox(height: 14),
            Text(
              module.title,
              style: TextStyle(
                fontSize: 31,
                fontWeight: FontWeight.w900,
                color: module.titleColor,
              ),
            ),
            const SizedBox(height: 13),
            ProgressDots(
              active: activeDots,
              activeColor: const Color(0xFF7DD0FF),
              outlineColor: module.titleColor,
            ),
          ],
        ),
      ),
    );
  }
}

class DailyQuizCard extends StatelessWidget {
  final VoidCallback onTap;

  const DailyQuizCard({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 126,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 26),
        decoration: BoxDecoration(
          color: LearnItColors.primaryLight,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: LearnItColors.purpleCard,
            width: 3.5,
          ),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Fun Quiz',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1C0062),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Earn bonus stars!',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: LearnItColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 70,
              width: 70,
              decoration: const BoxDecoration(
                color: LearnItColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 42,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StarsSummaryCard extends StatelessWidget {
  const StarsSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: kiddoAppState,
      builder: (context, _) {
        return Container(
          height: 124,
          width: double.infinity,
          decoration: BoxDecoration(
            color: LearnItColors.background,
            borderRadius: BorderRadius.circular(40),
            border: Border.all(
              color: LearnItColors.borderLight,
              width: 3.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.stars_rounded,
                size: 50,
                color: LearnItColors.yellow,
              ),
              const SizedBox(width: 32),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${kiddoAppState.totalStars}',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF705D00),
                    ),
                  ),
                  const Text(
                    'Stars Earned',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: LearnItColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}