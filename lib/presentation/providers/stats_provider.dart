import 'package:flutter/material.dart';
import 'package:goldrush/core/enums.dart';
import 'package:goldrush/data/models/check_in_model.dart';
import 'package:goldrush/data/models/habit_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class StatsProvider extends ChangeNotifier {
  final Box<CheckInModel> _checkInBox = Hive.box<CheckInModel>('check_ins');
  final Box<HabitModel> _habitBox = Hive.box<HabitModel>('habits');

  Map<DateTime, List<CheckInModel>> _groupedCheckIns = {};
  Set<DateTime> _perfectDays = {};
  
  Set<DateTime> get perfectDays => _perfectDays;
  
  void init() {
    _calculateStats();
  }

  void _calculateStats() {
    final checkIns = _checkInBox.values.toList();
    _groupedCheckIns = {};
    _perfectDays = {};

    // Grouping by date
    for (var checkIn in checkIns) {
      final date = DateTime(checkIn.date.year, checkIn.date.month, checkIn.date.day);
      if (!_groupedCheckIns.containsKey(date)) {
        _groupedCheckIns[date] = [];
      }
      _groupedCheckIns[date]!.add(checkIn);
    }

    // A day is Perfect if number of successful check-ins >= total habits 
    // (Simplified: if all habits present at that day were checked in)
    // For now: if successful check-ins >= current total habits
    final totalHabitsCount = _habitBox.length;
    
    if (totalHabitsCount > 0) {
      _groupedCheckIns.forEach((date, list) {
        final successCount = list.where((c) => c.status == CheckInStatus.success || c.status == CheckInStatus.skipped).length;
        if (successCount >= totalHabitsCount) {
          _perfectDays.add(date);
        }
      });
    }

    notifyListeners();
  }

  /// Get completion rate for the last 7 days
  List<double> getWeeklyConsistency() {
    List<double> data = [];
    final now = DateTime.now();
    final totalHabits = _habitBox.length;
    
    if (totalHabits == 0) return List.filled(7, 0.0);

    for (int i = 6; i >= 0; i--) {
      final date = DateTime(now.year, now.month, now.day).subtract(Duration(days: i));
      final successInDay = _groupedCheckIns[date]?.where((c) => c.status == CheckInStatus.success).length ?? 0;
      data.add(successInDay / totalHabits);
    }
    return data;
  }
}
