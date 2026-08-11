import 'package:flutter/material.dart';
import 'tabs/today_tab.dart';
import 'tabs/program_tab.dart';
import 'tabs/food_tab.dart';
import 'tabs/progress_tab.dart';
import 'tabs/exercise_tab.dart';
import 'tabs/profile_tab.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const TodayTab(),
    const ProgramTab(),
    const FoodTab(),
    const ProgressTab(),
    const ExerciseTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SNAPFIT',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            color: Color(0xFF10B981),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: const Row(
              children: [
                Text(
                  '0',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(width: 4),
                Text(
                  'GÜN SERİ',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF0F172A),
          selectedItemColor: const Color(0xFF10B981),
          unselectedItemColor: Colors.grey,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.assignment_rounded), label: 'Bugün'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month_rounded), label: 'Program'),
            BottomNavigationBarItem(icon: Icon(Icons.restaurant_rounded), label: 'Beslenme'),
            BottomNavigationBarItem(icon: Icon(Icons.show_chart_rounded), label: 'İlerleme'),
            BottomNavigationBarItem(icon: Icon(Icons.fitness_center_rounded), label: 'Egzersiz'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
