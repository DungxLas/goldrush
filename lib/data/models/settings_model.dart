import 'package:hive/hive.dart';

part 'settings_model.g.dart';

@HiveType(typeId: 6)
class SettingsModel extends HiveObject {
  @HiveField(0)
  int freezeCardsRemaining;
  
  @HiveField(1)
  int morningDigestHour;
  
  @HiveField(2)
  int morningDigestMinute;
  
  @HiveField(3)
  int eveningDigestHour;
  
  @HiveField(4)
  int eveningDigestMinute;
  
  @HiveField(5)
  int themePaletteIndex;
  
  @HiveField(6)
  bool isDarkMode;

  SettingsModel({
    this.freezeCardsRemaining = 3,
    this.morningDigestHour = 8,
    this.morningDigestMinute = 0,
    this.eveningDigestHour = 21,
    this.eveningDigestMinute = 0,
    this.themePaletteIndex = 0,
    this.isDarkMode = false,
  });
}
