import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/learnit_header.dart';
import '../shared/mascot_badge.dart';
import 'module_screen.dart';

class PlaceholderActivityScreen extends StatelessWidget {
  final LearningModule module;
  final ModuleActivity activity;

  const PlaceholderActivityScreen({
    super.key,
    required this.module,
    required this.activity,
  });

  @override
  Widget build(BuildContext context) {
    String integrationLabel = 'This activity is ready for future integration.';

    if (activity.type == ActivityType.speech) {
      integrationLabel =
          'Later, we will connect this to speech recognition so kids can say the answer out loud.';
    }

    if (activity.type == ActivityType.camera) {
      integrationLabel =
          'Later, we will connect this to camera color detection so kids can find real objects.';
    }

    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 28),
          child: Column(
            children: [
              const LearnItHeader(showBack: true),

              const Spacer(),

              MascotBadge(
                size: 150,
                emoji: activity.emoji,
                backgroundColor: const Color(0xFFC4E7FF),
              ),

              const SizedBox(height: 28),

              Text(
                activity.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 36,
                  height: 1.12,
                  fontWeight: FontWeight.w900,
                  color: LearnItColors.primary,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                activity.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: LearnItColors.textMuted,
                ),
              ),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: LearnItColors.primaryLight,
                  borderRadius: BorderRadius.circular(34),
                  border: Border.all(
                    color: LearnItColors.purpleCard,
                    width: 3,
                  ),
                ),
                child: Text(
                  integrationLabel,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.35,
                    fontWeight: FontWeight.w800,
                    color: LearnItColors.textDark,
                  ),
                ),
              ),

              const Spacer(),

              ChunkyButton(
                label: 'Back',
                icon: Icons.arrow_back_rounded,
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}