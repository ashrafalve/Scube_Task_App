import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../models/power_data_model.dart';
import '../models/data_source_model.dart';

class MockData {
  static final List<WeatherModel> weatherData = [
    WeatherModel(
      time: '11:00 am - 12:00 pm',
      temp: '17',
      condition: 'Mostly Sunny',
      wind: '26 MPH / NW',
      wot: '15:20 WoT',
      icon: 'sun_cloud',
      gradient: [const Color(0xFF6366F1), const Color(0xFFA78BFA)],
    ),
    WeatherModel(
      time: '12:00 pm - 01:00 pm',
      temp: '30',
      condition: 'Sunny',
      wind: '26 MPH / NW',
      wot: '15:20 WoT',
      icon: 'sun',
      gradient: [const Color(0xFFFFA500), const Color(0xFFFFD93D)],
    ),
    WeatherModel(
      time: '02:30 pm - 03:30 pm',
      temp: '19',
      condition: 'Cloudy',
      wind: '26 MPH / NW',
      wot: '15:20 WoT',
      icon: 'moon_cloud',
      gradient: [const Color(0xFF312E81), const Color(0xFF4C1D95)],
    ),
  ];

  static final PowerDataModel powerData = PowerDataModel(
    yesterday: PowerStats(
      acPower: '9826.50 kW',
      netEnergy: '6429.16 kWh',
      specificYield: '1.21 kWh/kWp',
    ),
    today: PowerStats(
      acPower: '23215.68 kW',
      netEnergy: '4879.77 kWh',
      specificYield: '0.84 kWh/kWp',
    ),
  );

  static final List<DataSourceModel> dataSources = [
    DataSourceModel(
      name: 'Data View',
      type: 'All data',
      icon: Icons.description,
      color: Colors.blue,
      data1: '10000.63',
      data2: '14660.63',
    ),
    DataSourceModel(
      name: 'Data Type 2',
      type: 'Browse',
      icon: Icons.description,
      color: Colors.orange,
      data1: '15000.63',
      data2: '14660.63',
    ),
    DataSourceModel(
      name: 'Data Type 3',
      type: 'Recents',
      icon: Icons.description,
      color: Colors.green,
      data1: '12000.00',
      data2: '11000.00',
    ),
    DataSourceModel(
      name: 'Data Type 4',
      type: 'Archives',
      icon: Icons.description,
      color: Colors.purple,
      data1: '9000.50',
      data2: '8500.20',
    ),
  ];
}
