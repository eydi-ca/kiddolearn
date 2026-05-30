import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/chunky_button.dart';
import '../shared/learnit_header.dart';
import '../shared/mascot_badge.dart';
import 'lesson_screen.dart';
import 'quiz_screen.dart';

import '../shared/page_title.dart';
import 'voice_quiz_screen.dart';

enum ActivityType {
  lesson,
  quiz,
  speech,
  camera,
  placeholder,
}

class LearningModule {
  final String title;
  final String subtitle;
  final String emoji;
  final Color cardColor;
  final Color borderColor;
  final Color titleColor;
  final List<ModuleActivity> activities;

  const LearningModule({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.cardColor,
    required this.borderColor,
    required this.titleColor,
    required this.activities,
  });
}

class ModuleActivity {
  final String title;
  final String subtitle;
  final String emoji;
  final IconData icon;
  final Color color;
  final Color borderColor;
  final ActivityType type;
  final List<LessonItem> lessonItems;
  final List<QuizQuestion> quizQuestions;

  const ModuleActivity({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.icon,
    required this.color,
    required this.borderColor,
    required this.type,
    this.lessonItems = const [],
    this.quizQuestions = const [],
  });
}

class LessonItem {
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;

  const LessonItem({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
  });
}

class QuizQuestion {
  final String question;
  final String emoji;
  final String? imageAsset;
  final String? soundAsset;
  final List<String> options;
  final int correctIndex;
  final Color color;

  const QuizQuestion({
    required this.question,
    required this.emoji,
    this.imageAsset,
    this.soundAsset,
    required this.options,
    required this.correctIndex,
    required this.color,
  });

  String get expectedAnswer => options[correctIndex];
}

