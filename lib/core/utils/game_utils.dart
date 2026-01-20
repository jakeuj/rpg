import 'dart:math';

/// 遊戲計算工具類別
class GameCalculator {
  static final Random _random = Random();
  
  /// 計算等級所需經驗值
  static int calculateRequiredExperience(int level) {
    if (level <= 1) return 0;
    return (100 * pow(1.2, level - 1)).round();
  }
  
  /// 計算經驗值對應等級
  static int calculateLevel(int totalExperience) {
    int level = 1;
    int requiredExp = 0;
    
    while (totalExperience >= requiredExp) {
      level++;
      requiredExp = calculateRequiredExperience(level);
    }
    
    return level - 1;
  }
  
  /// 計算裝備強化成功率
  static double calculateEnhanceSuccessRate(int currentLevel) {
    const baseRate = 0.8;
    const decayRate = 0.05;
    return (baseRate - (currentLevel * decayRate)).clamp(0.1, 1.0);
  }
  
  /// 計算戰鬥力評分
  static int calculatePowerScore(int hp, int attack, int defense) {
    return (hp * 0.5 + attack * 2 + defense * 1.5).round();
  }
  
  /// 隨機數生成
  static int randomInt(int min, int max) {
    return min + _random.nextInt(max - min + 1);
  }
  
  /// 隨機浮點數生成
  static double randomDouble(double min, double max) {
    return min + _random.nextDouble() * (max - min);
  }
  
  /// 按機率判斷成功
  static bool rollSuccess(double probability) {
    return _random.nextDouble() < probability;
  }
}

/// 字串處理工具
class StringUtils {
  /// 截斷字串並加上省略號
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
  
  /// 首字母大寫
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
  
  /// 格式化數字為可讀字串
  static String formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}

/// 時間工具
class TimeUtils {
  /// 格式化持續時間為可讀字串
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}時${minutes}分';
    } else {
      return '${minutes}分';
    }
  }
  
  /// 計算任務完成時間
  static DateTime calculateQuestEndTime(Duration duration) {
    return DateTime.now().add(duration);
  }
  
  /// 檢查任務是否完成
  static bool isQuestCompleted(DateTime endTime) {
    return DateTime.now().isAfter(endTime);
  }
}
