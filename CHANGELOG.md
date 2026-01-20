# 📝 變更日誌

本文件記錄了專案的所有重要變更。

格式基於 [Keep a Changelog](https://keepachangelog.com/zh-TW/1.0.0/)，
本專案遵循 [語意化版本](https://semver.org/lang/zh-TW/)。

## [Unreleased] - 待發布

### 新增
- 計劃添加的新功能將在此列出

### 變更
- 計劃變更的現有功能將在此列出

### 修正
- 計劃修正的錯誤將在此列出

## [0.1.0] - 2026-01-20

### 🎉 初始發布

#### 新增
- **🏗️ DDD架構實作**
  - 實現完整的領域驅動設計四層架構
  - Core、Domain、Application、Infrastructure分層
  - Clean Architecture原則實作

- **🎮 核心遊戲系統**
  - 冒險者管理系統（6種職業）
  - 任務管理系統（5種任務類型）
  - 裝備管理系統（5個稀有度等級）
  - 公會管理系統（升級和資源管理）

- **📱 基礎UI框架**
  - Material Design 3中世紀風格主題
  - 響應式設計支援
  - 繁體中文本地化

- **🛠️ 開發工具**
  - 完整的依賴注入設置（GetIt）
  - 單元測試框架
  - 程式碼分析和品質檢查
  - GitHub Actions CI/CD流程

- **📖 文檔**
  - 完整的專案說明文檔
  - 技術架構文檔
  - 開發路線圖
  - 貢獻指南

#### 技術規格
- Flutter 3.10+ 支援
- Dart 3.0+ 支援
- iOS、Android、Web跨平台支援
- DDD架構模式
- Provider狀態管理準備
- SQLite資料持久化準備

#### 實作的實體
- `Adventurer` - 冒險者實體
- `Quest` - 任務實體  
- `Equipment` - 裝備實體
- `Guild` - 公會實體
- `Stats` - 能力值值物件

#### 實作的用例
- `RecruitAdventurerUseCase` - 招募冒險者
- `AssignQuestUseCase` - 分派任務
- `CompleteQuestUseCase` - 完成任務
- `EnhanceEquipmentUseCase` - 裝備強化
- `EquipItemUseCase` - 裝備物品
- `UnequipItemUseCase` - 卸下裝備

### 🎯 開發里程碑
- ✅ DDD架構建立完成
- ✅ 核心實體設計完成
- ✅ 基礎用例實作完成
- ✅ UI框架建立完成
- ✅ 專案文檔完成

---

### 📅 版本命名規則

- **Major (主版本)**: 重大架構變更或不相容更新
- **Minor (次版本)**: 新功能添加，向後相容
- **Patch (修訂版本)**: 錯誤修正和小幅改進

### 🏷️ 標籤說明

- `新增` - 新功能
- `變更` - 現有功能變更  
- `修正` - 錯誤修正
- `移除` - 移除的功能
- `安全性` - 安全性相關修正
- `效能` - 效能改善

---

*如有任何問題或建議，歡迎提交 Issue 或 Pull Request！*
