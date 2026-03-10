import 'package:hive/hive.dart';
import 'package:goldrush/core/enums.dart';

part 'goal_model.g.dart';

@HiveType(typeId: 4)
class GoalModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String? description;
  
  @HiveField(3)
  DateTime deadline;
  
  @HiveField(4)
  double progress; // 0.0 to 1.0 (0% to 100%)
  
  @HiveField(5)
  GoalStatus status;
  
  @HiveField(6)
  DateTime createdAt;

  GoalModel({
    required this.id,
    required this.name,
    this.description,
    required this.deadline,
    this.progress = 0.0,
    this.status = GoalStatus.inProgress,
    required this.createdAt,
  });
}
