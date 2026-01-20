import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 初始化依賴注入
  await di.init();
  
  runApp(const RPGApp());
}

class RPGApp extends StatelessWidget {
  const RPGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '冒險者公會物語2',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('zh', 'TW'), // 繁體中文
        Locale('en', 'US'), // English
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513), // 棕色主題，符合中世紀風格
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'NotoSansTC', // 使用繁體中文字體
      ),
      home: const GameHomeScreen(),
    );
  }
}

class GameHomeScreen extends StatefulWidget {
  const GameHomeScreen({super.key});

  @override
  State<GameHomeScreen> createState() => _GameHomeScreenState();
}

class _GameHomeScreenState extends State<GameHomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const GuildOverviewScreen(),
    const AdventurerListScreen(),
    const QuestBoardScreen(),
    const EquipmentInventoryScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('冒險者公會物語2'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 2,
        shadowColor: Colors.brown.withValues(alpha: 0.3),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '公會',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: '冒險者',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: '任務',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory),
            label: '裝備',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: '設定',
          ),
        ],
      ),
    );
  }
}

// 公會總覽畫面
class GuildOverviewScreen extends StatelessWidget {
  const GuildOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.castle, size: 32, color: Colors.brown),
                      const SizedBox(width: 8),
                      Text(
                        '新手公會',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _StatItem(label: '等級', value: '1'),
                      _StatItem(label: '金錢', value: '5,000'),
                      _StatItem(label: '聲望', value: '100'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '最新消息',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView(
              children: const [
                _NewsItem(
                  title: '歡迎來到冒險者公會！',
                  content: '開始您的公會經營之旅，招募冒險者，完成任務，建立最強公會！',
                  time: '剛剛',
                ),
                _NewsItem(
                  title: 'DDD架構實作完成',
                  content: '遊戲採用領域驅動設計(DDD)架構，確保程式碼品質和可維護性。',
                  time: '1分鐘前',
                ),
                _NewsItem(
                  title: 'Clean Architecture',
                  content: '遵循Clean Architecture原則，實現關注點分離和依賴倒置。',
                  time: '5分鐘前',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 統計項目元件
class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

// 新聞項目元件
class _NewsItem extends StatelessWidget {
  const _NewsItem({
    required this.title,
    required this.content,
    required this.time,
  });

  final String title;
  final String content;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(content),
            const SizedBox(height: 4),
            Text(
              time,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
        leading: const Icon(Icons.article),
      ),
    );
  }
}

// 其他畫面的佔位符
class AdventurerListScreen extends StatelessWidget {
  const AdventurerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('冒險者管理'),
          Text('即將推出...', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class QuestBoardScreen extends StatelessWidget {
  const QuestBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('任務板'),
          Text('即將推出...', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class EquipmentInventoryScreen extends StatelessWidget {
  const EquipmentInventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('裝備倉庫'),
          Text('即將推出...', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('遊戲設定'),
          Text('即將推出...', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
