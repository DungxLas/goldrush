// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingsModelAdapter extends TypeAdapter<SettingsModel> {
  @override
  final int typeId = 6;

  @override
  SettingsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingsModel(
      freezeCardsRemaining: fields[0] as int,
      morningDigestHour: fields[1] as int,
      morningDigestMinute: fields[2] as int,
      eveningDigestHour: fields[3] as int,
      eveningDigestMinute: fields[4] as int,
      themePaletteIndex: fields[5] as int,
      isDarkMode: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SettingsModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.freezeCardsRemaining)
      ..writeByte(1)
      ..write(obj.morningDigestHour)
      ..writeByte(2)
      ..write(obj.morningDigestMinute)
      ..writeByte(3)
      ..write(obj.eveningDigestHour)
      ..writeByte(4)
      ..write(obj.eveningDigestMinute)
      ..writeByte(5)
      ..write(obj.themePaletteIndex)
      ..writeByte(6)
      ..write(obj.isDarkMode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
