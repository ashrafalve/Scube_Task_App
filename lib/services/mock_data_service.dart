import 'dart:async';
import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../models/power_data_model.dart';

/// Service that provides mock data simulating API calls
class MockDataService {
  static const Duration _mockApiDelay = Duration(milliseconds: 800);

  /// Fetches weather data based on current time
  static Future<WeatherModel> getCurrentWeatherData() async {
    // Simulate API delay
    await Future.delayed(_mockApiDelay);
    
    final now = DateTime.now();
    final totalMinutes = now.hour * 60 + now.minute;
    
    if (totalMinutes >= 660 && totalMinutes <= 720) {
      // 11:00 AM - 12:00 PM
      return WeatherModel(
        time: '11:00 AM - 12:00 PM',
        temp: '17',
        condition: 'Mostly Sunny',
        wind: '26 MPH / NW',
        wot: '15.20 w/m²',
        icon: 'page1asset/sun_and_cloud_icon.png',
        gradient: [const Color(0xFF89CFF0), const Color(0xFF00B4FF)],
      );
    } else if (totalMinutes >= 720 && totalMinutes <= 780) {
      // 12:00 PM - 1:00 PM
      return WeatherModel(
        time: '12:00 PM - 1:00 PM',
        temp: '30',
        condition: 'Sunny',
        wind: '26 MPH / NW',
        wot: '15.20 w/m²',
        icon: 'page1asset/Asset 2.png',
        gradient: [const Color(0xFFFF6B6B), const Color(0xFFFFA500)],
      );
    } else if (totalMinutes >= 870 && totalMinutes <= 930) {
      // 2:30 PM - 3:30 PM
      return WeatherModel(
        time: '2:30 PM - 3:30 PM',
        temp: '19',
        condition: 'Cloudy',
        wind: '26 MPH / NW',
        wot: '15.20 w/m²',
        icon: 'page1asset/Asset 4.png',
        gradient: [const Color(0xFF98D8C8), const Color(0xFF4ECDC4)],
      );
    } else {
      // Default time
      return WeatherModel(
        time: _formatTimeRange(now.hour),
        temp: '22',
        condition: 'Partly Cloudy',
        wind: '26 MPH / NW',
        wot: '15.20 w/m²',
        icon: 'page1asset/sun_and_cloud_icon.png',
        gradient: [const Color(0xFF89CFF0), const Color(0xFF00B4FF)],
      );
    }
  }

  /// Fetches power data comparison
  static Future<PowerDataModel> getPowerData() async {
    await Future.delayed(_mockApiDelay);
    
    return PowerDataModel(
      yesterday: PowerStats(
        acPower: '1636.50 kW',
        netEnergy: '332.60 kWh',
        specificYield: '82.58 %',
      ),
      today: PowerStats(
        acPower: '2121.88 kW',
        netEnergy: '273.65 kWh',
        specificYield: '85.61 %',
      ),
    );
  }

  /// Fetches dashboard grid data
  static Future<List<DashboardGridItem>> getDashboardGridData() async {
    await Future.delayed(_mockApiDelay);
    
    return [
      DashboardGridItem(
        label: 'Live AC Power',
        value: '10000 kW',
        icon: 'Live AC Power.png',
        color: '#FF6B6B',
      ),
      DashboardGridItem(
        label: 'Plant Generation',
        value: '82.58 %',
        icon: 'Plant Generation.png',
        color: '#4ECDC4',
      ),
      DashboardGridItem(
        label: 'Live PR',
        value: '85.61 %',
        icon: 'Live PR.png',
        color: '#45B7D1',
      ),
      DashboardGridItem(
        label: 'Cumulative PR',
        value: '27.58 %',
        icon: 'Cumulative PR.png',
        color: '#FFA07A',
      ),
      DashboardGridItem(
        label: 'Return PV',
        value: '10000 ৳',
        icon: 'Return PV(Till Today).png',
        color: '#98D8C8',
      ),
      DashboardGridItem(
        label: 'Total Energy',
        value: '10000 kWh',
        icon: 'Total Energy.png',
        color: '#6C5CE7',
      ),
    ];
  }

  /// Fetches system information data
  static Future<SystemInfoData> getSystemInfoData() async {
    await Future.delayed(_mockApiDelay);
    
    return SystemInfoData(
      totalPvModules: '6372 pcs. (585 Wp each)',
      totalAcCapacity: '3000 KW',
      totalDcCapacity: '3.727 MWp',
      dateOfCommissioning: '17/07/2024',
      numberOfInverters: '30',
    );
  }

  /// Fetches station status data
  static Future<List<StationStatusData>> getStationStatusData() async {
    await Future.delayed(_mockApiDelay);
    
    return [
      StationStatusData(
        name: 'LT_01',
        capacity: '495.505 kWp / 440 kW',
        metrics: [
          MetricData(label: 'Lifetime Energy', value: '352.96 MWh', icon: 'Total Energy.png'),
          MetricData(label: 'Today Energy', value: '273.69 kWh', icon: 'Group 1000011031.png'),
          MetricData(label: 'Prev. Meter Energy', value: '0.00 MWh', icon: 'Group 1000011085.png'),
          MetricData(label: 'Live Power', value: '352.96 MWh', icon: 'Group 1000011086.png'),
        ],
      ),
      StationStatusData(
        name: 'LT_02',
        capacity: '495.505 kWp / 440 kW',
        metrics: [
          MetricData(label: 'Lifetime Energy', value: '352.96 MWh', icon: 'Total Energy.png'),
          MetricData(label: 'Today Energy', value: '273.69 kWh', icon: 'Group 1000011031.png'),
          MetricData(label: 'Prev. Meter Energy', value: '0.00 MWh', icon: 'Group 1000011085.png'),
          MetricData(label: 'Live Power', value: '352.96 MWh', icon: 'Group 1000011086.png'),
        ],
      ),
    ];
  }

  /// Validates login credentials
  static Future<bool> validateLogin(String username, String password) async {
    await Future.delayed(_mockApiDelay);
    
    // Mock validation - in real app, this would be an API call
    return username.isNotEmpty && password.isNotEmpty;
  }

  /// Formats time range based on current hour
  static String _formatTimeRange(int hour) {
    if (hour >= 6 && hour < 12) {
      return 'Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Afternoon';
    } else if (hour >= 17 && hour < 20) {
      return 'Evening';
    } else {
      return 'Night';
    }
  }
}

/// Additional model classes for structured data
class DashboardGridItem {
  final String label;
  final String value;
  final String icon;
  final String color;

  const DashboardGridItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class SystemInfoData {
  final String totalPvModules;
  final String totalAcCapacity;
  final String totalDcCapacity;
  final String dateOfCommissioning;
  final String numberOfInverters;

  const SystemInfoData({
    required this.totalPvModules,
    required this.totalAcCapacity,
    required this.totalDcCapacity,
    required this.dateOfCommissioning,
    required this.numberOfInverters,
  });
}

class StationStatusData {
  final String name;
  final String capacity;
  final List<MetricData> metrics;

  const StationStatusData({
    required this.name,
    required this.capacity,
    required this.metrics,
  });
}

class MetricData {
  final String label;
  final String value;
  final String icon;

  const MetricData({
    required this.label,
    required this.value,
    required this.icon,
  });
}