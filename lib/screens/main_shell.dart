import 'package:flutter/material.dart';
import 'package:my_gradeapp/screens/grades/grades_screen.dart';
import 'package:my_gradeapp/screens/home/home_screen.dart';
import 'package:my_gradeapp/screens/profile/profile_screen.dart';
import 'package:my_gradeapp/screens/tasks/tasks_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _tabs = [
    _NavItem(Icons.home_rounded, 'Home'),
    _NavItem(Icons.grade_rounded, 'Grades'),
    _NavItem(Icons.task_alt_rounded, 'Tasks'),
    _NavItem(Icons.person_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeScreen(),
      const GradesScreen(),
      const TasksScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: _tabs
            .map(
              (t) => BottomNavigationBarItem(
                icon: Icon(t.icon),
                label: t.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.icon, this.label);
  final IconData icon;
  final String label;
}
