import 'package:flutter/material.dart';
import 'package:goldrush/core/enums.dart';
import 'package:goldrush/data/models/goal_model.dart';
import 'package:goldrush/data/repositories/goal_repository.dart';
import 'package:uuid/uuid.dart';

class GoalProvider extends ChangeNotifier {
  final GoalRepository _repository = GoalRepository();
  List<GoalModel> _goals = [];

  List<GoalModel> get goals => _goals;
  List<GoalModel> get activeGoals => _goals.where((g) => g.status == GoalStatus.inProgress).toList();
  List<GoalModel> get completedGoals => _goals.where((g) => g.status == GoalStatus.completed).toList();

  void init() {
    _loadGoals();
  }

  void _loadGoals() {
    _goals = _repository.getAllGoals();
    notifyListeners();
  }

  Future<void> addGoal({
    required String name,
    String? description,
    required DateTime deadline,
  }) async {
    final goal = GoalModel(
      id: const Uuid().v4(),
      name: name,
      description: description,
      deadline: deadline,
      createdAt: DateTime.now(),
    );
    await _repository.addGoal(goal);
    _loadGoals();
  }

  Future<void> updateProgress(String goalId, double progress) async {
    await _repository.updateProgress(goalId, progress);
    _loadGoals();
  }

  Future<void> deleteGoal(String goalId) async {
    await _repository.deleteGoal(goalId);
    _loadGoals();
  }
}
