/// 遊戲核心常數定義
class GameConstants {
  // 冒險者相關常數
  static const int maxAdventurerLevel = 100;
  static const int baseExperienceRequired = 100;
  static const double experienceMultiplier = 1.2;
  
  // 任務相關常數
  static const int maxConcurrentQuests = 5;
  static const int questCooldownMinutes = 5;
  
  // 裝備相關常數
  static const int maxEquipmentEnhanceLevel = 15;
  static const double enhanceSuccessBaseRate = 0.8;
  static const double enhanceSuccessDecayRate = 0.05;
  
  // 公會相關常數
  static const int maxGuildLevel = 50;
  static const int baseGuildCapacity = 10;
  static const int guildCapacityPerLevel = 2;
  
  // UI相關常數
  static const double defaultPadding = 16.0;
  static const double cardBorderRadius = 8.0;
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  
  // 儲存相關常數
  static const String saveDataKey = 'guild_save_data';
  static const String settingsKey = 'game_settings';
}

/// 遊戲難度等級
enum Difficulty {
  easy(1.0, '簡單'),
  normal(1.5, '普通'), 
  hard(2.0, '困難'),
  extreme(3.0, '極難');
  
  const Difficulty(this.multiplier, this.displayName);
  
  final double multiplier;
  final String displayName;
}

/// 稀有度等級
enum Rarity {
  common(1, '普通', 0xFF9E9E9E),
  uncommon(2, '少見', 0xFF4CAF50),
  rare(3, '稀有', 0xFF2196F3),
  epic(4, '史詩', 0xFF9C27B0),
  legendary(5, '傳說', 0xFFFF9800);
  
  const Rarity(this.level, this.displayName, this.colorValue);
  
  final int level;
  final String displayName;
  final int colorValue;
}
