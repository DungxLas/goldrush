import 'package:hive/hive.dart';
import 'package:goldrush/core/enums.dart';

part 'habit_model.g.dart';

@HiveType(typeId: 3)
class HabitModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String? description;
  
  @HiveField(3)
  HabitType type;
  
  @HiveField(4)
  DateTime createdAt;
  
  @HiveField(5)
  int currentStreak;
  
  @HiveField(6)
  int longestStreak;
  
  @HiveField(7)
  DateTime? lastCheckIn;

  HabitModel({
    required this.id,
    required this.name,
    this.description,
    required this.type,
    required this.createdAt,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastCheckIn,
  });
}
