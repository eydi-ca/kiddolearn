import 'package:flutter/material.dart';

import '../core/learnit_theme.dart';
import 'home_screen.dart';
import 'settings_screen.dart';
import 'stars_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const StarsScreen(),
    const SettingsScreen(),
  ];

  void changeTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LearnItColors.background,
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: LearnItBottomNav(
        selectedIndex: selectedIndex,
        onChanged: changeTab,
      ),
    );
  }
}

class LearnItBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const LearnItBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      padding: const EdgeInsets.fromLTRB(28, 7, 28, 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(30),
        ),
        border: Border.all(
          color: LearnItColors.borderLight,
          width: 2.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BottomNavItem(
            icon: Icons.home_rounded,
            label: 'Home',
            selected: selectedIndex == 0,
            onTap: () => onChanged(0),
          ),
          BottomNavItem(
            icon: Icons.star_border_rounded,
            label: 'Stars',
            selected: selectedIndex == 1,
            onTap: () => onChanged(1),
          ),
          BottomNavItem(
            icon: Icons.settings_outlined,
            label: 'Settings',
            selected: selectedIndex == 2,
            onTap: () => onChanged(2),
          ),
        ],
      ),
    );
  }
}

class BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const BottomNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const Color selectedText = Color(0xFF705D00);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: selected ? 104 : 84,
        height: 64,
        decoration: BoxDecoration(
          color: selected ? LearnItColors.yellow : Colors.transparent,
          borderRadius: BorderRadius.circular(32),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: LearnItColors.yellowDark,
                    offset: Offset(0, 4),
                    blurRadius: 0,
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: selected ? selectedText : LearnItColors.textDark,
              size: 25,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: selected ? selectedText : LearnItColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}