import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learningapp/view/home.dart';
import 'package:learningapp/view/streakScreen.dart';

import '../controller/bottomNavController.dart';
import 'subjectScreen.dart';

class MainShell extends StatelessWidget {
  MainShell({super.key});

  final BottomNavController navController = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.white,
        body: IndexedStack(
          index: navController.currentIndex.value,
          children: [
            HomeView(),
            SubjectsScreen(),
            StreakScreen(),
            const Placeholder(),
          ],
        ),
        bottomNavigationBar: _CustomBottomNav(),
      ),
    );
  }
}

class _CustomBottomNav extends StatelessWidget {
  final BottomNavController controller = Get.find();

  _CustomBottomNav();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home, "Home", 0),
          _navItem(Icons.menu_book, "Learn", 1),
          _navItem(Icons.calendar_today, "Calendar", 2),
          _navItem(Icons.person_outline, "Profile", 3),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final bool isActive = controller.currentIndex.value == index;

    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFE0F7FA) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isActive ? const Color(0xFF00BCD4) : Colors.grey,
            ),
            if (isActive) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF00BCD4),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
