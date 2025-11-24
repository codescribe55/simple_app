import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'custom_nav_button.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabChange;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomNavButton(
              icon: CupertinoIcons.scope,
              label: 'Goal',
              isActive: selectedIndex == 0,
              onTap: () => onTabChange(0),
            ),
            CustomNavButton(
              icon: Icons.assignment_outlined,
              label: 'Chant',
              isActive: selectedIndex == 1,
              onTap: () => onTabChange(1),
            ),
            CustomNavButton(
              icon: CupertinoIcons.flame,
              label: 'Streak',
              isActive: selectedIndex == 2,
              onTap: () => onTabChange(2),
            ),
            CustomNavButton(
              icon: CupertinoIcons.person,
              label: 'Profile',
              isActive: selectedIndex == 3,
              onTap: () => onTabChange(3),
            ),
          ],
        ),
      ),
    );
  }
}
 