import 'package:goldrush/core/constants.dart';
import 'package:goldrush/core/enums.dart';
import 'package:goldrush/data/models/goal_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class GoalRepository {
  final Box<GoalModel> _goalBox = Hive.box<GoalModel>(AppConstants.goalBoxName);

  List<GoalModel> getAllGoals() => _goalBox.values.toList();

  Future<void> addGoal(GoalModel goal) async {
    await _goalBox.put(goal.id, goal);
  }

  Future<void> updateProgress(String goalId, double progress) async {
    final goal = _goalBox.get(goalId);
    if (goal == null) return;
    
    goal.progress = progress;
    if (progress >= 1.0) {
      goal.status = GoalStatus.completed;
    }
    await goal.save();
  }

  Future<void> deleteGoal(String goalId) async {
    await _goalBox.delete(goalId);
  }
}
