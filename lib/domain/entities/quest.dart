import 'package:equatable/equatable.dart';
import '../../core/constants/game_constants.dart';
import '../value_objects/stats.dart';

/// 任務類型
enum QuestType {
  combat('戰鬥'),
  exploration('探索'),
  collection('收集'),
  escort('護送'),
  investigation('調查');
  
  const QuestType(this.displayName);
  
  final String displayName;
}

/// 任務狀態
enum QuestStatus {
  available('可接取'),
  inProgress('進行中'),
  completed('已完成'),
  failed('失敗');
  
  const QuestStatus(this.displayName);
  
  final String displayName;
}

/// 任務獎勵
class QuestReward extends Equatable {
  const QuestReward({
    required this.experience,
    required this.gold,
    this.items = const [],
  });
  
  final int experience;
  final int gold;
  final List<String> items; // Item IDs
  
  @override
  List<Object> get props => [experience, gold, items];
}

/// 任務實體
class Quest extends Equatable {
  const Quest({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.difficulty,
    required this.requiredStats,
    required this.reward,
    required this.estimatedDuration,
    required this.status,
    this.assignedAdventurerId,
    this.startTime,
    this.endTime,
  });
  
  final String id;
  final String title;
  final String description;
  final QuestType type;
  final Difficulty difficulty;
  final Stats requiredStats;
  final QuestReward reward;
  final Duration estimatedDuration;
  final QuestStatus status;
  final String? assignedAdventurerId;
  final DateTime? startTime;
  final DateTime? endTime;
  
  /// 檢查任務是否已完成
  bool get isCompleted {
    if (endTime == null) return false;
    return DateTime.now().isAfter(endTime!);
  }
  
  /// 檢查任務是否進行中
  bool get isInProgress {
    return status == QuestStatus.inProgress && !isCompleted;
  }
  
  /// 檢查冒險者是否符合需求
  bool canAssignTo(Stats adventurerStats) {
    return adventurerStats.meetsRequirement(requiredStats);
  }
  
  /// 開始任務
  Quest start(String adventurerId) {
    final now = DateTime.now();
    return copyWith(
      status: QuestStatus.inProgress,
      assignedAdventurerId: adventurerId,
      startTime: now,
      endTime: now.add(estimatedDuration),
    );
  }
  
  /// 完成任務
  Quest complete() {
    return copyWith(
      status: QuestStatus.completed,
    );
  }
  
  /// 取消任務
  Quest cancel() {
    return copyWith(
      status: QuestStatus.available,
      assignedAdventurerId: null,
      startTime: null,
      endTime: null,
    );
  }
  
  Quest copyWith({
    String? id,
    String? title,
    String? description,
    QuestType? type,
    Difficulty? difficulty,
    Stats? requiredStats,
    QuestReward? reward,
    Duration? estimatedDuration,
    QuestStatus? status,
    String? assignedAdventurerId,
    DateTime? startTime,
    DateTime? endTime,
  }) {
    return Quest(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      requiredStats: requiredStats ?? this.requiredStats,
      reward: reward ?? this.reward,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      status: status ?? this.status,
      assignedAdventurerId: assignedAdventurerId ?? this.assignedAdventurerId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    title,
    description,
    type,
    difficulty,
    requiredStats,
    reward,
    estimatedDuration,
    status,
    assignedAdventurerId,
    startTime,
    endTime,
  ];
}
