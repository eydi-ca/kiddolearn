import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../core/learnit_theme.dart';
import '../core/sound_service.dart';
import '../shared/chunky_button.dart';
import '../shared/learnit_header.dart';
import '../shared/progress_dots.dart';
import 'module_screen.dart';
import 'quiz_result_screen.dart';
import '../core/haptic_service.dart';

class VoiceQuizScreen extends StatefulWidget {
  final LearningModule module;
  final ModuleActivity activity;

  const VoiceQuizScreen({
    super.key,
    required this.module,
    required this.activity,
  });

  @override
  State<VoiceQuizScreen> createState() => _VoiceQuizScreenState();
}

class _VoiceQuizScreenState extends State<VoiceQuizScreen> {
  final stt.SpeechToText speech = stt.SpeechToText();

  int currentIndex = 0;
  int score = 0;

  bool speechReady = false;
  bool isListening = false;
  bool answered = false;
  bool isCorrect = false;

  String recognizedText = '';
  String helperText = 'Tap the mic and say your answer.';

  QuizQuestion get currentQuestion =>
      widget.activity.quizQuestions[currentIndex];

  String get expectedAnswer => currentQuestion.expectedAnswer.toLowerCase();

  bool get hasAnimalSound => currentQuestion.soundAsset != null;

  @override
  void initState() {
    super.initState();
    initSpeech();
  }

  Future<void> initSpeech() async {
    final bool available = await speech.initialize(
      onStatus: (status) {
        if (!mounted) return;
        setState(() {
          isListening = status == 'listening';
        });
      },
      onError: (error) {
        if (!mounted) return;
        setState(() {
          helperText = 'I could not hear clearly. Try again.';
          isListening = false;
        });
      },
    );

    if (!mounted) return;

    setState(() {
      speechReady = available;
      helperText = available
          ? 'Tap the mic and say your answer.'
          : 'Speech recognition is not available on this device.';
    });
  }

  Future<void> playQuestionSound() async {
    final sound = currentQuestion.soundAsset;
    if (sound == null) return;

    await SoundService.playAnimalSound(sound);
  }

  Future<void> startListening() async {
    if (!speechReady || answered) return;

    setState(() {
      recognizedText = '';
      helperText = 'Listening...';
      isListening = true;
    });

    await speech.listen(
      listenFor: const Duration(seconds: 5),
      pauseFor: const Duration(seconds: 2),
      partialResults: true,
      onResult: (result) {
        final spoken = result.recognizedWords.toLowerCase().trim();

        if (!mounted) return;

        setState(() {
          recognizedText = result.recognizedWords;
        });

        if (result.finalResult) {
          checkAnswer(spoken);
        }
      },
    );
  }

  Future<void> stopListening() async {
    await speech.stop();

    if (!mounted) return;

    setState(() {
      isListening = false;
    });

    if (recognizedText.trim().isEmpty && !answered) {
      showTryAgainNotice();
      return;
    }

    if (recognizedText.trim().isNotEmpty && !answered) {
      checkAnswer(recognizedText.toLowerCase().trim());
    }
  }

