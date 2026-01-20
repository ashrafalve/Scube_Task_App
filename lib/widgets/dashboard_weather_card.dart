import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_icons/weather_icons.dart';

import '../models/weather_model.dart';
import '../providers/weather_provider.dart';
import '../utils/text_styles.dart';

/// Enhanced Weather Card Widget with dynamic time-based updates
/// 
/// This widget displays weather information that changes based on the current time.
/// It automatically updates every minute to reflect real-time changes.
class DashboardWeatherCard extends StatefulWidget {
  final VoidCallback? onTap;

  const DashboardWeatherCard({
    super.key,
    this.onTap,
  });

  @override
  State<DashboardWeatherCard> createState() => _DashboardWeatherCardState();
}

class _DashboardWeatherCardState extends State<DashboardWeatherCard> {
  String _currentTime = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _startClock();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initialize weather data when widget is first built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().startPeriodicUpdates();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startClock() {
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      _updateTime();
    });
  }

  void _updateTime() {
    final now = DateTime.now();
    final formattedTime = _formatTime(now);
    
    if (mounted) {
      setState(() {
        _currentTime = formattedTime;
      });
    }
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, weatherProvider, child) {
        if (weatherProvider.isLoading && weatherProvider.currentWeather == null) {
          return _buildLoadingCard();
        }

        if (weatherProvider.error != null) {
          return _buildErrorCard(weatherProvider.error!);
        }

        final weather = weatherProvider.currentWeather;
        if (weather == null) {
          return _buildEmptyCard();
        }

        return _buildWeatherCard(weather, weatherProvider);
      },
    );
  }

  Widget _buildWeatherCard(WeatherModel weather, WeatherProvider provider) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        height: 120,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: weather.gradient,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left side - Temperature with dynamic icon
            _buildTemperatureSection(weather, provider),
            
            // Center - Weather Icon
            _buildWeatherIcon(weather.icon),
            
            // Right side - Location and Time
            _buildLocationTimeSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildTemperatureSection(WeatherModel weather, WeatherProvider provider) {
    return Expanded(
      flex: 2,
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    '${weather.temp}°',
                    style: AppTextStyles.heading1.copyWith(
                      fontSize: 48,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Dynamic temperature icon based on time
                  Image.asset(
                    provider.getTemperatureIconAsset(),
                    width: 32,
                    height: 32,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.device_thermostat,
                        color: Colors.white,
                        size: 32,
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'FEELS LIKE ${(int.parse(weather.temp) + 5).toString()}°',
                style: AppTextStyles.body.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherIcon(String iconPath) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Image.asset(
        iconPath,
        width: 36,
        height: 36,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            WeatherIcons.day_sunny_overcast,
            color: Colors.white,
            size: 36,
          );
        },
      ),
    );
  }

  Widget _buildLocationTimeSection() {
    return Expanded(
      flex: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'THANE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _currentTime.isEmpty ? 'Loading...' : _currentTime,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingCard() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildErrorCard(String error) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.red[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Weather Error: $error',
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyCard() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Text(
          'No weather data available',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}