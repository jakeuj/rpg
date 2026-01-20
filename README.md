# 🏰 冒險者公會物語2 - 繁體中文版

<div align="center">

![冒險者公會物語2](docs/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-01-20%20at%2018.35.40.png)

[![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![DDD](https://img.shields.io/badge/Architecture-DDD-orange?style=for-the-badge)](https://en.wikipedia.org/wiki/Domain-driven_design)

*一款基於領域驅動設計(DDD)架構的公會管理RPG遊戲*

[🎮 開始遊戲](#安裝說明) • [📖 技術文檔](docs/) • [🚀 開發路線圖](docs/ROADMAP.md) • [🏗️ 架構設計](#技術架構)

</div>

## ✨ 遊戲特色

### 🎯 核心玩法
- **🧙‍♂️ 多職業系統** - 6種職業：戰士、法師、弓箭手、盜賊、牧師、聖騎士
- **⚔️ 任務管理** - 5種任務類型：戰鬥、探索、收集、護送、調查
- **🛡️ 裝備系統** - 完整的裝備強化機制，5個稀有度等級
- **🏛️ 公會經營** - 招募冒險者、升級公會、管理資源

### 🌟 技術亮點
- **🏗️ Clean Architecture** - 採用DDD(領域驅動設計)四層架構
- **📱 跨平台支援** - iOS、Android、Web全平台
- **🌏 國際化** - 繁體中文、英文多語言支援
- **🎨 Material Design 3** - 現代化UI設計，中世紀風格主題
- **⚡ 高效能** - 響應式設計，流暢的用戶體驗

## 📱 截圖展示

<div align="center">
  <img src="docs/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-01-20%20at%2018.35.40.png" width="300" alt="主畫面">
</div>

## 🏗️ 技術架構

```
┌─────────────────────────────────────────┐
│              Presentation               │ 
│        (UI & State Management)          │
├─────────────────────────────────────────┤
│              Application                │
│           (Use Cases & DTOs)            │
├─────────────────────────────────────────┤
│               Domain                    │
│      (Entities & Business Rules)       │
├─────────────────────────────────────────┤
│            Infrastructure               │
│        (Data & External APIs)          │
└─────────────────────────────────────────┘
```

### 🎯 DDD核心概念實作
- **實體(Entities)**: Adventurer、Quest、Equipment、Guild
- **值物件(Value Objects)**: Stats、Rarity、Difficulty
- **用例(Use Cases)**: 招募冒險者、任務管理、裝備強化
- **儲存庫(Repositories)**: 資料持久化抽象介面

### 📦 技術棧
- **前端**: Flutter 3.10+ / Dart 3.0+
- **架構**: Clean Architecture + DDD
- **狀態管理**: Provider / Riverpod
- **資料持久化**: SQLite + SharedPreferences
- **依賴注入**: GetIt
- **測試**: Flutter Test + Mockito

## 🚀 安裝說明

### 📋 系統需求
- Flutter SDK 3.10+
- Dart SDK 3.0+
- iOS 12.0+ / Android API 21+ / Web

### ⚡ 快速開始

```bash
# 1. 複製專案
git clone https://github.com/yourusername/rpg.git
cd rpg

# 2. 安裝依賴
flutter pub get

# 3. 運行應用
flutter run
```

### 🔧 開發環境設置

```bash
# 執行測試
flutter test

# 程式碼分析
flutter analyze

# 建置發布版本
flutter build apk --release  # Android
flutter build ios --release  # iOS
flutter build web --release  # Web
```

## 🎮 遊戲系統

### 👥 冒險者系統
```dart
enum JobClass {
  warrior('戰士'),    // 高血量、高防禦
  mage('法師'),       // 高攻擊、低血量
  archer('弓箭手'),   // 平衡型
  rogue('盜賊'),      // 高敏捷
  priest('牧師'),     // 輔助型
  paladin('聖騎士');  // 全能型
}
```

### ⚔️ 任務系統
- **戰鬥任務**: 擊倒怪物，獲得經驗值
- **探索任務**: 探索未知區域，發現寶藏
- **收集任務**: 收集特定物品
- **護送任務**: 保護NPC安全到達目的地
- **調查任務**: 解決神秘事件

### 🏆 成就系統
- 完成特定數量的任務
- 達到特定等級
- 收集稀有裝備
- 公會升級里程碑

## 📈 開發進度

- [x] **Phase 1**: DDD架構建立
- [x] **Phase 2**: 核心實體設計
- [x] **Phase 3**: 基礎UI框架
- [ ] **Phase 4**: 資料持久化 (進行中)
- [ ] **Phase 5**: 遊戲邏輯完善
- [ ] **Phase 6**: UI/UX優化
- [ ] **Phase 7**: 測試與發布

詳細開發路線圖請參考 [ROADMAP.md](docs/ROADMAP.md)

## 🤝 貢獻指南

我們歡迎所有形式的貢獻！

1. Fork 本專案
2. 創建您的功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交您的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 開啟一個 Pull Request

### 🎯 開發規範
- 遵循 [Flutter Style Guide](https://github.com/flutter/flutter/wiki/Style-guide-for-Flutter-repo)
- 確保測試覆蓋率 > 80%
- 使用 `flutter analyze` 確保程式碼品質
- 遵循 Clean Architecture 原則

## 📄 授權條款

本專案採用 MIT 授權條款 - 詳見 [LICENSE](LICENSE) 檔案

## 🙏 致謝

- 感謝原作「冒険者ギルド物語2」提供的靈感
- Flutter 社群的技術支援
- 所有貢獻者和測試者

## 📞 聯絡方式

- 作者: [您的名稱]
- Email: [您的Email]
- 專案連結: [https://github.com/yourusername/rpg](https://github.com/yourusername/rpg)

---

<div align="center">

**⭐ 如果這個專案對您有幫助，請給個星星！⭐**

*用程式碼打造最強冒險者公會！*

</div>
