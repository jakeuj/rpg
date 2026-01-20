import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/usecases/usecase.dart';
import '../../domain/entities/equipment.dart';
import '../../domain/repositories/equipment_repository.dart';

/// 強化裝備用例參數
class EnhanceEquipmentParams extends UseCaseParams {
  const EnhanceEquipmentParams({
    required this.equipmentId,
  });
  
  final String equipmentId;
  
  @override
  List<Object> get props => [equipmentId];
}

/// 強化裝備用例
class EnhanceEquipmentUseCase implements UseCase<Equipment, EnhanceEquipmentParams> {
  const EnhanceEquipmentUseCase({
    required this.equipmentRepository,
  });
  
  final EquipmentRepository equipmentRepository;
  
  @override
  Future<Either<Failure, Equipment>> call(EnhanceEquipmentParams params) async {
    try {
      // 獲取裝備資料
      final equipmentResult = await equipmentRepository.getEquipmentById(params.equipmentId);
      if (equipmentResult.isLeft()) {
        return Left(equipmentResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final equipment = equipmentResult.fold((l) => throw Exception(), (r) => r);
      
      // 檢查是否可以強化
      if (!equipment.canEnhance) {
        return const Left(GameLogicFailure('裝備已達到最大強化等級'));
      }
      
      // TODO: 檢查是否有足夠材料/金錢
      // 這裡需要與公會系統整合
      
      // 計算強化成功率
      final successRate = equipment.enhanceSuccessRate;
      
      // 模擬強化結果（實際應該用隨機數）
      final isSuccess = DateTime.now().millisecond % 100 < (successRate * 100);
      
      if (isSuccess) {
        // 強化成功
        final enhancedEquipment = equipment.enhance();
        await equipmentRepository.updateEquipment(enhancedEquipment);
        return Right(enhancedEquipment);
      } else {
        // 強化失敗，返回原裝備
        return const Left(GameLogicFailure('強化失敗'));
      }
    } catch (e) {
      return Left(GameLogicFailure('強化裝備失敗: $e'));
    }
  }
}

/// 裝備物品用例參數
class EquipItemParams extends UseCaseParams {
  const EquipItemParams({
    required this.equipmentId,
    required this.adventurerId,
  });
  
  final String equipmentId;
  final String adventurerId;
  
  @override
  List<Object> get props => [equipmentId, adventurerId];
}

/// 裝備物品用例
class EquipItemUseCase implements UseCase<Equipment, EquipItemParams> {
  const EquipItemUseCase({
    required this.equipmentRepository,
  });
  
  final EquipmentRepository equipmentRepository;
  
  @override
  Future<Either<Failure, Equipment>> call(EquipItemParams params) async {
    try {
      // 獲取裝備資料
      final equipmentResult = await equipmentRepository.getEquipmentById(params.equipmentId);
      if (equipmentResult.isLeft()) {
        return Left(equipmentResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final equipment = equipmentResult.fold((l) => throw Exception(), (r) => r);
      
      // 檢查裝備是否已被裝備
      if (equipment.isEquipped) {
        return const Left(GameLogicFailure('裝備已被其他冒險者使用'));
      }
      
      // 檢查同類型裝備（需要卸下舊裝備）
      final equippedByAdventurerResult = await equipmentRepository.getEquippedByAdventurer(params.adventurerId);
      if (equippedByAdventurerResult.isLeft()) {
        return Left(equippedByAdventurerResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final currentEquipment = equippedByAdventurerResult.fold((l) => throw Exception(), (r) => r);
      
      // 卸下同類型的舊裝備
      for (final item in currentEquipment) {
        if (item.type == equipment.type) {
          await equipmentRepository.unequipFromAdventurer(item.id);
        }
      }
      
      // 裝備新物品
      final updatedEquipment = equipment.equipTo(params.adventurerId);
      await equipmentRepository.updateEquipment(updatedEquipment);
      
      return Right(updatedEquipment);
    } catch (e) {
      return Left(GameLogicFailure('裝備物品失敗: $e'));
    }
  }
}

/// 卸下裝備用例參數
class UnequipItemParams extends UseCaseParams {
  const UnequipItemParams({
    required this.equipmentId,
  });
  
  final String equipmentId;
  
  @override
  List<Object> get props => [equipmentId];
}

/// 卸下裝備用例
class UnequipItemUseCase implements UseCase<Equipment, UnequipItemParams> {
  const UnequipItemUseCase({
    required this.equipmentRepository,
  });
  
  final EquipmentRepository equipmentRepository;
  
  @override
  Future<Either<Failure, Equipment>> call(UnequipItemParams params) async {
    try {
      // 獲取裝備資料
      final equipmentResult = await equipmentRepository.getEquipmentById(params.equipmentId);
      if (equipmentResult.isLeft()) {
        return Left(equipmentResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final equipment = equipmentResult.fold((l) => throw Exception(), (r) => r);
      
      // 檢查裝備是否已被裝備
      if (!equipment.isEquipped) {
        return const Left(GameLogicFailure('裝備尚未被裝備'));
      }
      
      // 卸下裝備
      final updatedEquipment = equipment.unequip();
      await equipmentRepository.updateEquipment(updatedEquipment);
      
      return Right(updatedEquipment);
    } catch (e) {
      return Left(GameLogicFailure('卸下裝備失敗: $e'));
    }
  }
}
