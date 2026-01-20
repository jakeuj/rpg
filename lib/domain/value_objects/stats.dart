import 'package:equatable/equatable.dart';

/// 能力值物件
class Stats extends Equatable {
  const Stats({
    required this.hp,
    required this.attack,
    required this.defense,
  });
  
  final int hp;
  final int attack;
  final int defense;
  
  /// 加法運算符重載
  Stats operator +(Stats other) {
    return Stats(
      hp: hp + other.hp,
      attack: attack + other.attack,
      defense: defense + other.defense,
    );
  }
  
  /// 減法運算符重載
  Stats operator -(Stats other) {
    return Stats(
      hp: (hp - other.hp).clamp(0, double.infinity).toInt(),
      attack: (attack - other.attack).clamp(0, double.infinity).toInt(),
      defense: (defense - other.defense).clamp(0, double.infinity).toInt(),
    );
  }
  
  /// 乘法運算符重載
  Stats operator *(double multiplier) {
    return Stats(
      hp: (hp * multiplier).round(),
      attack: (attack * multiplier).round(),
      defense: (defense * multiplier).round(),
    );
  }
  
  /// 計算總戰鬥力
  int get totalPower {
    return (hp * 0.5 + attack * 2 + defense * 1.5).round();
  }
  
  /// 檢查是否滿足需求
  bool meetsRequirement(Stats requirement) {
    return hp >= requirement.hp &&
           attack >= requirement.attack &&
           defense >= requirement.defense;
  }
  
  /// 建立空能力值
  static const Stats zero = Stats(hp: 0, attack: 0, defense: 0);
  
  Stats copyWith({
    int? hp,
    int? attack,
    int? defense,
  }) {
    return Stats(
      hp: hp ?? this.hp,
      attack: attack ?? this.attack,
      defense: defense ?? this.defense,
    );
  }
  
  @override
  List<Object> get props => [hp, attack, defense];
  
  @override
  String toString() => 'Stats(hp: $hp, attack: $attack, defense: $defense)';
}
