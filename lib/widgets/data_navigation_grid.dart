import 'package:flutter/material.dart';
import '../screens/dashboard_second_page.dart';

class DataNavigationGrid extends StatelessWidget {
  const DataNavigationGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      Colors.green,
      Colors.blue,
      Colors.purple,
      Colors.orange,
      Colors.yellow,
      Colors.red,
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.2,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            // Navigate to 2nd Page on any tap for demo
            Navigator.of(context).push(
              MaterialPageRoute(
                  builder: (context) => const DashboardSecondPage()),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors[index].withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.bar_chart, // Generic icon as placeholder
                  color: colors[index],
                  size: 20,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