class LearningModules {
  static const List<LearningModule> all = [
    LearningModule(
      title: 'Colors',
      subtitle: 'Look, choose, and say colors',
      emoji: '🎨',
      cardColor: LearnItColors.yellow,
      borderColor: LearnItColors.yellowDark,
      titleColor: Color(0xFF705D00),
      activities: [
        ModuleActivity(
          title: 'Learn Colors',
          subtitle: 'See the color and remember its name',
          emoji: '📖',
          icon: Icons.menu_book_rounded,
          color: LearnItColors.yellow,
          borderColor: LearnItColors.yellowDark,
          type: ActivityType.lesson,
          lessonItems: [
            LessonItem(title: 'Red', subtitle: 'Red is bright like an apple.', emoji: '🔴', color: Color(0xFFFF7A7A)), 
            LessonItem(title: 'Blue', subtitle: 'Blue is calm like water.', emoji: '🔵', color: Color(0xFF70C8FF)),
            LessonItem(title: 'Yellow', subtitle: 'Yellow is sunny and bright.', emoji: '🟡', color: Color(0xFFFFD93D)),
            LessonItem(title: 'Green', subtitle: 'Green is fresh like leaves.', emoji: '🟢', color: Color(0xFF7BE495)),
            LessonItem(title: 'Orange', subtitle: 'Orange is warm like fruit.', emoji: '🟠', color: Color(0xFFFFA15C)),
            LessonItem(title: 'Purple', subtitle: 'Purple is soft and magical.', emoji: '🟣', color: Color(0xFFB38BFF)),
            LessonItem(title: 'Pink', subtitle: 'Pink is sweet like flowers.', emoji: '🌸', color: Color(0xFFFFC6DD)),
            LessonItem(title: 'Brown', subtitle: 'Brown is earthy like wood.', emoji: '🟤', color: Color(0xFFC98B5F)),
            LessonItem(title: 'Black', subtitle: 'Black is dark like night.', emoji: '⚫', color: Color(0xFF555555)),
            LessonItem(title: 'White', subtitle: 'White is light like clouds.', emoji: '⚪', color: Color(0xFFFFFFFF)),
            LessonItem(title: 'Gray', subtitle: 'Gray is soft like a rock.', emoji: '🪨', color: Color(0xFFB0B0B0)),
            LessonItem(title: 'Gold', subtitle: 'Gold is shiny like a star.', emoji: '⭐', color: Color(0xFFFFD700)),
            LessonItem(title: 'Silver', subtitle: 'Silver is shiny like a spoon.', emoji: '🥄', color: Color(0xFFC0C0C0))
          ],
          quizQuestions: [
            QuizQuestion(question: 'What color is this?', emoji: '🔴', imageAsset: 'assets/images/colors/red.png', options: ['Red'], correctIndex: 0, color: Color(0xFFFF7A7A)),
          ],
        ),

        ModuleActivity(
          title: 'Color Choices',
          subtitle: 'Pick the correct color',
          emoji: '🌈',
          icon: Icons.touch_app_rounded,
          color: LearnItColors.blue,
          borderColor: LearnItColors.blueDark,
          type: ActivityType.quiz,
          quizQuestions: [
            QuizQuestion(question: 'What color is this?', emoji: '🔴', imageAsset: 'assets/images/colors/red.png', options: ['Red', 'Blue'], correctIndex: 0, color: Color(0xFFFF7A7A)),
            QuizQuestion(question: 'What color is this?', emoji: '🔵', imageAsset: 'assets/images/colors/blue.png', options: ['Green', 'Blue'], correctIndex: 1, color: Color(0xFF70C8FF)),
            QuizQuestion(question: 'What color is this?', emoji: '🟡', imageAsset: 'assets/images/colors/yellow.png', options: ['Yellow', 'Purple'], correctIndex: 0, color: Color(0xFFFFD93D)),
            QuizQuestion(question: 'What color is this?', emoji: '🟢', imageAsset: 'assets/images/colors/green.png', options: ['Orange', 'Green'], correctIndex: 1, color: Color(0xFF7BE495)),
            QuizQuestion(question: 'What color is this?', emoji: '🟠', imageAsset: 'assets/images/colors/orange.png', options: ['Orange', 'Pink'], correctIndex: 0, color: Color(0xFFFFA15C)),
            QuizQuestion(question: 'What color is this?', emoji: '🟣', imageAsset: 'assets/images/colors/purple.png', options: ['Purple', 'Brown'], correctIndex: 0, color: Color(0xFFB38BFF)),
            QuizQuestion(question: 'What color is this?', emoji: '🌸', imageAsset: 'assets/images/colors/pink.png', options: ['Gray', 'Pink'], correctIndex: 1, color: Color(0xFFFFC6DD)),
            QuizQuestion(question: 'What color is this?', emoji: '🟤', imageAsset: 'assets/images/colors/brown.png', options: ['Brown', 'White'], correctIndex: 0, color: Color(0xFFC98B5F)),
          ],
        ),

        ModuleActivity(
          title: 'Say the Color',
          subtitle: 'Look and say the color name',
          emoji: '🎤',
          icon: Icons.mic_rounded,
          color: LearnItColors.purpleCard,
          borderColor: LearnItColors.primary,
          type: ActivityType.speech,
          quizQuestions: [
            QuizQuestion(question: 'Say the color.', emoji: '🔴', imageAsset: 'assets/images/colors/red.png', options: ['Red'], correctIndex: 0, color: Color(0xFFFF7A7A)),
            QuizQuestion(question: 'Say the color.', emoji: '🔵', imageAsset: 'assets/images/colors/blue.png', options: ['Blue'], correctIndex: 0, color: Color(0xFF70C8FF)),
            QuizQuestion(question: 'Say the color.', emoji: '🟡', imageAsset: 'assets/images/colors/yellow.png', options: ['Yellow'], correctIndex: 0, color: Color(0xFFFFD93D)),
            QuizQuestion(question: 'Say the color.', emoji: '🟢', imageAsset: 'assets/images/colors/green.png', options: ['Green'], correctIndex: 0, color: Color(0xFF7BE495)),
            QuizQuestion(question: 'Say the color.', emoji: '🟠', imageAsset: 'assets/images/colors/orange.png', options: ['Orange'], correctIndex: 0, color: Color(0xFFFFA15C)),
            QuizQuestion(question: 'Say the color.', emoji: '🟣', imageAsset: 'assets/images/colors/purple.png', options: ['Purple'], correctIndex: 0, color: Color(0xFFB38BFF)),
            QuizQuestion(question: 'Say the color.', emoji: '🌸', imageAsset: 'assets/images/colors/pink.png', options: ['Pink'], correctIndex: 0, color: Color(0xFFFFC6DD)),
            QuizQuestion(question: 'Say the color.', emoji: '🟤', imageAsset: 'assets/images/colors/brown.png', options: ['Brown'], correctIndex: 0, color: Color(0xFFC98B5F)),
          ],
        ),
      ],
    ),

    LearningModule(
      title: 'Shapes',
      subtitle: 'Look, choose, and say shapes',
      emoji: '🔺',
      cardColor: LearnItColors.blue,
      borderColor: LearnItColors.blueDark,
      titleColor: Color(0xFF004C6A),
      activities: [
        ModuleActivity(
          title: 'Learn Shapes',
          subtitle: 'See the shape and remember its name',
          emoji: '📖',
          icon: Icons.menu_book_rounded,
          color: LearnItColors.blue,
          borderColor: LearnItColors.blueDark,
          type: ActivityType.lesson,
          lessonItems: [
            LessonItem(title: 'Circle', subtitle: 'A circle is round.', emoji: '⭕', color: Color(0xFF70C8FF)),
            LessonItem(title: 'Square', subtitle: 'A square has four equal sides.', emoji: '🟦', color: Color(0xFF8BE28B)),
            LessonItem(title: 'Triangle', subtitle: 'A triangle has three sides.', emoji: '🔺', color: Color(0xFFFFA15C)),
            LessonItem(title: 'Rectangle', subtitle: 'A rectangle has two long sides.', emoji: '▭', color: Color(0xFFFFD93D)),
            LessonItem(title: 'Star', subtitle: 'A star has pointy tips.', emoji: '⭐', color: Color(0xFFFFD93D)),
            LessonItem(title: 'Heart', subtitle: 'A heart is a love shape.', emoji: '❤️', color: Color(0xFFFF9A9A)),
            LessonItem(title: 'Oval', subtitle: 'An oval is like a stretched circle.', emoji: '🥚', color: Color(0xFFE8D3A2)),
            LessonItem(title: 'Diamond', subtitle: 'A diamond looks like a tilted square.', emoji: '🔷', color: Color(0xFF70C8FF))
          ],
        ),

        ModuleActivity(
          title: 'Shape Choices',
          subtitle: 'Pick the correct shape',
          emoji: '🧩',
          icon: Icons.touch_app_rounded,
          color: LearnItColors.yellow,
          borderColor: LearnItColors.yellowDark,
          type: ActivityType.quiz,
          quizQuestions: [
            QuizQuestion(question: 'What shape is this?', emoji: '⭕', imageAsset: 'assets/images/shapes/circle.png', options: ['Circle', 'Square'], correctIndex: 0, color: Color(0xFF70C8FF)),
            QuizQuestion(question: 'What shape is this?', emoji: '🟦', imageAsset: 'assets/images/shapes/square.png', options: ['Triangle', 'Square'], correctIndex: 1, color: Color(0xFF8BE28B)),
            QuizQuestion(question: 'What shape is this?', emoji: '🔺', imageAsset: 'assets/images/shapes/triangle.png', options: ['Triangle', 'Circle'], correctIndex: 0, color: Color(0xFFFFA15C)),
            QuizQuestion(question: 'What shape is this?', emoji: '▭', imageAsset: 'assets/images/shapes/rectangle.png', options: ['Rectangle', 'Star'], correctIndex: 0, color: Color(0xFFFFD93D)),
            QuizQuestion(question: 'What shape is this?', emoji: '⭐', imageAsset: 'assets/images/shapes/star.png', options: ['Heart', 'Star'], correctIndex: 1, color: Color(0xFFFFD93D)),
          ],
        ),

        ModuleActivity(
          title: 'Say the Shape',
          subtitle: 'Look and say the shape name',
          emoji: '🎤',
          icon: Icons.mic_rounded,
          color: LearnItColors.purpleCard,
          borderColor: LearnItColors.primary,
          type: ActivityType.speech,
          quizQuestions: [
            QuizQuestion(question: 'Say the shape.', emoji: '⭕', imageAsset: 'assets/images/shapes/circle.png', options: ['Circle'], correctIndex: 0, color: Color(0xFF70C8FF)),
            QuizQuestion(question: 'Say the shape.', emoji: '🟦', imageAsset: 'assets/images/shapes/square.png', options: ['Square'], correctIndex: 0, color: Color(0xFF8BE28B)),
            QuizQuestion(question: 'Say the shape.', emoji: '🔺', imageAsset: 'assets/images/shapes/triangle.png', options: ['Triangle'], correctIndex: 0, color: Color(0xFFFFA15C)),
            QuizQuestion(question: 'Say the shape.', emoji: '⭐', imageAsset: 'assets/images/shapes/star.png', options: ['Star'], correctIndex: 0, color: Color(0xFFFFD93D)),
            QuizQuestion(question: 'Say the shape.', emoji: '❤️', imageAsset: 'assets/images/shapes/heart.png', options: ['Heart'], correctIndex: 0, color: Color(0xFFFF9A9A)),
          ],
        ),
      ],
    ),

    LearningModule(
      title: 'Animals',
      subtitle: 'Listen, choose, and repeat sounds',
      emoji: '🦁',
      cardColor: LearnItColors.purpleCard,
      borderColor: LearnItColors.primary,
      titleColor: LearnItColors.primary,
      activities: [
        ModuleActivity(
          title: 'Learn Animals',
          subtitle: 'Meet animals and their sounds',
          emoji: '📖',
          icon: Icons.menu_book_rounded,
          color: LearnItColors.purpleCard,
          borderColor: LearnItColors.primary,
          type: ActivityType.lesson,
          lessonItems: [
            LessonItem(title: 'Cat', subtitle: 'A cat says meow.', emoji: '🐱', color: Color(0xFFFFC6DD)),
            LessonItem(title: 'Cow', subtitle: 'A cow says moo.', emoji: '🐮', color: Color(0xFFE8D3A2)),
            LessonItem(title: 'Dog', subtitle: 'A dog says arf or woof.', emoji: '🐶', color: Color(0xFF70C8FF)),
            LessonItem(title: 'Bird', subtitle: 'A bird says tweet.', emoji: '🐦', color: Color(0xFF8BE28B)),
            LessonItem(title: 'Duck', subtitle: 'A duck says quack.', emoji: '🦆', color: Color(0xFFFFD93D)),
          ],
        ),

        ModuleActivity(
          title: 'Animal Choices',
          subtitle: 'Pick the animal that makes the sound',
          emoji: '🐾',
          icon: Icons.touch_app_rounded,
          color: LearnItColors.yellow,
          borderColor: LearnItColors.yellowDark,
          type: ActivityType.quiz,
          quizQuestions: [
            QuizQuestion(question: 'Who says meow?', emoji: '🐱', imageAsset: 'assets/images/animals/cat.png', options: ['Cat', 'Cow'], correctIndex: 0, color: Color(0xFFFFC6DD)),
            QuizQuestion(question: 'Who says moo?', emoji: '🐮', imageAsset: 'assets/images/animals/cow.png', options: ['Dog', 'Cow'], correctIndex: 1, color: Color(0xFFE8D3A2)),
            QuizQuestion(question: 'Who says arf?', emoji: '🐶', imageAsset: 'assets/images/animals/dog.png', options: ['Dog', 'Bird'], correctIndex: 0, color: Color(0xFF70C8FF)),
            QuizQuestion(question: 'Who says tweet?', emoji: '🐦', imageAsset: 'assets/images/animals/bird.png', options: ['Duck', 'Bird'], correctIndex: 1, color: Color(0xFF8BE28B)),
            QuizQuestion(question: 'Who says quack?', emoji: '🦆', imageAsset: 'assets/images/animals/duck.png', options: ['Duck', 'Cat'], correctIndex: 0, color: Color(0xFFFFD93D)),
          ],
        ),

        ModuleActivity(
          title: 'Say the Sound',
          subtitle: 'Tap play, listen, then repeat',
          emoji: '🔊',
          icon: Icons.volume_up_rounded,
          color: LearnItColors.blue,
          borderColor: LearnItColors.blueDark,
          type: ActivityType.speech,
          quizQuestions: [
            QuizQuestion(question: 'Listen and repeat.', emoji: '🐱', imageAsset: 'assets/images/animals/cat.png', soundAsset: 'audio/animals/cat_meow.mp3', options: ['Meow'], correctIndex: 0, color: Color(0xFFFFC6DD)),
            QuizQuestion(question: 'Listen and repeat.', emoji: '🐮', imageAsset: 'assets/images/animals/cow.png', soundAsset: 'audio/animals/cow_moo.mp3', options: ['Moo'], correctIndex: 0, color: Color(0xFFE8D3A2)),
            QuizQuestion(question: 'Listen and repeat.', emoji: '🐶', imageAsset: 'assets/images/animals/dog.png', soundAsset: 'audio/animals/dog_bark.mp3', options: ['Arf'], correctIndex: 0, color: Color(0xFF70C8FF)),
            QuizQuestion(question: 'Listen and repeat.', emoji: '🐦', imageAsset: 'assets/images/animals/bird.png', soundAsset: 'audio/animals/bird_tweet.mp3', options: ['Tweet'], correctIndex: 0, color: Color(0xFF8BE28B)),
            QuizQuestion(question: 'Listen and repeat.', emoji: '🦆', imageAsset: 'assets/images/animals/duck.png', soundAsset: 'audio/animals/duck_quack.mp3', options: ['Quack'], correctIndex: 0, color: Color(0xFFFFD93D)),
          ],
        ),
      ],
    ),
  ];
}

