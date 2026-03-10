import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'Goldrush';
  
  // Storage Keys
  static const String habitBoxName = 'habits';
  static const String goalBoxName = 'goals';
  static const String settingsBoxName = 'settings';
  
  // Default Settings
  static const TimeOfDay defaultMorningDigest = TimeOfDay(hour: 8, minute: 0);
  static const TimeOfDay defaultEveningDigest = TimeOfDay(hour: 21, minute: 0);
}
