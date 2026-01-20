import 'package:get_it/get_it.dart';

/// 全域服務定位器實例
final sl = GetIt.instance;

/// 初始化依賴注入
Future<void> init() async {
  // 目前為空實作，待Infrastructure層完成後再添加註冊
  // 這避免了在開發階段的依賴問題
}

/// 重置所有註冊的服務（用於測試）
void resetDI() {
  sl.reset();
}
