import 'package:flutter/material.dart';

class LearnItColors {
  static const Color background = Color(0xFFF6FAFE);
  static const Color surface = Colors.white;

  static const Color primary = Color(0xFF5E3BDC);
  static const Color primaryLight = Color(0xFFE6DEFF);

  static const Color yellow = Color(0xFFFFD93D);
  static const Color yellowDark = Color(0xFFE8C426);

  static const Color blue = Color(0xFF6BCBFF);
  static const Color blueDark = Color(0xFF007DAA);

  static const Color purpleCard = Color(0xFFCABEFF);
  static const Color purpleDark = Color(0xFF5E3BDC);

  static const Color pink = Color(0xFFFFC6DD);
  static const Color pinkDark = Color(0xFFFF77B7);

  static const Color green = Color(0xFF8BE28B);
  static const Color greenDark = Color(0xFF55B85A);

  static const Color red = Color(0xFFFF9A9A);
  static const Color redDark = Color(0xFFE45B5B);

  static const Color textDark = Color(0xFF171C1F);
  static const Color textMuted = Color(0xFF5C5A68);
  static const Color textSoft = Color(0xFF777582);

  static const Color borderLight = Color(0xFFDDE3EA);
}

class LearnItText {
  static const TextStyle appLogo = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w900,
    color: LearnItColors.primary,
    height: 1.0,
    letterSpacing: -0.5,
  );

  static const TextStyle heroTitle = TextStyle(
    fontSize: 31,
    fontWeight: FontWeight.w900,
    color: LearnItColors.textDark,
    height: 1.18,
    letterSpacing: -0.4,
  );

  static const TextStyle screenTitle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w900,
    color: LearnItColors.textDark,
    height: 1.15,
    letterSpacing: -0.3,
  );

  static const TextStyle screenSubtitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: LearnItColors.textMuted,
    height: 1.3,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w900,
    color: LearnItColors.textDark,
    height: 1.15,
  );

  static const TextStyle cardSubtitle = TextStyle(
    fontSize: 14.5,
    fontWeight: FontWeight.w700,
    color: LearnItColors.textMuted,
    height: 1.25,
  );

  static const TextStyle button = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w900,
    height: 1.0,
  );

  static const TextStyle smallLabel = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w900,
    color: LearnItColors.primary,
    height: 1.15,
  );
}

class LearnItSpacing {
  static const double pageX = 22;
  static const double pageTop = 10;
  static const double pageBottom = 28;

  static const double section = 22;
  static const double item = 14;
  static const double tight = 8;
}

class LearnItTheme {
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: LearnItColors.background,
      useMaterial3: true,
      fontFamily: null,
      colorScheme: ColorScheme.fromSeed(
        seedColor: LearnItColors.primary,
        background: LearnItColors.background,
      ),
      textTheme: const TextTheme(
        headlineLarge: LearnItText.heroTitle,
        headlineMedium: LearnItText.screenTitle,
        titleLarge: LearnItText.cardTitle,
        bodyLarge: LearnItText.screenSubtitle,
        bodyMedium: LearnItText.cardSubtitle,
      ),
    );
  }
}