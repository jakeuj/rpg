import 'package:dartz/dartz.dart';
import '../errors/failures.dart';

/// 抽象用例基底類別
/// T: 回傳類型, Params: 參數類型
abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

/// 無參數用例
abstract class NoParamsUseCase<T> {
  Future<Either<Failure, T>> call();
}

/// 用例參數基底類別
abstract class UseCaseParams {
  const UseCaseParams();
}

/// 空參數
class NoParams extends UseCaseParams {
  const NoParams();
}

/// 分頁參數
class PaginationParams extends UseCaseParams {
  const PaginationParams({
    this.page = 1,
    this.limit = 20,
  });
  
  final int page;
  final int limit;
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaginationParams &&
        other.page == page &&
        other.limit == limit;
  }
  
  @override
  int get hashCode => page.hashCode ^ limit.hashCode;
}
