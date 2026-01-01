import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_drawing/path_drawing.dart';

import '../controller/streakController.dart';
import '../helperWidgets/pathPainter.dart';
import '../model/streakModule.dart';

const List<Offset> streakPositions = [
  Offset(0.5, 0.9),
  Offset(0.75, 0.8),
  Offset(0.3, 0.7),
  Offset(0.5, 0.6),
  Offset(0.75, 0.5),
  Offset(0.3, 0.4),
  Offset(0.5, 0.3),
  Offset(0.7, 0.2),
];

class StreakScreen extends StatelessWidget {
  StreakScreen({super.key});

  final StreakController controller = Get.put(StreakController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB2F4FF),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.streak.value;
        if (data == null) return const SizedBox();

        return SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: PathPainter(),
                ),
              ),
              ..._buildDayBubbles(data.days),
            ],
          ),
        );
      }),
    );
  }

  List<Widget> _buildDayBubbles(List<StreakDay> days) {
    return List.generate(days.length, (index) {
      final day = days[index];
      final pos = streakPositions[index];

      return Positioned(
        left: pos.dx * Get.width - 40,
        top: pos.dy * Get.height - 40,
        child: Column(
          children: [
            if (day.isCurrent) _todayBubble(day),
            _dayCircle(day),
          ],
        ),
      );
    });
  }

  Widget _dayCircle(StreakDay day) {
    return Container(
      width: 80,
      height: 50,
      decoration: BoxDecoration(
        color: day.isCompleted || day.isCurrent
            ? const Color(0xFF4FB3BF)
            : const Color(0xFF8EDAE6),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        'Day ${day.dayNumber}',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _todayBubble(StreakDay day) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF4FB3BF),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            day.topic.title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          ...day.topic.modules.map(
            (m) => Text(
              m.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
