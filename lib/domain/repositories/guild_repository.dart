import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/guild.dart';

/// 公會資料存儲庫介面
abstract class GuildRepository {
  /// 獲取公會資料
  Future<Either<Failure, Guild>> getGuild();
  
  /// 創建新公會
  Future<Either<Failure, Guild>> createGuild(Guild guild);
  
  /// 更新公會資料
  Future<Either<Failure, Guild>> updateGuild(Guild guild);
  
  /// 增加公會經驗值
  Future<Either<Failure, Guild>> addExperience(int amount);
  
  /// 增加公會金錢
  Future<Either<Failure, Guild>> addGold(int amount);
  
  /// 消費公會金錢
  Future<Either<Failure, Guild>> spendGold(int amount);
  
  /// 招募冒險者到公會
  Future<Either<Failure, Guild>> recruitAdventurer(String adventurerId);
  
  /// 從公會解僱冒險者
  Future<Either<Failure, Guild>> dismissAdventurer(String adventurerId);
  
  /// 更新公會統計資料
  Future<Either<Failure, Guild>> updateStatistics({
    int? questsCompleted,
    int? experienceGained,
    int? goldEarned,
    Duration? playTime,
  });
  
  /// 檢查公會是否存在
  Future<Either<Failure, bool>> guildExists();
  
  /// 重置公會資料
  Future<Either<Failure, void>> resetGuild();
}
