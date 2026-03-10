import 'package:flutter/material.dart';
import 'package:goldrush/core/constants.dart';
import 'package:goldrush/data/models/settings_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SettingsProvider extends ChangeNotifier {
  final Box _settingsBox = Hive.box(AppConstants.settingsBoxName);
  late SettingsModel _settings;

  SettingsModel get settings => _settings;

  void init() {
    _settings = _settingsBox.get('current_settings') ?? SettingsModel();
  }

  Future<void> updateTheme(bool isDark) async {
    _settings.isDarkMode = isDark;
    await _saveSettings();
  }

  Future<void> updateMorningDigest(int hour, int minute) async {
    _settings.morningDigestHour = hour;
    _settings.morningDigestMinute = minute;
    await _saveSettings();
  }

  Future<void> updateEveningDigest(int hour, int minute) async {
    _settings.eveningDigestHour = hour;
    _settings.eveningDigestMinute = minute;
    await _saveSettings();
  }

  Future<void> _saveSettings() async {
    await _settingsBox.put('current_settings', _settings);
    notifyListeners();
  }

  ThemeMode get themeMode => _settings.isDarkMode ? ThemeMode.dark : ThemeMode.light;
}
