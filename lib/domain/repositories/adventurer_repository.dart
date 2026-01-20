import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/adventurer.dart';

/// 冒險者資料存儲庫介面
abstract class AdventurerRepository {
  /// 獲取所有冒險者
  Future<Either<Failure, List<Adventurer>>> getAllAdventurers();
  
  /// 根據ID獲取冒險者
  Future<Either<Failure, Adventurer>> getAdventurerById(String id);
  
  /// 根據公會獲取冒險者列表
  Future<Either<Failure, List<Adventurer>>> getAdventurersByGuild(String guildId);
  
  /// 創建新冒險者
  Future<Either<Failure, Adventurer>> createAdventurer(Adventurer adventurer);
  
  /// 更新冒險者資料
  Future<Either<Failure, Adventurer>> updateAdventurer(Adventurer adventurer);
  
  /// 刪除冒險者
  Future<Either<Failure, void>> deleteAdventurer(String id);
  
  /// 根據狀態篩選冒險者
  Future<Either<Failure, List<Adventurer>>> getAdventurersByStatus(
    List<String> adventurerIds,
    AdventurerStatus status,
  );
  
  /// 獲取可執行任務的冒險者
  Future<Either<Failure, List<Adventurer>>> getAvailableAdventurers(
    List<String> adventurerIds,
  );
  
  /// 批量更新冒險者
  Future<Either<Failure, List<Adventurer>>> updateAdventurers(
    List<Adventurer> adventurers,
  );
}
