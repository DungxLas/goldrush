import 'package:flutter/material.dart';
import 'package:goldrush/core/enums.dart';
import 'package:goldrush/data/models/habit_model.dart';
import 'package:goldrush/data/repositories/habit_repository.dart';
import 'package:uuid/uuid.dart';

class HabitProvider extends ChangeNotifier {
  final HabitRepository _repository = HabitRepository();
  List<HabitModel> _habits = [];

  List<HabitModel> get habits => _habits;
  List<HabitModel> get buildHabits => _habits.where((h) => h.type == HabitType.build).toList();
  List<HabitModel> get quitHabits => _habits.where((h) => h.type == HabitType.quit).toList();

  Future<void> init() async {
    await _repository.init();
    _loadHabits();
    if (_habits.isEmpty) {
      await _seedData();
    }
  }

  Future<void> _seedData() async {
    await addHabit(name: 'Uống 2L nước', type: HabitType.build, description: 'Sức khỏe là vàng');
    await addHabit(name: 'Đọc sách 15p', type: HabitType.build, description: 'Phát triển bản thân');
    await addHabit(name: 'Hạn chế trà sữa', type: HabitType.quit, description: 'Tiết kiệm và giảm đường');
    _loadHabits();
  }

  void _loadHabits() {
    _habits = _repository.getAllHabits();
    notifyListeners();
  }

  Future<void> addHabit({
    required String name,
    String? description,
    required HabitType type,
  }) async {
    final habit = HabitModel(
      id: const Uuid().v4(),
      name: name,
      description: description,
      type: type,
      createdAt: DateTime.now(),
    );
    await _repository.addHabit(habit);
    _loadHabits();
  }

  Future<void> toggleCheckIn(String habitId) async {
    final habit = _habits.firstWhere((h) => h.id == habitId);
    final now = DateTime.now();
    
    // Check if already checked in today (simplified check)
    final isCheckedInToday = habit.lastCheckIn != null &&
        habit.lastCheckIn!.year == now.year &&
        habit.lastCheckIn!.month == now.month &&
        habit.lastCheckIn!.day == now.day;

    if (!isCheckedInToday) {
      await _repository.checkIn(habitId, now);
      _loadHabits();
    }
  }

  Future<void> reportRelapse(String habitId) async {
    await _repository.reportRelapse(habitId, DateTime.now());
    _loadHabits();
  }
}
