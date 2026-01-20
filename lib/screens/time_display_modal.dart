import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/mock_data.dart';
import 'package:weather_icons/weather_icons.dart';

class TimeDisplayModal extends StatelessWidget {
  const TimeDisplayModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        // Card Background
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.darkGray,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Maintain this Time, Temperature & Icon cart",
              style: AppTextStyles.heading3.copyWith(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ...MockData.weatherData.map((data) => _buildTimeCard(data)),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeCard(dynamic data) {
    // data is WeatherModel
    final weather = data; // casting in logic
    IconData icon;
    if (weather.icon == 'sun_cloud') {
      icon = WeatherIcons.day_cloudy;
    } else if (weather.icon == 'sun') {
      icon = WeatherIcons.day_sunny;
    } else {
      icon = WeatherIcons.night_alt_cloudy;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Weather Card
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: weather.gradient,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  BoxedIcon(icon, color: Colors.white, size: 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${weather.temp}°C',
                            style: AppTextStyles.heading3
                                .copyWith(color: Colors.white)),
                        Text(weather.condition,
                            style: AppTextStyles.small
                                .copyWith(color: Colors.white)),
                        Text(weather.wot,
                            style: AppTextStyles.small.copyWith(
                                color: Colors.white.withValues(alpha: 0.7))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Arrow
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Icon(Icons.arrow_left, color: Colors.white, size: 24),
          ),

          // Time Label
          Expanded(
            flex: 2,
            child: Text(
              weather.time,
              style: AppTextStyles.body
                  .copyWith(color: Colors.white, fontSize: 13),
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}
