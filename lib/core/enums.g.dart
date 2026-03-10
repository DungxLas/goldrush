// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HabitTypeAdapter extends TypeAdapter<HabitType> {
  @override
  final int typeId = 0;

  @override
  HabitType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return HabitType.build;
      case 1:
        return HabitType.quit;
      default:
        return HabitType.build;
    }
  }

  @override
  void write(BinaryWriter writer, HabitType obj) {
    switch (obj) {
      case HabitType.build:
        writer.writeByte(0);
        break;
      case HabitType.quit:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HabitTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GoalStatusAdapter extends TypeAdapter<GoalStatus> {
  @override
  final int typeId = 1;

  @override
  GoalStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return GoalStatus.inProgress;
      case 1:
        return GoalStatus.completed;
      case 2:
        return GoalStatus.abandoned;
      default:
        return GoalStatus.inProgress;
    }
  }

  @override
  void write(BinaryWriter writer, GoalStatus obj) {
    switch (obj) {
      case GoalStatus.inProgress:
        writer.writeByte(0);
        break;
      case GoalStatus.completed:
        writer.writeByte(1);
        break;
      case GoalStatus.abandoned:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GoalStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CheckInStatusAdapter extends TypeAdapter<CheckInStatus> {
  @override
  final int typeId = 2;

  @override
  CheckInStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return CheckInStatus.success;
      case 1:
        return CheckInStatus.failure;
      case 2:
        return CheckInStatus.skipped;
      default:
        return CheckInStatus.success;
    }
  }

  @override
  void write(BinaryWriter writer, CheckInStatus obj) {
    switch (obj) {
      case CheckInStatus.success:
        writer.writeByte(0);
        break;
      case CheckInStatus.failure:
        writer.writeByte(1);
        break;
      case CheckInStatus.skipped:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CheckInStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
