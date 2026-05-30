import 'package:flutter/material.dart';

class ProgressDots extends StatelessWidget {
  final int total;
  final int active;
  final Color activeColor;
  final Color outlineColor;

  const ProgressDots({
    super.key,
    this.total = 5,
    required this.active,
    required this.activeColor,
    required this.outlineColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final bool isActive = index < active;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3.5),
          height: 15,
          width: 15,
          decoration: BoxDecoration(
            color: isActive ? activeColor : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive ? outlineColor : Colors.transparent,
              width: 2,
            ),
          ),
        );
      }),
    );
  }
}