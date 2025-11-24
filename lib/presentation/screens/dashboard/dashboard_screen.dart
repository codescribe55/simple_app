import 'package:flutter/material.dart';
import 'package:simple/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:simple/presentation/screens/dashboard/goal_screen.dart';
import 'package:simple/presentation/screens/dashboard/chant_screen.dart';
import 'package:simple/presentation/screens/dashboard/streak_screen.dart';
import 'package:simple/presentation/screens/dashboard/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // Central tab-switch helper
  void _goToTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Jump to Chant tab (index 1)
  void  _goToChantTab() => _goToTab(1);

  @override
  Widget build(BuildContext context) {
    // Inject callbacks only where required
    final List<Widget> screens = [
      GoalScreen(onNavigateToChant: _goToChantTab),
      const ChantScreen(),
      StreakScreen(onNavigateToChant: _goToChantTab),   // ✅ FIXED HERE
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: screens[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onTabChange: _onTabChange,
      ),
    );
  }

  void _onTabChange(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}
