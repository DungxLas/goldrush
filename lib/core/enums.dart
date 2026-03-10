import 'package:hive/hive.dart';

part 'enums.g.dart';

@HiveType(typeId: 0)
enum HabitType {
  @HiveField(0)
  build,
  @HiveField(1)
  quit,
}

@HiveType(typeId: 1)
enum GoalStatus {
  @HiveField(0)
  inProgress,
  @HiveField(1)
  completed,
  @HiveField(2)
  abandoned,
}

@HiveType(typeId: 2)
enum CheckInStatus {
  @HiveField(0)
  success,
  @HiveField(1)
  failure,
  @HiveField(2)
  skipped, // Freeze card used
}
