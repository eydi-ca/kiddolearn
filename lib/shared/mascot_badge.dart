import 'package:flutter/material.dart';

class MascotBadge extends StatelessWidget {
  final double size;
  final String emoji;
  final Color backgroundColor;

  const MascotBadge({
    super.key,
    this.size = 82,
    this.emoji = '🤖',
    this.backgroundColor = const Color(0xFFBDEEFF),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      padding: EdgeInsets.all(size * 0.08),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFE9EDF3),
          width: size * 0.055,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            emoji,
            style: TextStyle(fontSize: size * 0.42),
          ),
        ),
      ),
    );
  }
}