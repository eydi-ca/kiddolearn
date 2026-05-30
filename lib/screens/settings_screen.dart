import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import '../shared/learnit_header.dart';

import '../shared/page_title.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 10, 22, 100),
        child: Column(
          children: const [
            LearnItHeader(),

            SizedBox(height: 28),

            PageTitle(
              title: 'Settings',
              subtitle: 'Make LearnIt comfy for kids.',
              titleColor: LearnItColors.primary,
            ),

            SizedBox(height: 28),

            SettingCard(
              icon: Icons.volume_up_rounded,
              title: 'Sound Effects',
              subtitle: 'Fun sounds during quizzes',
              enabled: true,
            ),

            SizedBox(height: 16),

            SettingCard(
              icon: Icons.record_voice_over_rounded,
              title: 'Voice Activities',
              subtitle: 'Speech recognition will be added later',
              enabled: false,
            ),

            SizedBox(height: 16),


            SettingCard(
              icon: Icons.child_care_rounded,
              title: 'Kid-Friendly Mode',
              subtitle: 'Large buttons and simple instructions',
              enabled: true,
            ),
          ],
        ),
      ),
    );
  }
}

class SettingCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool enabled;

  const SettingCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: enabled ? LearnItColors.primaryLight : Colors.white,
        borderRadius: BorderRadius.circular(34),
        border: Border.all(
          color: enabled ? LearnItColors.purpleCard : LearnItColors.borderLight,
          width: 3,
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 58,
            width: 58,
            decoration: BoxDecoration(
              color: enabled ? LearnItColors.primary : LearnItColors.borderLight,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: enabled ? Colors.white : LearnItColors.textMuted,
              size: 30,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: LearnItColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14.5,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                    color: LearnItColors.textMuted,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: enabled,
            onChanged: null,
          ),
        ],
      ),
    );
  }
}