import 'package:equatable/equatable.dart';
import '../value_objects/stats.dart';

/// 冒險者狀態
enum AdventurerStatus {
  idle('閒置'),
  onQuest('執行任務'),
  training('訓練中'),
  resting('休息中');
  
  const AdventurerStatus(this.displayName);
  
  final String displayName;
}

/// 職業類別
enum JobClass {
  warrior('戰士', Stats(hp: 150, attack: 25, defense: 20)),
  mage('法師', Stats(hp: 80, attack: 35, defense: 10)),
  archer('弓箭手', Stats(hp: 100, attack: 30, defense: 15)),
  rogue('盜賊', Stats(hp: 90, attack: 28, defense: 12)),
  priest('牧師', Stats(hp: 110, attack: 15, defense: 25)),
  paladin('聖騎士', Stats(hp: 140, attack: 20, defense: 30));
  
  const JobClass(this.displayName, this.baseStats);
  
  final String displayName;
  final Stats baseStats;
}

/// 冒險者實體
class Adventurer extends Equatable {
  const Adventurer({
    required this.id,
    required this.name,
    required this.jobClass,
    required this.level,
    required this.experience,
    required this.baseStats,
    required this.status,
    this.equippedItems = const [],
    this.questEndTime,
  });
  
  final String id;
  final String name;
  final JobClass jobClass;
  final int level;
  final int experience;
  final Stats baseStats;
  final AdventurerStatus status;
  final List<String> equippedItems; // Equipment IDs
  final DateTime? questEndTime;
  
  /// 計算總能力值（基礎 + 裝備加成）
  Stats get totalStats {
    // TODO: 實際實作需要加上裝備加成
    return baseStats;
  }
  
  /// 計算戰鬥力評分
  int get powerScore {
    final stats = totalStats;
    return (stats.hp * 0.5 + stats.attack * 2 + stats.defense * 1.5).round();
  }
  
  /// 檢查是否可以執行任務
  bool get canTakeQuest {
    return status == AdventurerStatus.idle;
  }
  
  /// 檢查任務是否完成
  bool get isQuestCompleted {
    if (questEndTime == null) return false;
    return DateTime.now().isAfter(questEndTime!);
  }
  
  /// 升級冒險者
  Adventurer levelUp() {
    return copyWith(
      level: level + 1,
      baseStats: Stats(
        hp: baseStats.hp + 5,
        attack: baseStats.attack + 2,
        defense: baseStats.defense + 2,
      ),
    );
  }
  
  /// 開始執行任務
  Adventurer startQuest(DateTime endTime) {
    return copyWith(
      status: AdventurerStatus.onQuest,
      questEndTime: endTime,
    );
  }
  
  /// 完成任務
  Adventurer completeQuest(int experienceGained) {
    return copyWith(
      status: AdventurerStatus.idle,
      experience: experience + experienceGained,
      questEndTime: null,
    );
  }
  
  Adventurer copyWith({
    String? id,
    String? name,
    JobClass? jobClass,
    int? level,
    int? experience,
    Stats? baseStats,
    AdventurerStatus? status,
    List<String>? equippedItems,
    DateTime? questEndTime,
  }) {
    return Adventurer(
      id: id ?? this.id,
      name: name ?? this.name,
      jobClass: jobClass ?? this.jobClass,
      level: level ?? this.level,
      experience: experience ?? this.experience,
      baseStats: baseStats ?? this.baseStats,
      status: status ?? this.status,
      equippedItems: equippedItems ?? this.equippedItems,
      questEndTime: questEndTime ?? this.questEndTime,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    name,
    jobClass,
    level,
    experience,
    baseStats,
    status,
    equippedItems,
    questEndTime,
  ];
}
