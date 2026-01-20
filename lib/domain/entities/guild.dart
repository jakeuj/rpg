import 'package:equatable/equatable.dart';

/// 公會等級獎勵
class GuildLevelBenefit extends Equatable {
  const GuildLevelBenefit({
    required this.adventurerCapacity,
    required this.questSlots,
    required this.incomeBonus,
  });
  
  final int adventurerCapacity;
  final int questSlots;
  final double incomeBonus; // 收入加成百分比
  
  @override
  List<Object> get props => [adventurerCapacity, questSlots, incomeBonus];
}

/// 公會統計資料
class GuildStatistics extends Equatable {
  const GuildStatistics({
    required this.totalQuestsCompleted,
    required this.totalExperienceGained,
    required this.totalGoldEarned,
    required this.totalPlayTime,
  });
  
  final int totalQuestsCompleted;
  final int totalExperienceGained;
  final int totalGoldEarned;
  final Duration totalPlayTime;
  
  @override
  List<Object> get props => [
    totalQuestsCompleted,
    totalExperienceGained,
    totalGoldEarned,
    totalPlayTime,
  ];
}

/// 公會實體
class Guild extends Equatable {
  const Guild({
    required this.id,
    required this.name,
    required this.level,
    required this.experience,
    required this.gold,
    required this.reputation,
    required this.adventurerIds,
    required this.statistics,
    this.foundedDate,
  });
  
  final String id;
  final String name;
  final int level;
  final int experience;
  final int gold;
  final int reputation;
  final List<String> adventurerIds;
  final GuildStatistics statistics;
  final DateTime? foundedDate;
  
  /// 計算當前等級的收益
  GuildLevelBenefit get levelBenefits {
    return GuildLevelBenefit(
      adventurerCapacity: 10 + (level * 2),
      questSlots: 3 + (level ~/ 5),
      incomeBonus: level * 0.05, // 每級增加5%收入
    );
  }
  
  /// 計算升級所需經驗值
  int get experienceToNextLevel {
    return (1000 * level * 1.5).round();
  }
  
  /// 檢查是否可以升級
  bool get canLevelUp {
    return experience >= experienceToNextLevel;
  }
  
  /// 檢查是否可以招募新冒險者
  bool get canRecruitAdventurer {
    return adventurerIds.length < levelBenefits.adventurerCapacity;
  }
  
  /// 檢查是否有足夠金錢
  bool hasEnoughGold(int amount) {
    return gold >= amount;
  }
  
  /// 升級公會
  Guild levelUp() {
    if (!canLevelUp) return this;
    
    return copyWith(
      level: level + 1,
      experience: experience - experienceToNextLevel,
    );
  }
  
  /// 增加經驗值
  Guild gainExperience(int amount) {
    return copyWith(
      experience: experience + amount,
    );
  }
  
  /// 增加金錢
  Guild gainGold(int amount) {
    return copyWith(
      gold: gold + amount,
    );
  }
  
  /// 消費金錢
  Guild spendGold(int amount) {
    return copyWith(
      gold: (gold - amount).clamp(0, double.infinity).toInt(),
    );
  }
  
  /// 招募冒險者
  Guild recruitAdventurer(String adventurerId) {
    if (!canRecruitAdventurer) return this;
    
    return copyWith(
      adventurerIds: [...adventurerIds, adventurerId],
    );
  }
  
  /// 解僱冒險者
  Guild dismissAdventurer(String adventurerId) {
    return copyWith(
      adventurerIds: adventurerIds.where((id) => id != adventurerId).toList(),
    );
  }
  
  /// 更新統計資料
  Guild updateStatistics({
    int? additionalQuests,
    int? additionalExperience,
    int? additionalGold,
    Duration? additionalPlayTime,
  }) {
    return copyWith(
      statistics: GuildStatistics(
        totalQuestsCompleted: statistics.totalQuestsCompleted + (additionalQuests ?? 0),
        totalExperienceGained: statistics.totalExperienceGained + (additionalExperience ?? 0),
        totalGoldEarned: statistics.totalGoldEarned + (additionalGold ?? 0),
        totalPlayTime: statistics.totalPlayTime + (additionalPlayTime ?? Duration.zero),
      ),
    );
  }
  
  Guild copyWith({
    String? id,
    String? name,
    int? level,
    int? experience,
    int? gold,
    int? reputation,
    List<String>? adventurerIds,
    GuildStatistics? statistics,
    DateTime? foundedDate,
  }) {
    return Guild(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      experience: experience ?? this.experience,
      gold: gold ?? this.gold,
      reputation: reputation ?? this.reputation,
      adventurerIds: adventurerIds ?? this.adventurerIds,
      statistics: statistics ?? this.statistics,
      foundedDate: foundedDate ?? this.foundedDate,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    name,
    level,
    experience,
    gold,
    reputation,
    adventurerIds,
    statistics,
    foundedDate,
  ];
}
