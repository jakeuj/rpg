import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/constants/game_constants.dart';
import '../entities/quest.dart';

/// 任務資料存儲庫介面
abstract class QuestRepository {
  /// 獲取所有可用任務
  Future<Either<Failure, List<Quest>>> getAvailableQuests();
  
  /// 根據ID獲取任務
  Future<Either<Failure, Quest>> getQuestById(String id);
  
  /// 根據狀態獲取任務列表
  Future<Either<Failure, List<Quest>>> getQuestsByStatus(QuestStatus status);
  
  /// 獲取進行中的任務
  Future<Either<Failure, List<Quest>>> getActiveQuests();
  
  /// 根據難度篩選任務
  Future<Either<Failure, List<Quest>>> getQuestsByDifficulty(Difficulty difficulty);
  
  /// 根據類型篩選任務
  Future<Either<Failure, List<Quest>>> getQuestsByType(QuestType type);
  
  /// 創建新任務
  Future<Either<Failure, Quest>> createQuest(Quest quest);
  
  /// 更新任務狀態
  Future<Either<Failure, Quest>> updateQuest(Quest quest);
  
  /// 刪除任務
  Future<Either<Failure, void>> deleteQuest(String id);
  
  /// 獲取冒險者分配的任務
  Future<Either<Failure, Quest?>> getQuestByAdventurer(String adventurerId);
  
  /// 批量更新任務
  Future<Either<Failure, List<Quest>>> updateQuests(List<Quest> quests);
  
  /// 生成新的隨機任務
  Future<Either<Failure, List<Quest>>> generateRandomQuests(int count);
}
