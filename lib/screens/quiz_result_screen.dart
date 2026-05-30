import 'package:flutter/material.dart';

import '../core/app_state.dart';
import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/mascot_badge.dart';
import 'module_screen.dart';
import 'quiz_screen.dart';
import 'voice_quiz_screen.dart';
import '../core/haptic_service.dart';
import '../core/sound_service.dart';

class QuizResultScreen extends StatefulWidget {
  final LearningModule module;
  final ModuleActivity activity;
  final int score;
  final int total;

  const QuizResultScreen({
    super.key,
    required this.module,
    required this.activity,
    required this.score,
    required this.total,
  });

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen> {
  late final int earnedStars;
  bool alreadyAdded = false;

  @override
  void initState() {
    super.initState();

    earnedStars = widget.score * 3;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (alreadyAdded) return;

      alreadyAdded = true;
      kiddoAppState.addStars(earnedStars);
    });

    SoundService.playComplete();
    HapticService.quizComplete();
  }

  void tryAgain() {
    if (widget.activity.type == ActivityType.speech) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => VoiceQuizScreen(
            module: widget.module,
            activity: widget.activity,
          ),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          module: widget.module,
          activity: widget.activity,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool passed = widget.score >= (widget.total / 2).ceil();

    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 30),
          child: Column(
            children: [
              const Spacer(),

              MascotBadge(
                size: 150,
                emoji: passed ? '🎉' : '🤗',
                backgroundColor: const Color(0xFFC4E7FF),
              ),

              const SizedBox(height: 28),

              Text(
                passed ? 'Great Job!' : 'Nice Try!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: LearnItColors.primary,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                passed
                    ? 'You completed the quiz!'
                    : 'You can try again and learn more!',
                textAlign: TextAlign.center,
                style: LearnItText.screenSubtitle,
              ),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: LearnItColors.primaryLight,
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(
                    color: LearnItColors.purpleCard,
                    width: 3.5,
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.stars_rounded,
                      color: LearnItColors.yellow,
                      size: 58,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${widget.score} / ${widget.total}',
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        color: LearnItColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '+$earnedStars Stars Earned',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: LearnItColors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              ChunkyButton(
                label: 'Try Again',
                icon: Icons.refresh_rounded,
                onTap: tryAgain,
              ),

              const SizedBox(height: 16),

              ChunkyButton(
                label: 'Back to Module',
                icon: Icons.grid_view_rounded,
                color: LearnItColors.blue,
                shadowColor: LearnItColors.blueDark,
                textColor: const Color(0xFF004C6A),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}