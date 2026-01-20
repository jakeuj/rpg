# 🤝 貢獻指南

感謝您對「冒險者公會物語2」專案的興趣！我們歡迎所有形式的貢獻，無論是錯誤回報、功能建議、程式碼貢獻或文檔改善。

## 📋 目錄

- [行為準則](#行為準則)
- [如何貢獻](#如何貢獻)
- [開發環境設置](#開發環境設置)
- [提交指南](#提交指南)
- [程式碼規範](#程式碼規範)
- [測試指南](#測試指南)
- [文檔貢獻](#文檔貢獻)

## 🌟 行為準則

本專案遵循 [Contributor Covenant](https://www.contributor-covenant.org/) 行為準則。參與本專案即表示您同意遵守其條款。

### 我們的承諾
- 創造開放且友善的環境
- 尊重不同觀點和經驗
- 接受建設性批評
- 專注於對社群最有利的事情

## 🚀 如何貢獻

### 🐛 回報錯誤

如果您發現錯誤，請：

1. 檢查 [Issues](../../issues) 確認問題尚未回報
2. 使用錯誤回報模板創建新的 Issue
3. 提供詳細的重現步驟
4. 包含相關的環境資訊

### ✨ 建議功能

我們歡迎功能建議！請：

1. 檢查現有的 Issues 和 Pull Requests
2. 使用功能請求模板創建 Issue
3. 清楚描述功能的用途和益處
4. 考慮提供設計草圖或原型

### 💻 程式碼貢獻

1. **Fork 專案**
   ```bash
   git clone https://github.com/yourusername/rpg.git
   cd rpg
   ```

2. **創建功能分支**
   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **進行開發**
   - 遵循程式碼規範
   - 撰寫測試
   - 更新文檔

4. **提交變更**
   ```bash
   git commit -m "feat: add amazing feature"
   ```

5. **推送分支**
   ```bash
   git push origin feature/amazing-feature
   ```

6. **創建 Pull Request**

## 🛠️ 開發環境設置

### 系統需求
- Flutter SDK 3.10+
- Dart SDK 3.0+
- Git
- IDE (推薦 VS Code 或 Android Studio)

### 安裝步驟

1. **克隆專案**
   ```bash
   git clone https://github.com/yourusername/rpg.git
   cd rpg
   ```

2. **安裝依賴**
   ```bash
   flutter pub get
   ```

3. **運行測試**
   ```bash
   flutter test
   ```

4. **啟動應用**
   ```bash
   flutter run
   ```

### 開發工具設置

#### VS Code 擴充套件
- Flutter
- Dart
- GitLens
- Bracket Pair Colorizer

#### Android Studio 插件
- Flutter
- Dart

## 📝 提交指南

我們使用 [Conventional Commits](https://www.conventionalcommits.org/) 規範：

### 提交訊息格式
```
<類型>[範圍]: <描述>

[可選的正文]

[可選的頁腳]
```

### 提交類型
- `feat`: 新功能
- `fix`: 錯誤修正
- `docs`: 文檔變更
- `style`: 格式變更（不影響程式邏輯）
- `refactor`: 重構（不是新功能也不是修正）
- `perf`: 效能改善
- `test`: 測試相關
- `chore`: 其他變更

### 範例
```bash
feat(adventurer): add job class selection
fix(quest): resolve completion calculation bug
docs(readme): update installation instructions
```

## 🎯 程式碼規範

### Dart 程式碼風格
遵循 [Flutter Style Guide](https://github.com/flutter/flutter/wiki/Style-guide-for-Flutter-repo)

### 重要原則
1. **DDD架構**: 遵循領域驅動設計原則
2. **SOLID原則**: 單一職責、開放封閉、依賴倒置
3. **Clean Code**: 清晰的命名、簡短的函數、適當的註解

### 命名規範
- 類別: `PascalCase` (如 `AdventurerEntity`)
- 函數/變數: `camelCase` (如 `calculateStats`)
- 常數: `UPPER_SNAKE_CASE` (如 `MAX_LEVEL`)
- 檔案: `snake_case.dart` (如 `adventurer_entity.dart`)

### 程式碼檢查
```bash
# 程式碼分析
flutter analyze

# 格式化
dart format .

# 檢查測試覆蓋率
flutter test --coverage
```

## 🧪 測試指南

### 測試類型
1. **單元測試**: 測試個別函數和類別
2. **Widget測試**: 測試UI元件
3. **整合測試**: 測試完整流程

### 測試結構
```dart
group('AdventurerEntity', () {
  test('should calculate stats correctly', () {
    // Arrange
    final adventurer = AdventurerEntity(/* ... */);
    
    // Act
    final stats = adventurer.calculateTotalStats();
    
    // Assert
    expect(stats.attack, equals(25));
  });
});
```

### 測試覆蓋率目標
- 整體覆蓋率 > 80%
- 核心業務邏輯 > 95%
- UI元件 > 70%

## 📚 文檔貢獻

### 文檔類型
- API文檔：使用 `dartdoc` 註解
- 使用手冊：Markdown格式
- 技術文檔：詳細的架構說明

### 撰寫指南
1. 使用清晰簡潔的語言
2. 提供程式碼範例
3. 包含截圖（如適用）
4. 保持最新狀態

## 🏷️ Pull Request 檢查清單

提交 PR 前請確認：

- [ ] 程式碼遵循專案規範
- [ ] 所有測試通過
- [ ] 測試覆蓋率符合要求
- [ ] 文檔已更新
- [ ] 提交訊息符合規範
- [ ] 沒有合併衝突

## 🎉 認可貢獻者

我們會在 README.md 中列出所有貢獻者。首次貢獻者會收到特別感謝！

### 貢獻者類型
- 🐛 錯誤回報
- 💻 程式碼貢獻
- 📖 文檔
- 🎨 設計
- 💡 想法和規劃
- 🔍 測試

## ❓ 需要幫助？

如果您有任何問題：

1. 查看現有的 [Issues](../../issues)
2. 查閱 [Wiki](../../wiki)
3. 在 [Discussions](../../discussions) 提問
4. 聯絡維護者

---

再次感謝您的貢獻！讓我們一起打造最棒的冒險者公會遊戲！ 🎮✨
