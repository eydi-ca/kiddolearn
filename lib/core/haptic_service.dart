import 'package:flutter/services.dart';

class HapticService {
  static Future<void> wrongAnswer() async {
    await HapticFeedback.heavyImpact();
    await Future.delayed(const Duration(milliseconds: 90));
    await HapticFeedback.heavyImpact();
  }

  static Future<void> quizComplete() async {
    await HapticFeedback.vibrate();
    await Future.delayed(const Duration(milliseconds: 120));
    await HapticFeedback.mediumImpact();
  }

  static Future<void> tap() async {
    await HapticFeedback.selectionClick();
  }
}