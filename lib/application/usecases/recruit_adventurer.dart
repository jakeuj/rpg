import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/usecases/usecase.dart';
import '../../domain/entities/adventurer.dart';
import '../../domain/entities/guild.dart';
import '../../domain/repositories/adventurer_repository.dart';
import '../../domain/repositories/guild_repository.dart';

/// 招募冒險者用例參數
class RecruitAdventurerParams extends UseCaseParams {
  const RecruitAdventurerParams({
    required this.adventurerName,
    required this.jobClass,
  });
  
  final String adventurerName;
  final JobClass jobClass;
  
  @override
  List<Object> get props => [adventurerName, jobClass];
}

/// 招募冒險者用例
class RecruitAdventurerUseCase implements UseCase<Adventurer, RecruitAdventurerParams> {
  const RecruitAdventurerUseCase({
    required this.adventurerRepository,
    required this.guildRepository,
  });
  
  final AdventurerRepository adventurerRepository;
  final GuildRepository guildRepository;
  
  @override
  Future<Either<Failure, Adventurer>> call(RecruitAdventurerParams params) async {
    try {
      // 檢查公會是否存在
      final guildResult = await guildRepository.getGuild();
      if (guildResult.isLeft()) {
        return Left(guildResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final guild = guildResult.fold((l) => throw Exception(), (r) => r);
      
      // 檢查公會是否可以招募新冒險者
      if (!guild.canRecruitAdventurer) {
        return const Left(CapacityFullFailure('公會冒險者容量'));
      }
      
      // 檢查是否有足夠金錢（招募費用）
      const recruitmentCost = 1000;
      if (!guild.hasEnoughGold(recruitmentCost)) {
        return const Left(InsufficientResourcesFailure('金錢不足，無法招募冒險者'));
      }
      
      // 創建新冒險者
      final newAdventurer = Adventurer(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: params.adventurerName,
        jobClass: params.jobClass,
        level: 1,
        experience: 0,
        baseStats: params.jobClass.baseStats,
        status: AdventurerStatus.idle,
        equippedItems: const [],
      );
      
      // 保存冒險者
      final adventurerResult = await adventurerRepository.createAdventurer(newAdventurer);
      if (adventurerResult.isLeft()) {
        return Left(adventurerResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final adventurer = adventurerResult.fold((l) => throw Exception(), (r) => r);
      
      // 更新公會資料
      await guildRepository.spendGold(recruitmentCost);
      await guildRepository.recruitAdventurer(adventurer.id);
      
      return Right(adventurer);
    } catch (e) {
      return Left(GameLogicFailure('招募冒險者失敗: $e'));
    }
  }
}
