import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/football_provider.dart';
import 'screens/today_screen.dart';
import 'screens/matches_screen.dart';
import 'screens/standings_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    ChangeNotifierProvider(
      create: (_) => FootballProvider(),
      child: const FootballApp(),
    ),
  );
}

class FootballApp extends StatelessWidget {
  const FootballApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Football Scores',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  static const _screens = [
    TodayScreen(),
    MatchesScreen(),
    StandingsScreen(),
  ];

  static const _labels = ['Today', 'Leagues', 'Standings'];

  static const _icons = [
    Icons.today_outlined,
    Icons.sports_soccer_outlined,
    Icons.table_chart_outlined,
  ];

  static const _activeIcons = [
    Icons.today,
    Icons.sports_soccer,
    Icons.table_chart,
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FootballProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sports_soccer, size: 22),
            SizedBox(width: 8),
            Text(
              'Football Scores',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () {
              final p = context.read<FootballProvider>();
              if (p.tabIndex == 0) {
                p.loadTodayMatches();
              } else if (p.tabIndex == 1) {
                p.loadLeagueData();
              } else {
                p.loadStandings();
              }
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: provider.tabIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: provider.tabIndex,
        onTap: (i) {
          final p = context.read<FootballProvider>();
          p.setTab(i);
          if (i == 2 && p.standings.isEmpty) {
            p.loadStandings();
          }
        },
        items: List.generate(
          3,
          (i) => BottomNavigationBarItem(
            icon: Icon(_icons[i]),
            activeIcon: Icon(_activeIcons[i]),
            label: _labels[i],
          ),
        ),
      ),
    );
  }
}
