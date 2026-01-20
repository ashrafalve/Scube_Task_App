import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';

class CircularChart extends StatelessWidget {
  const CircularChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: 200,
      child: Stack(
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 0,
              centerSpaceRadius: 70,
              startDegreeOffset: 270,
              sections: [
                PieChartSectionData(
                  color: AppColors.primaryBlue,
                  value: 75,
                  title: '',
                  radius: 20,
                  showTitle: false,
                ),
                PieChartSectionData(
                  color: Colors.grey[200]!,
                  value: 25,
                  title: '',
                  radius: 20,
                  showTitle: false,
                ),
              ],
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Total Power', style: AppTextStyles.caption),
                Text('5.53 kw',
                    style: AppTextStyles.heading3
                        .copyWith(color: AppColors.primaryBlue)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
