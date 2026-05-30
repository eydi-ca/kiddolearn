import 'package:flutter/material.dart';

import 'core/learnit_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const LearnItApp());
}

class LearnItApp extends StatelessWidget {
  const LearnItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KiddoLearn',
      debugShowCheckedModeBanner: false,
      theme: LearnItTheme.theme,
      home: const SplashScreen(),
    );
  }
}