import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../core/usecases/usecase.dart';
import '../../domain/entities/adventurer.dart';
import '../../domain/entities/quest.dart';
import '../../domain/repositories/adventurer_repository.dart';
import '../../domain/repositories/quest_repository.dart';

/// 分派任務用例參數
class AssignQuestParams extends UseCaseParams {
  const AssignQuestParams({
    required this.questId,
    required this.adventurerId,
  });
  
  final String questId;
  final String adventurerId;
  
  @override
  List<Object> get props => [questId, adventurerId];
}

/// 分派任務用例
class AssignQuestUseCase implements UseCase<Quest, AssignQuestParams> {
  const AssignQuestUseCase({
    required this.questRepository,
    required this.adventurerRepository,
  });
  
  final QuestRepository questRepository;
  final AdventurerRepository adventurerRepository;
  
  @override
  Future<Either<Failure, Quest>> call(AssignQuestParams params) async {
    try {
      // 獲取任務資料
      final questResult = await questRepository.getQuestById(params.questId);
      if (questResult.isLeft()) {
        return Left(questResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final quest = questResult.fold((l) => throw Exception(), (r) => r);
      
      // 檢查任務是否可分派
      if (quest.status != QuestStatus.available) {
        return const Left(GameLogicFailure('任務不可分派'));
      }
      
      // 獲取冒險者資料
      final adventurerResult = await adventurerRepository.getAdventurerById(params.adventurerId);
      if (adventurerResult.isLeft()) {
        return Left(adventurerResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final adventurer = adventurerResult.fold((l) => throw Exception(), (r) => r);
      
      // 檢查冒險者是否可執行任務
      if (!adventurer.canTakeQuest) {
        return const Left(GameLogicFailure('冒險者無法接取任務'));
      }
      
      // 檢查冒險者能力是否符合需求
      if (!quest.canAssignTo(adventurer.totalStats)) {
        return const Left(GameLogicFailure('冒險者能力不足，無法執行此任務'));
      }
      
      // 開始任務
      final updatedQuest = quest.start(params.adventurerId);
      final updatedAdventurer = adventurer.startQuest(updatedQuest.endTime!);
      
      // 保存更新
      await questRepository.updateQuest(updatedQuest);
      await adventurerRepository.updateAdventurer(updatedAdventurer);
      
      return Right(updatedQuest);
    } catch (e) {
      return Left(GameLogicFailure('分派任務失敗: $e'));
    }
  }
}

/// 完成任務用例參數
class CompleteQuestParams extends UseCaseParams {
  const CompleteQuestParams({
    required this.questId,
  });
  
  final String questId;
  
  @override
  List<Object> get props => [questId];
}

/// 完成任務用例
class CompleteQuestUseCase implements UseCase<Quest, CompleteQuestParams> {
  const CompleteQuestUseCase({
    required this.questRepository,
    required this.adventurerRepository,
  });
  
  final QuestRepository questRepository;
  final AdventurerRepository adventurerRepository;
  
  @override
  Future<Either<Failure, Quest>> call(CompleteQuestParams params) async {
    try {
      // 獲取任務資料
      final questResult = await questRepository.getQuestById(params.questId);
      if (questResult.isLeft()) {
        return Left(questResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final quest = questResult.fold((l) => throw Exception(), (r) => r);
      
      // 檢查任務是否已完成
      if (!quest.isCompleted) {
        return const Left(GameLogicFailure('任務尚未完成'));
      }
      
      // 獲取執行任務的冒險者
      if (quest.assignedAdventurerId == null) {
        return const Left(GameLogicFailure('任務沒有分派給任何冒險者'));
      }
      
      final adventurerResult = await adventurerRepository.getAdventurerById(
        quest.assignedAdventurerId!,
      );
      if (adventurerResult.isLeft()) {
        return Left(adventurerResult.fold((l) => l, (r) => throw Exception()));
      }
      
      final adventurer = adventurerResult.fold((l) => throw Exception(), (r) => r);
      
      // 完成任務
      final updatedQuest = quest.complete();
      final updatedAdventurer = adventurer.completeQuest(quest.reward.experience);
      
      // 保存更新
      await questRepository.updateQuest(updatedQuest);
      await adventurerRepository.updateAdventurer(updatedAdventurer);
      
      return Right(updatedQuest);
    } catch (e) {
      return Left(GameLogicFailure('完成任務失敗: $e'));
    }
  }
}
