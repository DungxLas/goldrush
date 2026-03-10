import 'package:hive/hive.dart';
import 'package:goldrush/core/enums.dart';

part 'check_in_model.g.dart';

@HiveType(typeId: 5)
class CheckInModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String habitId;
  
  @HiveField(2)
  final DateTime date; // Should be normalized to date only
  
  @HiveField(3)
  final CheckInStatus status;
  
  @HiveField(4)
  final bool isLateCheckIn;

  CheckInModel({
    required this.id,
    required this.habitId,
    required this.date,
    required this.status,
    this.isLateCheckIn = false,
  });
}
