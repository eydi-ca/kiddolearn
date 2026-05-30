import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/learnit_header.dart';
import '../shared/mascot_badge.dart';
import 'module_screen.dart';
import 'quiz_screen.dart';

import '../shared/page_title.dart';

class LessonScreen extends StatelessWidget {
  final LearningModule module;
  final ModuleActivity activity;

  const LessonScreen({
    super.key,
    required this.module,
    required this.activity,
  });

  void startQuiz(BuildContext context) {
    final quiz = module.activities.firstWhere(
      (item) => item.type == ActivityType.quiz,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          module: module,
          activity: quiz,
        ),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LearnItHeader(showBack: true),

              const SizedBox(height: 20),

              PageTitle(
                title: activity.title,
                subtitle: activity.subtitle,
                titleColor: LearnItColors.primary,
              ),

              const SizedBox(height: 24),

              ...activity.lessonItems.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: LessonItemCard(item: item),
                ),
              ),

              const SizedBox(height: 10),

              ChunkyButton(
                label: 'Try a Quiz',
                icon: Icons.quiz_rounded,
                onTap: () => startQuiz(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LessonItemCard extends StatelessWidget {
  final LessonItem item;

  const LessonItemCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 142,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: item.color,
        borderRadius: BorderRadius.circular(36),
        border: Border.all(
          color: item.color.withOpacity(0.9),
          width: 3.5,
        ),
        boxShadow: [
          BoxShadow(
            color: item.color.withOpacity(0.9),
            offset: const Offset(0, 6),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          MascotBadge(
            size: 76,
            emoji: item.emoji,
            backgroundColor: const Color(0xFFFFFFFF),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                    color: LearnItColors.textDark,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    fontSize: 15.5,
                    height: 1.25,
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