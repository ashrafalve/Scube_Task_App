import 'dart:async';
import 'package:flutter/material.dart';

class WeatherCard extends StatefulWidget {
  const WeatherCard({super.key});

  @override
  WeatherCardState createState() => WeatherCardState();
}

class WeatherCardState extends State<WeatherCard> {
  late Timer _timer;
  late PageState _pageState;

  @override
  void initState() {
    super.initState();
    _updateState();
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _updateState();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _updateState() {
    final now = DateTime.now();
    final hour = now.hour;
    final minute = now.minute;

    if (hour == 11 && minute >= 0 && minute <= 59) {
      _pageState = PageState.elevenToTwelve;
    } else if (hour == 12 && minute >= 0 && minute <= 59) {
      _pageState = PageState.twelveToOne;
    } else if (hour == 14 && minute >= 30 || hour == 15 && minute <= 30) {
      _pageState = PageState.twoThirtyToThreeThirty;
    } else {
      // Default state
      _pageState = PageState.elevenToTwelve;
    }
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    String temp;
    String weatherIcon;

    switch (_pageState) {
      case PageState.elevenToTwelve:
        temp = '17°C';
        weatherIcon = 'sun_and_cloud_icon.png';
        break;
      case PageState.twelveToOne:
        temp = '30°C';
        weatherIcon = 'Asset2.png';
        break;
      case PageState.twoThirtyToThreeThirty:
        temp = '19°C';
        weatherIcon = 'Asset4.png';
        break;
    }

    return Container(
      width: double.infinity,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF7B61FF), Color(0xFF2196F3), Color(0xFFE91E63)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
       child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(
                  Radius.circular(16),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          temp,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Module \nTemperature',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 10,
                          ),
                        ),
                      ],
                     ),
                     const Spacer(),
                    Image.asset(
                      'page1asset/${_getTemperatureIcon()}',
                      width: 48,
                      height: 48,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.device_thermostat,
                          color: Colors.grey,
                          size: 48,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
           ),
           Expanded(
             flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                         RichText(
                           text: const TextSpan(
                             children: [
                               TextSpan(
                                 text: '26 MPH / NW\n',
                                 style: TextStyle(
                                   color: Colors.white,
                                   fontSize: 16,
                                   fontWeight: FontWeight.w600,
                                 ),
                               ),
                               TextSpan(
                                 text: 'Wind Speed & Direction',
                                 style: TextStyle(
                                   color: Colors.white70,
                                   fontSize: 9,
                                 ),
                               ),
                             ],
                           ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 2,
                            width: 60,
                           decoration: BoxDecoration(
                             gradient: LinearGradient(
                                colors: [
                                  Colors.white.withValues(alpha: 0.0),
                                  Colors.white54,
                                  Colors.white.withValues(alpha: 0.0),
                                ],
                               begin: Alignment.centerLeft,
                               end: Alignment.centerRight,
                             ),
                           ),
                          ),
                          const SizedBox(height: 8),
                          RichText(
                           text: const TextSpan(
                             children: [
                               TextSpan(
                                 text: '15.20 w/m²\n',
                                 style: TextStyle(
                                   color: Colors.white,
                                   fontSize: 16,
                                   fontWeight: FontWeight.w600,
                                 ),
                               ),
                               TextSpan(
                                 text: 'Effective Irradiation',
                                 style: TextStyle(
                                   color: Colors.white70,
                                   fontSize: 9,
                                 ),
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                   ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Image.asset(
                  'page1asset/$weatherIcon',
                  width: 48,
                  height: 48,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.wb_sunny,
                      color: Colors.white,
                      size: 48,
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getTemperatureIcon() {
    switch (_pageState) {
      case PageState.elevenToTwelve:
        return 'tmpcolorblue.png';
      case PageState.twelveToOne:
        return 'tmpcolorred.png';
      case PageState.twoThirtyToThreeThirty:
        return 'tmpcolorgreen.png';
    }
  }

}

enum PageState {
  elevenToTwelve,
  twelveToOne,
  twoThirtyToThreeThirty,
}
