import 'dart:async';
import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/mock_data_service.dart';

/// Provider for managing weather-related state
class WeatherProvider extends ChangeNotifier {
  WeatherModel? _currentWeather;
  bool _isLoading = false;
  String? _error;

  WeatherModel? get currentWeather => _currentWeather;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Fetches current weather data
  Future<void> fetchWeatherData() async {
    _setLoading(true);
    _error = null;
    
    try {
      final weatherData = await MockDataService.getCurrentWeatherData();
      _currentWeather = weatherData;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to fetch weather data: ${e.toString()}';
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  /// Updates weather data periodically (every minute)
  void startPeriodicUpdates() {
    fetchWeatherData();
    // Update every minute to reflect time-based changes
    Timer.periodic(const Duration(minutes: 1), (timer) {
      fetchWeatherData();
    });
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Gets the appropriate temperature icon color based on time
  Color getTemperatureColor() {
    if (_currentWeather == null) return Colors.blue;
    
    final temp = int.tryParse(_currentWeather!.temp) ?? 17;
    if (temp <= 20) return Colors.blue;
    if (temp <= 25) return Colors.orange;
    return Colors.red;
  }

  /// Gets the appropriate temperature icon asset based on time
  String getTemperatureIconAsset() {
    if (_currentWeather == null) return 'page1asset/tmpcolorblue.png';
    
    final timeRange = _currentWeather!.time;
    if (timeRange.contains('11:00 AM - 12:00 PM')) {
      return 'page1asset/tmpcolorblue.png';
    } else if (timeRange.contains('12:00 PM - 1:00 PM')) {
      return 'page1asset/tmpcolorred.png';
    } else if (timeRange.contains('2:30 PM - 3:30 PM')) {
      return 'page1asset/tmpcolorgreen.png';
    }
    return 'page1asset/tmpcolorblue.png';
  }
}