import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/learnit_header.dart';
import '../shared/progress_dots.dart';
import 'module_screen.dart';
import 'quiz_result_screen.dart';
import '../core/haptic_service.dart';
import '../core/sound_service.dart';

class QuizScreen extends StatefulWidget {
  final LearningModule module;
  final ModuleActivity activity;

  const QuizScreen({
    super.key,
    required this.module,
    required this.activity,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int score = 0;
  int? selectedAnswer;
  bool answered = false;

  QuizQuestion get currentQuestion => widget.activity.quizQuestions[currentIndex];

  void chooseAnswer(int index) {
    if (answered) return;

    final bool correct = index == currentQuestion.correctIndex;

    setState(() {
      selectedAnswer = index;
      answered = true;

      if (correct) {
        score++;
      }
    });

    if (correct) {
      SoundService.playSuccess();
    } else {
      SoundService.playFail();
      HapticService.wrongAnswer();
    }
  }

  void nextQuestion() {
    final bool isLast = currentIndex == widget.activity.quizQuestions.length - 1;

    if (isLast) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => QuizResultScreen(
            module: widget.module,
            activity: widget.activity,
            score: score,
            total: widget.activity.quizQuestions.length,
          ),
        ),
      );
      return;
    }

    setState(() {
      currentIndex++;
      selectedAnswer = null;
      answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = currentQuestion;
    final int activeProgress = currentIndex + 1;

    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 28),
          child: Column(
            children: [
              const LearnItHeader(showBack: true),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ProgressDots(
                    total: widget.activity.quizQuestions.length,
                    active: activeProgress,
                    activeColor: LearnItColors.yellow,
                    outlineColor: const Color(0xFF705D00),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Text(
                widget.activity.title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: LearnItColors.primary,
                ),
              ),

              const SizedBox(height: 18),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(20, 26, 20, 26),
                        decoration: BoxDecoration(
                          color: question.color,
                          borderRadius: BorderRadius.circular(42),
                          border: Border.all(
                            color: question.color.withOpacity(0.9),
                            width: 3.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: question.color.withOpacity(0.9),
                              offset: const Offset(0, 7),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            QuizImage(
                              imageAsset: question.imageAsset,
                              emoji: question.emoji,
                            ),
                            const SizedBox(height: 22),
                            Text(
                              question.question,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 28,
                                height: 1.18,
                                fontWeight: FontWeight.w900,
                                color: LearnItColors.textDark,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 26),

                      ...List.generate(question.options.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: AnswerButton(
                            label: question.options[index],
                            index: index,
                            selectedAnswer: selectedAnswer,
                            correctIndex: question.correctIndex,
                            answered: answered,
                            onTap: () => chooseAnswer(index),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              if (answered)
                ChunkyButton(
                  label: currentIndex == widget.activity.quizQuestions.length - 1
                      ? 'See Results'
                      : 'Next',
                  icon: Icons.arrow_forward_rounded,
                  onTap: nextQuestion,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnswerButton extends StatelessWidget {
  final String label;
  final int index;
  final int? selectedAnswer;
  final int correctIndex;
  final bool answered;
  final VoidCallback onTap;

  const AnswerButton({
    super.key,
    required this.label,
    required this.index,
    required this.selectedAnswer,
    required this.correctIndex,
    required this.answered,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color color = Colors.white;
    Color borderColor = LearnItColors.borderLight;
    Color shadowColor = LearnItColors.borderLight;
    IconData? icon;

    if (answered && index == correctIndex) {
      color = const Color(0xFF8BE28B);
      borderColor = const Color(0xFF55B85A);
      shadowColor = const Color(0xFF55B85A);
      icon = Icons.check_rounded;
    }

    if (answered && selectedAnswer == index && index != correctIndex) {
      color = const Color(0xFFFF9A9A);
      borderColor = const Color(0xFFE45B5B);
      shadowColor = const Color(0xFFE45B5B);
      icon = Icons.close_rounded;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 68,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: borderColor,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              offset: const Offset(0, 5),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: LearnItColors.textDark,
                ),
              ),
            ),
            if (icon != null)
              Icon(
                icon,
                color: LearnItColors.textDark,
                size: 30,
              ),
          ],
        ),
      ),
    );
  }
}

class QuizImage extends StatelessWidget {
  final String? imageAsset;
  final String emoji;

  const QuizImage({
    super.key,
    required this.imageAsset,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    if (imageAsset == null) {
      return Text(
        emoji,
        style: const TextStyle(fontSize: 96),
      );
    }

    return Container(
      height: 170,
      width: 170,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Image.asset(
        imageAsset!,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) {
          return Center(
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 76),
            ),
          );
        },
      ),
    );
  }
}