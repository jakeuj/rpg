import 'package:equatable/equatable.dart';
import '../../core/constants/game_constants.dart';
import '../value_objects/stats.dart';

/// 裝備類型
enum EquipmentType {
  weapon('武器'),
  armor('護甲'),
  accessory('飾品'),
  consumable('消耗品');
  
  const EquipmentType(this.displayName);
  
  final String displayName;
}

/// 裝備實體
class Equipment extends Equatable {
  const Equipment({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.rarity,
    required this.statBonus,
    required this.enhanceLevel,
    required this.maxEnhanceLevel,
    this.isEquipped = false,
    this.equippedBy,
  });
  
  final String id;
  final String name;
  final String description;
  final EquipmentType type;
  final Rarity rarity;
  final Stats statBonus;
  final int enhanceLevel;
  final int maxEnhanceLevel;
  final bool isEquipped;
  final String? equippedBy; // Adventurer ID
  
  /// 計算當前強化後的能力值加成
  Stats get enhancedStats {
    final multiplier = 1.0 + (enhanceLevel * 0.1);
    return statBonus * multiplier;
  }
  
  /// 檢查是否可以強化
  bool get canEnhance {
    return enhanceLevel < maxEnhanceLevel;
  }
  
  /// 計算強化成功率
  double get enhanceSuccessRate {
    const baseRate = 0.8;
    const decayRate = 0.05;
    return (baseRate - (enhanceLevel * decayRate)).clamp(0.1, 1.0);
  }
  
  /// 計算強化費用
  int get enhanceCost {
    return (100 * (enhanceLevel + 1) * rarity.level).round();
  }
  
  /// 強化裝備
  Equipment enhance() {
    if (!canEnhance) return this;
    
    return copyWith(
      enhanceLevel: enhanceLevel + 1,
    );
  }
  
  /// 裝備給冒險者
  Equipment equipTo(String adventurerId) {
    return copyWith(
      isEquipped: true,
      equippedBy: adventurerId,
    );
  }
  
  /// 卸下裝備
  Equipment unequip() {
    return copyWith(
      isEquipped: false,
      equippedBy: null,
    );
  }
  
  Equipment copyWith({
    String? id,
    String? name,
    String? description,
    EquipmentType? type,
    Rarity? rarity,
    Stats? statBonus,
    int? enhanceLevel,
    int? maxEnhanceLevel,
    bool? isEquipped,
    String? equippedBy,
  }) {
    return Equipment(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      rarity: rarity ?? this.rarity,
      statBonus: statBonus ?? this.statBonus,
      enhanceLevel: enhanceLevel ?? this.enhanceLevel,
      maxEnhanceLevel: maxEnhanceLevel ?? this.maxEnhanceLevel,
      isEquipped: isEquipped ?? this.isEquipped,
      equippedBy: equippedBy ?? this.equippedBy,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    name,
    description,
    type,
    rarity,
    statBonus,
    enhanceLevel,
    maxEnhanceLevel,
    isEquipped,
    equippedBy,
  ];
}