class ModuleScreen extends StatelessWidget {
  final LearningModule module;

  const ModuleScreen({
    super.key,
    required this.module,
  });

  void openActivity(BuildContext context, ModuleActivity activity) {
    if (activity.type == ActivityType.lesson) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LessonScreen(
            module: module,
            activity: activity,
          ),
        ),
      );
      return;
    }

    if (activity.type == ActivityType.quiz) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => QuizScreen(
            module: module,
            activity: activity,
          ),
        ),
      );
      return;
    }

    if (activity.type == ActivityType.speech) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VoiceQuizScreen(
            module: module,
            activity: activity,
          ),
        ),
      );
      return;
    }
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

              Row(
                children: [
                  MascotBadge(
                    size: 76,
                    emoji: module.emoji,
                    backgroundColor: const Color(0xFFC4E7FF),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: PageTitle(
                      title: module.title,
                      subtitle: module.subtitle,
                      titleColor: module.titleColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              ...module.activities.map(
                (activity) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: ModuleActivityCard(
                    activity: activity,
                    onTap: () => openActivity(context, activity),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              ChunkyButton(
                label: 'Start Quiz',
                icon: Icons.play_arrow_rounded,
                onTap: () {
                  final activity = module.activities.firstWhere(
                    (activity) =>
                        activity.type == ActivityType.quiz ||
                        activity.type == ActivityType.speech,
                  );

                  openActivity(context, activity);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModuleActivityCard extends StatelessWidget {
  final ModuleActivity activity;
  final VoidCallback onTap;

  const ModuleActivityCard({
    super.key,
    required this.activity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    String modeLabel = 'Activity';

    if (activity.type == ActivityType.lesson) {
      modeLabel = 'Lesson';
    } else if (activity.type == ActivityType.quiz) {
      modeLabel = 'Multiple Choice';
    } else if (activity.type == ActivityType.speech) {
      modeLabel = 'Voice Quiz';
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 128,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: activity.color,
          borderRadius: BorderRadius.circular(36),
          border: Border.all(
            color: activity.borderColor,
            width: 3.5,
          ),
          boxShadow: [
            BoxShadow(
              color: activity.borderColor,
              offset: const Offset(0, 6),
              blurRadius: 0,
            ),
          ],
        ),
        child: Row(
          children: [
            MascotBadge(
              size: 68,
              emoji: activity.emoji,
              backgroundColor: const Color(0xFFC4E7FF),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: LearnItText.cardTitle,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    activity.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: LearnItText.cardSubtitle,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    modeLabel,
                    style: LearnItText.smallLabel,
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Container(
              height: 50,
              width: 50,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                activity.icon,
                color: LearnItColors.primary,
                size: 27,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