  void showTryAgainNotice() {
    setState(() {
      helperText = 'I did not hear anything. Try again.';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('No voice heard. Please try again.'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        duration: const Duration(seconds: 2),
      ),
    );

    SoundService.playFail();
    HapticService.wrongAnswer();
  }

  List<String> acceptedAnswersFor(String answer) {
    final normalized = answer.toLowerCase();

    if (normalized == 'arf') {
      return ['arf', 'woof'];
    }

    if (normalized == 'baa') {
      return ['baa', 'ba'];
    }

    if (normalized == 'neigh') {
      return ['neigh', 'nay'];
    }

    return [normalized];
  }

  void checkAnswer(String spokenText) {
    if (answered) return;

    final normalizedSpoken = spokenText.toLowerCase().trim();
    final acceptedAnswers = acceptedAnswersFor(expectedAnswer);

    final bool correct = acceptedAnswers.any(
      (answer) => normalizedSpoken.contains(answer),
    );

    setState(() {
      answered = true;
      isCorrect = correct;
      isListening = false;

      if (correct) {
        score++;
        helperText = 'Great! You said ${currentQuestion.expectedAnswer}.';
      } else {
        helperText = 'Almost! Say ${currentQuestion.expectedAnswer}.';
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
    final bool isLast =
        currentIndex == widget.activity.quizQuestions.length - 1;

    if (isLast) {
      SoundService.playComplete();
      HapticFeedback.vibrate();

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
      recognizedText = '';
      helperText = 'Tap the mic and say your answer.';
      answered = false;
      isCorrect = false;
      isListening = false;
    });
  }

  void skipQuestion() {
    final bool isLast =
        currentIndex == widget.activity.quizQuestions.length - 1;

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
      recognizedText = '';
      helperText = 'Tap the mic and say your answer.';
      answered = false;
      isCorrect = false;
      isListening = false;
    });
  }

  @override
  void dispose() {
    speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = currentQuestion;

    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LearnItHeader(showBack: true),

              const SizedBox(height: 18),

              Center(
                child: ProgressDots(
                  total: widget.activity.quizQuestions.length,
                  active: currentIndex + 1,
                  activeColor: LearnItColors.yellow,
                  outlineColor: const Color(0xFF705D00),
                ),
              ),

              const SizedBox(height: 18),

              Text(
                widget.activity.title,
                style: LearnItText.screenTitle.copyWith(
                  color: widget.module.titleColor,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                hasAnimalSound
                    ? 'Tap play, listen, then repeat the sound.'
                    : 'Look at the picture and say the word.',
                style: LearnItText.screenSubtitle,
              ),

              const SizedBox(height: 18),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                        decoration: BoxDecoration(
                          color: question.color,
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(
                            color: question.color.withOpacity(0.95),
                            width: 3.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: question.color.withOpacity(0.95),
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

                            if (hasAnimalSound) ...[
                              const SizedBox(height: 18),
                              GestureDetector(
                                onTap: playQuestionSound,
                                child: Container(
                                  height: 68,
                                  width: 160,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(34),
                                    boxShadow: [
                                      BoxShadow(
                                        color: LearnItColors.textDark
                                            .withOpacity(0.18),
                                        offset: const Offset(0, 5),
                                        blurRadius: 0,
                                      ),
                                    ],
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.play_arrow_rounded,
                                        color: LearnItColors.primary,
                                        size: 38,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Play',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w900,
                                          color: LearnItColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],

                            const SizedBox(height: 20),

                            Text(
                              question.question,
                              textAlign: TextAlign.center,
                              style: LearnItText.cardTitle.copyWith(
                                fontSize: 22,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: answered
                              ? isCorrect
                                  ? LearnItColors.green
                                  : LearnItColors.red
                              : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: answered
                                ? isCorrect
                                    ? LearnItColors.greenDark
                                    : LearnItColors.redDark
                                : LearnItColors.borderLight,
                            width: 3,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              helperText,
                              style: LearnItText.cardTitle.copyWith(
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              recognizedText.isEmpty
                                  ? 'You said: —'
                                  : 'You said: $recognizedText',
                              style: LearnItText.cardSubtitle,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 26),

                      Center(
                        child: GestureDetector(
                          onTap: isListening ? stopListening : startListening,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            height: 96,
                            width: 96,
                            decoration: BoxDecoration(
                              color: isListening
                                  ? LearnItColors.red
                                  : LearnItColors.primary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: isListening
                                      ? LearnItColors.redDark
                                      : LearnItColors.purpleDark,
                                  offset: const Offset(0, 7),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: Icon(
                              isListening
                                  ? Icons.stop_rounded
                                  : Icons.mic_rounded,
                              color: Colors.white,
                              size: 48,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Center(
                        child: Text(
                          isListening ? 'Tap to stop' : 'Tap to speak',
                          style: LearnItText.smallLabel.copyWith(
                            color: LearnItColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Row(
                children: [
                  Expanded(
                    child: ChunkyButton(
                      label: 'Skip',
                      icon: Icons.skip_next_rounded,
                      color: Colors.white,
                      shadowColor: LearnItColors.borderLight,
                      textColor: LearnItColors.textMuted,
                      onTap: skipQuestion,
                    ),
                  ),
                  if (answered) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: ChunkyButton(
                        label: currentIndex ==
                                widget.activity.quizQuestions.length - 1
                            ? 'Results'
                            : 'Next',
                        icon: Icons.arrow_forward_rounded,
                        onTap: nextQuestion,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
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