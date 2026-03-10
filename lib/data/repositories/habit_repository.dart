import 'package:goldrush/core/constants.dart';
import 'package:goldrush/core/enums.dart';
import 'package:goldrush/data/models/check_in_model.dart';
import 'package:goldrush/data/models/habit_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

class HabitRepository {
  final Box<HabitModel> _habitBox = Hive.box<HabitModel>(AppConstants.habitBoxName);
  
  // In a real app, this would be another box for check-ins
  // For simplicity in this step, let's assume we have a check-in box
  static const String checkInBoxName = 'check_ins';

  Future<void> init() async {
    if (!Hive.isBoxOpen(checkInBoxName)) {
      await Hive.openBox<CheckInModel>(checkInBoxName);
    }
  }

  Box<CheckInModel> get _checkInBox => Hive.box<CheckInModel>(checkInBoxName);

  List<HabitModel> getAllHabits() => _habitBox.values.toList();

  Future<void> addHabit(HabitModel habit) async {
    await _habitBox.put(habit.id, habit);
  }

  /// Perform Check-in logic based on business rules
  Future<void> checkIn(String habitId, DateTime date, {bool isLate = false}) async {
    final habit = _habitBox.get(habitId);
    if (habit == null) return;

    // Check if already checked in for this date to avoid duplicates
    final dateOnly = DateTime(date.year, date.month, date.day);
    final existing = _checkInBox.values.where(
      (c) => c.habitId == habitId && 
             c.date.year == dateOnly.year && 
             c.date.month == dateOnly.month && 
             c.date.day == dateOnly.day
    );

    if (existing.isNotEmpty) return;

    // 1. Create Check-in record
    final checkIn = CheckInModel(
      id: const Uuid().v4(),
      habitId: habitId,
      date: dateOnly,
      status: CheckInStatus.success,
      isLateCheckIn: isLate,
    );
    await _checkInBox.add(checkIn);

    // 2. Update Habit Streak
    // Logic: If last check-in was yesterday, increment. If today, do nothing. 
    // If more than 1 day ago, reset then set to 1.
    final lastCheckIn = habit.lastCheckIn;
    if (lastCheckIn == null) {
      habit.currentStreak = 1;
    } else {
      final diff = dateOnly.difference(DateTime(lastCheckIn.year, lastCheckIn.month, lastCheckIn.day)).inDays;
      if (diff == 1) {
        habit.currentStreak += 1;
      } else if (diff > 1) {
        habit.currentStreak = 1;
      }
      // if diff == 0, already handled by "existing.isNotEmpty"
    }

    if (habit.currentStreak > habit.longestStreak) {
      habit.longestStreak = habit.currentStreak;
    }
    
    habit.lastCheckIn = date;
    await habit.save();
  }

  /// Handle "Tái phạm" for Quit Habits
  Future<void> reportRelapse(String habitId, DateTime date) async {
    final habit = _habitBox.get(habitId);
    if (habit == null || habit.type != HabitType.quit) return;

    final dateOnly = DateTime(date.year, date.month, date.day);
    
    final checkIn = CheckInModel(
      id: const Uuid().v4(),
      habitId: habitId,
      date: dateOnly,
      status: CheckInStatus.failure,
    );
    await _checkInBox.add(checkIn);

    habit.currentStreak = 0;
    habit.lastCheckIn = date;
    await habit.save();
  }

  /// Freeze logic (Using Skip card)
  Future<void> freezeHabit(String habitId, DateTime date) async {
    final habit = _habitBox.get(habitId);
    if (habit == null) return;

    final dateOnly = DateTime(date.year, date.month, date.day);
    
    final checkIn = CheckInModel(
      id: const Uuid().v4(),
      habitId: habitId,
      date: dateOnly,
      status: CheckInStatus.skipped,
    );
    await _checkInBox.add(checkIn);

    // Streak stays the same, but we update lastCheckIn to today so it doesn't break tomorrow
    habit.lastCheckIn = date; 
    await habit.save();
  }
}
