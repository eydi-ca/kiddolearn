import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';

class LearnItHeader extends StatelessWidget {
  final bool showBack;
  final VoidCallback? onBack;

  const LearnItHeader({
    super.key,
    this.showBack = false,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBack)
          GestureDetector(
            onTap: onBack ?? () => Navigator.pop(context),
            child: Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: LearnItColors.borderLight,
                  width: 2.5,
                ),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: LearnItColors.primary,
                size: 20,
              ),
            ),
          )
        else
          Container(
            height: 48,
            width: 48,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: LearnItColors.primary,
                width: 2.2,
              ),
            ),
            child: Image.asset(
              'assets/images/app_logo.png',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) {
                return const Center(
                  child: Text(
                    '🤖',
                    style: TextStyle(fontSize: 22),
                  ),
                );
              },
            ),
          ),

        const SizedBox(width: 12),

        const Text(
          'KiddoLearn',
          style: LearnItText.appLogo,
        ),

        const Spacer(),

        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: LearnItColors.primaryLight,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: LearnItColors.primary.withOpacity(0.22),
                offset: const Offset(0, 4),
                blurRadius: 0,
              ),
            ],
          ),
          child: const Icon(
            Icons.face_rounded,
            color: LearnItColors.primary,
            size: 27,
          ),
        ),
      ],
    );
  }
}