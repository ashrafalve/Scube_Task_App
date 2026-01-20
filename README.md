# Scube Dashboard App

A comprehensive solar power monitoring dashboard built with Flutter that provides real-time insights into power generation, consumption, and system performance metrics.

## Features

- Dual Dashboard Views: Navigate between main dashboard and detailed analysis views
- Real-time Power Monitoring: Live AC power, plant generation, and performance metrics
- Comparative Analysis: Yesterday vs today data comparison for key performance indicators
- System Information: PV module details, capacity specifications, and inverter performance
- Responsive Design: Optimized for mobile devices with clean, modern UI
- Status Indicators: Visual indicators for active/inactive system components

## Requirements

- Flutter SDK (>= 3.0.0)
- Dart SDK (>= 2.17.0)
- Android Studio / VS Code with Flutter extensions
- For iOS: Xcode (macOS only)

## Installation & Setup

1. Clone the repository
   ```bash
   git clone <your-repo-url>
   cd scube_app_task
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Check Flutter setup
   ```bash
   flutter doctor
   ```

## Running the App

### For Development:

Android:
```bash
flutter run
```

iOS:
```bash
flutter run -d ios
```

Web:
```bash
flutter run -d chrome
```

### For Production Build:

Android APK:
```bash
flutter build apk
```

iOS Build:
```bash
flutter build ios
```

Web Build:
```bash
flutter build web
```

## Project Structure

```
scube_app_task/
├── lib/
│   ├── constants/           # App-wide constants
│   │   └── app_constants.dart
│   ├── models/             # Data models
│   │   ├── data_source_model.dart
│   │   ├── power_data_model.dart
│   │   └── weather_model.dart
│   ├── providers/          # State management
│   │   ├── auth_provider.dart
│   │   ├── dashboard_provider.dart
│   │   └── weather_provider.dart
│   ├── screens/            # UI screens
│   │   ├── dashboard_first_page.dart
│   │   ├── dashboard_second_page.dart
│   │   ├── login_screen.dart
│   │   ├── registration_screen.dart
│   │   ├── splash_screen.dart
│   │   └── time_display_modal.dart
│   ├── services/           # Business logic & API calls
│   │   └── mock_data_service.dart
│   ├── utils/              # Utility functions
│   │   ├── alert_helper.dart
│   │   ├── colors.dart
│   │   └── mock_data.dart
│   ├── widgets/            # Reusable UI components
│   │   └── weather_card.dart
│   └── main.dart          # App entry point
├── assets/                # Images & assets
│   ├── page1asset/        # Dashboard first page icons
│   ├── page2asset/        # Dashboard second page icons
│   └── loginasset/        # Authentication screen assets
├── android/               # Android platform configuration
├── ios/                   # iOS platform configuration
├── web/                   # Web platform configuration
├── test/                  # Unit and widget tests
└── pubspec.yaml           # Dependencies & metadata
```

### Key Architecture Notes

- MVVM Pattern: Separates UI (screens), business logic (providers), and data (models)
- Provider Pattern: Used for state management across the app
- Modular Structure: Each feature has its own folder for maintainability
- Asset Organization: Page-specific assets in separate folders for clarity
- Multi-Platform: Configured for Android, iOS, and Web deployment

## Key Components

- `DashboardFirstPage`: Main dashboard with power metrics and system overview
- `DashboardSecondPage`: Detailed analysis with tabs and data cards
- `WeatherCard`: Weather information display
- Power metrics grid showing live and cumulative data
- Comparative analysis for performance tracking

## Development Notes

- The app follows Material Design principles
- State management is handled locally within widgets
- Error handling included for asset loading failures
- Responsive layouts work across different screen sizes

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request
