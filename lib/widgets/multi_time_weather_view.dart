import 'package:flutter/material.dart';

import '../utils/text_styles.dart';

class TimeSlotWeatherCard extends StatelessWidget {
  final String timeRange;
  final String temperatureIcon;
  final String temperature;
  final Color cardColor;
  final VoidCallback onTap;

  const TimeSlotWeatherCard({
    super.key,
    required this.timeRange,
    required this.temperatureIcon,
    required this.temperature,
    required this.cardColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 100,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: cardColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: cardColor.withValues(alpha: 0.3), width: 1),
        ),
        child: Row(
          children: [
            // Temperature Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: cardColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Image.asset(
                temperatureIcon,
                width: 24,
                height: 24,
              ),
            ),
            const SizedBox(width: 16),
            
            // Time Range
            Expanded(
              flex: 2,
              child: Text(
                timeRange,
                style: AppTextStyles.body.copyWith(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            
            // Temperature
            Expanded(
              child: Text(
                temperature,
                textAlign: TextAlign.right,
                style: AppTextStyles.heading3.copyWith(
                  color: cardColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MultiTimeWeatherView extends StatelessWidget {
  const MultiTimeWeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TimeSlotWeatherCard(
          timeRange: '11:00 AM - 12:00 PM',
          temperatureIcon: 'page1asset/tmpcolorblue.png',
          temperature: '28°',
          cardColor: Colors.blue,
          onTap: () {},
        ),
        const SizedBox(height: 8),
        TimeSlotWeatherCard(
          timeRange: '12:00 PM - 1:00 PM',
          temperatureIcon: 'page1asset/tmpcolorred.png',
          temperature: '32°',
          cardColor: Colors.red,
          onTap: () {},
        ),
        const SizedBox(height: 8),
        TimeSlotWeatherCard(
          timeRange: '2:30 PM - 3:30 PM',
          temperatureIcon: 'page1asset/tmpcolorgreen.png',
          temperature: '26°',
          cardColor: Colors.green,
          onTap: () {},
        ),
      ],
    );
  }
}