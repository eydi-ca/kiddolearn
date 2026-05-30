import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';

class PageTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool centered;
  final Color? titleColor;

  const PageTitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.centered = false,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: centered ? Alignment.center : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
            centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            textAlign: centered ? TextAlign.center : TextAlign.left,
            style: LearnItText.screenTitle.copyWith(
              color: titleColor ?? LearnItColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: centered ? TextAlign.center : TextAlign.left,
            style: LearnItText.screenSubtitle,
          ),
        ],
      ),
    );
  }
}