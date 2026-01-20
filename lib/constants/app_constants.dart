import 'package:flutter/material.dart';

/// Application constants used throughout app
class AppConstants {
  // App Information
  static const String appName = 'SCUBE';
  static const String appTagline = 'Control & Monitoring System';
  static const String appVersion = '1.0.0';

  // API Configuration
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration mockApiDelay = Duration(milliseconds: 800);

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);

  // Spacing Constants
  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusExtraLarge = 30.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconExtraLarge = 48.0;

  // Card Dimensions
  static const double cardHeightSmall = 70.0;
  static const double cardHeightMedium = 100.0;
  static const double cardHeightLarge = 120.0;

  // Grid Configuration
  static const int gridCrossAxisCount = 3;
  static const double gridAspectRatio = 1.2;
  static const double gridSpacing = 8.0;

  // Weather Time Ranges (in minutes from midnight)
  static const int morningStart = 660; // 11:00 AM
  static const int morningEnd = 720;   // 12:00 PM
  static const int afternoonStart = 720; // 12:00 PM
  static const int afternoonEnd = 780;   // 1:00 PM
  static const int eveningStart = 870; // 2:30 PM
  static const int eveningEnd = 930;    // 3:30 PM

  // Asset Paths
  static const String logoPath = 'loginasset/asset_logo.png';
  static const String page1AssetPath = 'page1asset/';
  static const String page2AssetPath = 'page2asset/';
  static const String loginAssetPath = 'loginasset/';

  // Weather Icon Paths
  static const String tempBlueIcon = 'page1asset/tmpcolorblue.png';
  static const String tempRedIcon = 'page1asset/tmpcolorred.png';
  static const String tempGreenIcon = 'page1asset/tmpcolorgreen.png';
  static const String sunCloudIcon = 'page1asset/sun_and_cloud_icon.png';
  static const String asset2Icon = 'page1asset/Asset 2.png';
  static const String asset4Icon = 'page1asset/Asset 4.png';

  // Validation Rules
  static const int minPasswordLength = 6;
  static const int maxUsernameLength = 50;
  static const int maxPasswordLength = 128;

  // Error Messages
  static const String errorNetwork = 'Network error. Please check your connection.';
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorInvalidCredentials = 'Invalid username or password.';
  static const String errorEmptyFields = 'Please fill in all required fields.';

  // Success Messages
  static const String loginSuccess = 'Login successful! Welcome back.';
  static const String dataRefreshSuccess = 'Data refreshed successfully.';
  static const String operationSuccess = 'Operation completed successfully.';

  // Loading Messages
  static const String loadingLogin = 'Signing in...';
  static const String loadingData = 'Loading data...';
  static const String refreshingData = 'Refreshing data...';

  // Font Sizes
  static const double fontSmall = 10.0;
  static const double fontMedium = 12.0;
  static const double fontLarge = 14.0;
  static const double fontExtraLarge = 16.0;
  static const double fontTitle = 18.0;
  static const double fontHeading = 24.0;
  static const double fontDisplay = 28.0;

  // Disable constructor
  AppConstants._();
}

/// Extension methods for easy access to constants
extension AppConstantsExtension on AppConstants {
  /// Returns gradient colors based on time of day
  static List<Color> getTimeBasedGradient(int hour) {
    if (hour >= 11 && hour < 12) {
      return [const Color(0xFF89CFF0), const Color(0xFF00B4FF)]; // Blue
    } else if (hour >= 12 && hour < 13) {
      return [const Color(0xFFFF6B6B), const Color(0xFFFFA500)]; // Red/Orange
    } else if (hour >= 14 && hour < 16) {
      return [const Color(0xFF98D8C8), const Color(0xFF4ECDC4)]; // Green
    } else {
      return [const Color(0xFF89CFF0), const Color(0xFF00B4FF)]; // Default Blue
    }
  }

  /// Returns temperature icon based on time range
  static String getTemperatureIcon(int totalMinutes) {
    if (totalMinutes >= AppConstants.morningStart && totalMinutes <= AppConstants.morningEnd) {
      return AppConstants.tempBlueIcon;
    } else if (totalMinutes >= AppConstants.afternoonStart && totalMinutes <= AppConstants.afternoonEnd) {
      return AppConstants.tempRedIcon;
    } else if (totalMinutes >= AppConstants.eveningStart && totalMinutes <= AppConstants.eveningEnd) {
      return AppConstants.tempGreenIcon;
    }
    return AppConstants.tempBlueIcon; // Default
  }
}