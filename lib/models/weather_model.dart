import 'package:flutter/material.dart';

class WeatherModel {
  final String time;
  final String temp;
  final String condition;
  final String wind;
  final String wot;
  final String icon;
  final List<Color> gradient;

  WeatherModel({
    required this.time,
    required this.temp,
    required this.condition,
    required this.wind,
    required this.wot,
    required this.icon,
    required this.gradient,
  });
}
