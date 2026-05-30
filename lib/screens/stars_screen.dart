import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/learnit_header.dart';
import '../shared/page_title.dart';
import '../core/app_state.dart';

class StarsScreen extends StatelessWidget {
  const StarsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 10, 22, 100),
        child: Column(
          children: const [
            LearnItHeader(),

            SizedBox(height: 28),

            PageTitle(
              title: 'My Stars',
              subtitle: 'Keep learning to earn more!',
              titleColor: LearnItColors.primary,
            ),

            SizedBox(height: 28),

            BigStarsCard(),

            SizedBox(height: 20),

            BadgeCard(
              emoji: '🎨',
              title: 'Color Explorer',
              subtitle: 'Played the Colors module',
            ),

            SizedBox(height: 16),

            BadgeCard(
              emoji: '🔺',
              title: 'Shape Finder',
              subtitle: 'Started learning shapes',
            ),

            SizedBox(height: 16),

            BadgeCard(
              emoji: '🦁',
              title: 'Animal Friend',
              subtitle: 'Unlocked animal activities',
            ),
          ],
        ),
      ),
    );
  }
}

class BigStarsCard extends StatelessWidget {
  const BigStarsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: kiddoAppState,
      builder: (context, _) {
        return Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            color: LearnItColors.yellow,
            borderRadius: BorderRadius.circular(42),
            border: Border.all(
              color: LearnItColors.yellowDark,
              width: 3.5,
            ),
            boxShadow: const [
              BoxShadow(
                color: LearnItColors.yellowDark,
                offset: Offset(0, 7),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.stars_rounded,
                size: 64,
                color: Colors.white,
              ),
              const SizedBox(height: 8),
              Text(
                '${kiddoAppState.totalStars}',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF705D00),
                ),
              ),
              const Text(
                'Total Stars Earned',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF705D00),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BadgeCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;

  const BadgeCard({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 104,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: LearnItColors.primaryLight,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: LearnItColors.purpleCard,
          width: 3,
        ),
      ),
      child: Row(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 42),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: LearnItColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: LearnItColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}