/// 基礎錯誤類別
abstract class Failure {
  const Failure(this.message);
  
  final String message;
  
  @override
  String toString() => message;
}

/// 伺服器錯誤
class ServerFailure extends Failure {
  const ServerFailure(String message) : super(message);
}

/// 快取錯誤
class CacheFailure extends Failure {
  const CacheFailure(String message) : super(message);
}

/// 網路錯誤
class NetworkFailure extends Failure {
  const NetworkFailure(String message) : super(message);
}

/// 遊戲邏輯錯誤
class GameLogicFailure extends Failure {
  const GameLogicFailure(String message) : super(message);
}

/// 驗證錯誤
class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);
}

/// 資源不足錯誤
class InsufficientResourcesFailure extends GameLogicFailure {
  const InsufficientResourcesFailure(String resource) 
      : super('資源不足: $resource');
}

/// 等級不足錯誤
class InsufficientLevelFailure extends GameLogicFailure {
  const InsufficientLevelFailure(int required, int current)
      : super('等級不足，需要等級 $required，目前等級 $current');
}

/// 容量已滿錯誤
class CapacityFullFailure extends GameLogicFailure {
  const CapacityFullFailure(String container)
      : super('$container 已滿');
}
