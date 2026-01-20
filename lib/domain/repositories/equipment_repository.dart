import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/constants/game_constants.dart';
import '../entities/equipment.dart';

/// 裝備資料存儲庫介面
abstract class EquipmentRepository {
  /// 獲取所有裝備
  Future<Either<Failure, List<Equipment>>> getAllEquipment();
  
  /// 根據ID獲取裝備
  Future<Either<Failure, Equipment>> getEquipmentById(String id);
  
  /// 根據類型獲取裝備
  Future<Either<Failure, List<Equipment>>> getEquipmentByType(EquipmentType type);
  
  /// 根據稀有度獲取裝備
  Future<Either<Failure, List<Equipment>>> getEquipmentByRarity(Rarity rarity);
  
  /// 獲取未裝備的裝備
  Future<Either<Failure, List<Equipment>>> getUnequippedEquipment();
  
  /// 根據冒險者獲取已裝備物品
  Future<Either<Failure, List<Equipment>>> getEquippedByAdventurer(String adventurerId);
  
  /// 創建新裝備
  Future<Either<Failure, Equipment>> createEquipment(Equipment equipment);
  
  /// 更新裝備資料
  Future<Either<Failure, Equipment>> updateEquipment(Equipment equipment);
  
  /// 刪除裝備
  Future<Either<Failure, void>> deleteEquipment(String id);
  
  /// 強化裝備
  Future<Either<Failure, Equipment>> enhanceEquipment(String equipmentId);
  
  /// 裝備物品給冒險者
  Future<Either<Failure, Equipment>> equipToAdventurer(
    String equipmentId,
    String adventurerId,
  );
  
  /// 卸下裝備
  Future<Either<Failure, Equipment>> unequipFromAdventurer(String equipmentId);
  
  /// 批量更新裝備
  Future<Either<Failure, List<Equipment>>> updateEquipments(
    List<Equipment> equipments,
  );
  
  /// 生成隨機裝備
  Future<Either<Failure, Equipment>> generateRandomEquipment({
    EquipmentType? type,
    Rarity? rarity,
  });
}
